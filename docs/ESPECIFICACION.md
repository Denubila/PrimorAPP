# PrimorAPP — Especificación funcional y técnica

## 1. Contexto

- Negocio: taller de modistería (confección, arreglos y bordado).
- Usuarios: dueño + administradores, ~5 personas, acceso **simultáneo** y en tiempo real.
- Plataformas: Android, iOS y Windows (Flutter).
- Backend: Firebase plan gratuito (Auth + Firestore). Sin servidores propios.
  - Referencia de cuota gratuita de Firestore: 50.000 lecturas, 20.000 escrituras y 1 GiB por día/total — muy por encima de lo que usa un taller de 5 personas.

### Roles

| Rol | Puede |
|---|---|
| `dueno` | Todo, incluyendo gestionar usuarios, modistas, configuración y ver/editar cuentas. |
| `admin` | Clientes, trabajos, agenda y registrar movimientos de caja. Ve reportes. No gestiona usuarios ni configuración. |

Las **modistas** son un catálogo (nombre, activa), no necesariamente usuarias de la app.

---

## 2. Módulos

### 2.1 Clientes (CRUD completo)

Campos:

| Campo | Tipo | Obligatorio |
|---|---|---|
| nombre | texto | **Sí** |
| teléfono | texto (solo dígitos, 7–13) | **Sí** |
| sexo | `M` / `F` | **Sí** |
| dirección | texto | No |
| medidas | mapa clave → número (cm) | No (cada medida es opcional) |
| notas | texto libre | No |

- El formulario de medidas cambia según el sexo. Si se cambia el sexo de un cliente con medidas guardadas, avisar que las medidas del otro juego se conservan pero no se muestran.
- Las medidas se guardan con fecha de última actualización (`medidasActualizadasEn`).
- Desde el detalle del cliente se ven sus **trabajos asociados** (historial) y su saldo pendiente total.
- Búsqueda por nombre o teléfono. Evitar duplicados: al crear, si el teléfono ya existe, avisar y ofrecer abrir el cliente existente.
- Borrar: si el cliente tiene trabajos, no se borra físicamente; se **archiva** (`archivado: true`) para no romper el historial de trabajos y cuentas. Si no tiene trabajos, se borra.

#### Medidas de mujer (`F`) — claves

| Clave | Etiqueta |
|---|---|
| anchoEspalda | Ancho de espalda |
| contornoBusto | Contorno de busto |
| contornoTorax | Contorno de tórax |
| alturaBusto | Altura de busto |
| alturaTorax | Altura de tórax |
| contornoCintura | Contorno de cintura |
| talleDelantero | Talle delantero |
| talleTrasero | Talle trasero |
| contornoCadera | Contorno de cadera |
| largoBlusa | Largo de blusa |
| largoManga | Largo de manga |
| contornoBrazo | Contorno de brazo |
| punio | Puño |
| cinturaPantalon | Cintura pantalón |
| alturaCadera | Altura de cadera |
| contornoPierna | Contorno de pierna |
| contornoRodilla | Contorno de rodilla |
| alturaRodilla | Altura de rodilla |
| largoPantalon | Largo de pantalón |
| contornoBota | Contorno de bota |
| largoVestido | Largo de vestido |
| largoShort | Largo de short |
| escoteDelantero | Escote delantero |
| escoteTrasero | Escote trasero |
| separacionBusto | Separación de busto |
| encimaBusto | Encima de busto |

Agrupación sugerida en la UI: **Torso** (espalda → talles), **Blusa/Vestido** (largos, manga, brazo, puño, escotes, busto), **Pantalón/Falda** (cadera → short).

#### Medidas de hombre (`M`) — claves

| Clave | Etiqueta |
|---|---|
| anchoEspalda | Ancho de espalda |
| pecho | Pecho |
| cintura | Cintura |
| cadera | Cadera |
| largoCamisa | Largo de camisa |
| largoManga | Largo de manga |
| brazo | Brazo |
| punio | Puño |
| talle | Talle |
| cinturaPantalon | Cintura pantalón |
| alturaCadera | Altura de cadera |
| contornoPierna | Contorno de pierna |
| contornoRodilla | Contorno de rodilla |
| alturaRodilla | Altura de rodilla |
| largoPantalon | Largo de pantalón |
| largoBermuda | Largo de bermuda |
| escoteDelantero | Escote delantero |
| bota | Bota |

Las listas de medidas se definen **una sola vez** en `features/clientes/domain/catalogo_medidas.dart` (clave, etiqueta, grupo, orden) y la UI se genera a partir de ahí.

---

### 2.2 Trabajos (módulo base)

#### Campos

| Campo | Detalle |
|---|---|
| tipo | `confeccion` / `arreglo` / `bordado` |
| dueño del trabajo | Cliente registrado (`clienteId`) **o** cliente temporal (solo nombre + teléfono, ambos obligatorios) |
| modista | Opcional, referencia a `modistas` |
| fechaIngreso | Por defecto hoy |
| fechaEntrega | Fecha esperada de entrega (obligatoria) |
| valor | Valor total del trabajo (entero COP) |
| abonos | Pagos recibidos (cada uno genera un movimiento de caja) |
| saldo | Calculado: `valor − totalAbonado` |
| estadoPago | Calculado: `pendiente` (sin pagos) / `abonado` (pago parcial) / `pagado` (saldo 0) |
| descripción | Texto libre con los detalles del trabajo |
| estado | Ver flujo |
| historial | Lista de cambios de estado y reingresos |

- Un cliente temporal se puede **convertir en cliente registrado** más tarde desde el trabajo (se crea el cliente con esos datos y se enlaza).
- Se guarda siempre una copia `clienteNombre` y `clienteTelefono` en el trabajo (para listar sin lecturas extra y conservar el dato aunque el cliente cambie).

#### Flujo de estados

```
            ┌──────────────────────────────────────────┐
            ▼                                          │ reingreso (garantía / ajuste)
  [sin_hacer] ──► [hecho] ──► [entregado] ─────────────┘
       │             │
       └─────────────┴──► [anulado]
```

- `sin_hacer` → `hecho` → `entregado` es el flujo normal. Se permite volver un paso atrás (corrección de error) dejando registro.
- **Reingreso**: un trabajo `entregado` puede volver a `sin_hacer` mediante la acción "Reingresar", que pide motivo (`garantia` / `ajuste` / `otro`), nueva fecha de entrega y nota. Se guarda en `reingresos[]` y el trabajo muestra una etiqueta "Reingreso #n". Un reingreso por garantía no genera cobro por defecto; un ajuste puede sumar un valor adicional (opcional).
- `anulado`: el trabajo se cancela (el cliente desistió). Si tenía abonos, se pregunta si se devuelven (crea movimiento de egreso `devolucion`) o se conservan.
- Al marcar `entregado` con saldo > 0, advertir y ofrecer registrar el pago en ese momento.

#### Listado de trabajos

- Filtros: estado, tipo, modista, estado de pago, rango de fechas de entrega, solo reingresos.
- Orden por fecha de entrega ascendente. Resaltar **vencidos** (fecha de entrega < hoy y no entregados).
- Búsqueda por nombre/teléfono del cliente.

---

### 2.3 Agenda y aforo

- Vista calendario **semanal por defecto**, con selector de vista Día / Semana / Mes.
- Cada día muestra los trabajos con `fechaEntrega` ese día y estado ≠ `entregado`/`anulado`, con color por tipo y un indicador de carga (verde / amarillo / rojo).
- **Aforo** (configurable por el dueño en `configuracion/general`):
  - `capacidadDiaria`: número máximo recomendado de trabajos por día de entrega (ej. 8).
  - `umbralAviso`: % a partir del cual se marca amarillo (ej. 75%).
  - Opcional: `pesoPorTipo` (ej. confección = 3, arreglo = 1, bordado = 2) para que no todos los trabajos cuenten igual. Si no se configura, cada trabajo pesa 1.
- **Aviso al guardar**: al crear o reprogramar un trabajo, calcular la carga del día de entrega elegido. Si con el nuevo trabajo se supera la capacidad, mostrar diálogo: "El martes 24 ya tiene 8 de 8 trabajos. ¿Agendar de todas formas?" con opciones **Agendar igual** / **Elegir otra fecha** (sugerir el próximo día con cupo). No bloquear.
- Días no laborables configurables (ej. domingo) — avisar si se agenda en uno.

#### Alertas de pendientes

- Al abrir la app (y al volver a primer plano): tarjeta/banner en Inicio con
  - trabajos **para hoy** no entregados,
  - trabajos **para mañana** sin hacer,
  - trabajos **vencidos**.
- **Notificación local diaria** (hora configurable, por defecto 8:00 a. m.) con el resumen de hoy y mañana. Se reprograma cada vez que se abre la app con los datos actuales. (Sin push remoto: el plan gratuito no incluye Cloud Functions.)
- Badge en el ítem "Agenda" del menú con el número de pendientes de hoy.

---

### 2.4 Cuentas (caja)

#### Recomendación sobre cómo manejar los pagos

**Un único libro de movimientos (`movimientos`) como fuente de verdad del dinero, con dos orígenes:**

1. **Automático desde trabajos**: cada vez que se registra un abono o pago en un trabajo, se crea un movimiento de ingreso enlazado (`trabajoId`, `modistaId`, categoría `trabajo`). Se hace en la misma transacción que actualiza el trabajo, así nunca quedan descuadrados.
2. **Manual en Caja**: todo lo que no es un trabajo registrado: compra de insumos, pagos de trabajos viejos sin registro, trabajos inmediatos (ej. un ruedo al momento), servicios especiales, gastos varios. También pueden llevar modista.

Por qué así y no una sección de pagos aparte: el total del día sale de una sola consulta, no hay doble registro, los trabajos solo guardan el resumen (`totalAbonado`) y los reportes por modista incluyen tanto lo registrado como lo inmediato. Un movimiento enlazado a un trabajo no se edita desde Caja (se edita/anula desde el trabajo) para mantener la coherencia.

#### Movimiento

| Campo | Detalle |
|---|---|
| tipo | `ingreso` / `egreso` |
| categoria | Ingresos: `trabajo`, `trabajo_inmediato`, `trabajo_antiguo`, `servicio_especial`, `otro_ingreso`. Egresos: `insumos`, `pago_modista`, `servicios_publicos`, `arriendo`, `devolucion`, `otro_gasto`. (Lista editable por el dueño.) |
| monto | entero COP > 0 |
| metodoPago | `efectivo` / `transferencia` / `nequi` / `daviplata` / `tarjeta` / `otro` |
| fecha | fecha y hora del movimiento |
| descripcion | texto |
| trabajoId | opcional (automático) |
| modistaId | opcional |
| creadoPor | uid del usuario |
| anulado | bool + motivo (no se borran movimientos; se anulan) |

#### Pantallas

- **Caja del día**: lista de movimientos del día, totales de ingresos, egresos y neto; desglose por método de pago (útil para cuadrar efectivo). Botones rápidos "+ Ingreso" / "+ Gasto".
- **Reportes**: periodo diario / semanal / mensual / rango personalizado.
  - Totales de ingresos, egresos y utilidad neta.
  - Gráfica de barras por día dentro del periodo.
  - Desglose por categoría.
  - **Producción por modista**: filtro por modista → ingresos atribuidos, número de trabajos entregados, trabajos por tipo.
  - Cartera: suma de saldos pendientes de trabajos no anulados.
- Exportar reporte a CSV (fase opcional).

---

## 3. Modelo de datos (Firestore)

```
usuarios/{uid}
  nombre, email, rol: 'dueno'|'admin', activo: bool, creadoEn

modistas/{id}
  nombre, telefono?, activa: bool, creadoEn

clientes/{id}
  nombre, nombreBusqueda (minúsculas sin tildes), telefono, sexo: 'M'|'F',
  direccion?, notas?,
  medidas: { [clave]: number },          # solo las diligenciadas
  medidasActualizadasEn?,
  archivado: bool,
  creadoEn, actualizadoEn, creadoPor

trabajos/{id}
  tipo: 'confeccion'|'arreglo'|'bordado',
  clienteId?: string,                    # null si es temporal
  clienteNombre, clienteTelefono,        # copia siempre presente
  esClienteTemporal: bool,
  modistaId?, modistaNombre?,
  descripcion?,
  fechaIngreso: Timestamp,
  fechaEntrega: Timestamp,
  diaEntrega: 'YYYY-MM-DD',              # string para consultas por día y aforo
  estado: 'sin_hacer'|'hecho'|'entregado'|'anulado',
  valor: int, totalAbonado: int, saldo: int,
  estadoPago: 'pendiente'|'abonado'|'pagado',
  reingresos: [{ fecha, motivo, nota, fechaEntregaAnterior, valorAdicional }],
  historial: [{ fecha, de, a, usuarioId, nota? }],
  fechaEntregado?,
  creadoEn, actualizadoEn, creadoPor

movimientos/{id}
  tipo: 'ingreso'|'egreso', categoria, monto: int, metodoPago,
  fecha: Timestamp, dia: 'YYYY-MM-DD', mes: 'YYYY-MM',
  descripcion?, trabajoId?, modistaId?, modistaNombre?,
  anulado: bool, motivoAnulacion?,
  creadoPor, creadoEn

configuracion/general
  capacidadDiaria: int, umbralAviso: int (0-100),
  pesoPorTipo: { confeccion, arreglo, bordado },
  diasNoLaborables: [int],               # 1=lunes … 7=domingo
  horaNotificacion: 'HH:mm',
  categoriasIngreso: [string], categoriasEgreso: [string],
  metodosPago: [string]
```

### Índices compuestos previstos (`firestore.indexes.json`)

- `trabajos`: `estado ASC, fechaEntrega ASC`
- `trabajos`: `diaEntrega ASC, estado ASC`
- `trabajos`: `clienteId ASC, fechaIngreso DESC`
- `trabajos`: `modistaId ASC, fechaEntrega ASC`
- `movimientos`: `dia ASC, fecha ASC`
- `movimientos`: `mes ASC, fecha ASC`
- `movimientos`: `modistaId ASC, fecha ASC`
- `clientes`: `archivado ASC, nombreBusqueda ASC`

### Reglas de seguridad (borrador para `firestore.rules`)

```
rules_version = '2';
service cloud.firestore {
  match /databases/{db}/documents {
    function autenticado() { return request.auth != null; }
    function perfil() { return get(/databases/$(db)/documents/usuarios/$(request.auth.uid)).data; }
    function activo() { return autenticado() && exists(/databases/$(db)/documents/usuarios/$(request.auth.uid)) && perfil().activo == true; }
    function esDueno() { return activo() && perfil().rol == 'dueno'; }

    match /usuarios/{uid} {
      allow read: if activo() || (autenticado() && request.auth.uid == uid);  # leer el propio perfil aunque esté inactivo
      allow write: if esDueno();
    }
    match /configuracion/{doc} {
      allow read: if activo();
      allow write: if esDueno();
    }
    match /modistas/{id} {
      allow read: if activo();
      allow write: if esDueno();
    }
    match /clientes/{id} {
      allow read, create, update: if activo();
      allow delete: if esDueno();
    }
    match /trabajos/{id} {
      allow read, create, update: if activo();
      allow delete: if esDueno();
    }
    match /movimientos/{id} {
      allow read, create: if activo();
      allow update: if activo() && request.resource.data.diff(resource.data).affectedKeys().hasOnly(['anulado', 'motivoAnulacion']);  # solo anular
      allow delete: if false;             # nunca se borran
    }
  }
}
```

La versión vigente de las reglas está en `primorapp/firestore.rules` (incluye además un `match /{documento=**}` que niega todo lo no listado).

Primer usuario (dueño): se crea en Firebase Console → Authentication, y su documento `usuarios/{uid}` con `rol: 'dueno', activo: true` se crea a mano en Firestore. Los demás los crea el dueño desde la app.

> Nota: crear cuentas de otros usuarios desde el cliente sin Cloud Functions requiere una instancia secundaria de `FirebaseApp` (para no cerrar la sesión del dueño). Implementarlo así.

---

## 4. Requisitos no funcionales

- **Tiempo real**: listados con `snapshots()` para que todos vean cambios al instante.
- **Offline**: Firestore con persistencia local en Android/iOS (viene activa). En Windows el soporte offline del SDK de escritorio es más limitado: la app debe mostrar un indicador "Sin conexión" y no perder lo escrito en formularios.
- **Concurrencia**: abonos y cambios de estado con transacciones para que dos personas no pisen el saldo.
- **Rendimiento**: listados paginados (25–50 por página); reportes mensuales consultando por `mes`.
- **Respaldo**: exportación programada de Firestore requiere plan Blaze; como alternativa, botón "Exportar respaldo (JSON/CSV)" para el dueño (fase opcional).

---

## 5. Decisiones tomadas (interpretaciones de los requisitos originales)

1. **"Si no se ha cancelado"** en los trabajos se interpreta como *no pagado* (uso colombiano de "cancelar" = pagar). Por eso el estado de pago tiene tres valores: `pendiente`, `abonado` (depósito), `pagado`. Además existe el estado del trabajo `anulado` para cuando el cliente desiste.
2. Los pagos se manejan con **un único libro de movimientos** alimentado automáticamente por los trabajos y manualmente para todo lo demás (ver 2.4).
3. El **aforo** avisa pero **no bloquea**.
4. Las alertas son **en la app + notificación local**, no push remoto (plan gratuito).
5. Clientes con trabajos se **archivan** en vez de borrarse; los movimientos se **anulan**, nunca se borran.
6. Las modistas son un catálogo independiente de los usuarios.
7. Montos en pesos colombianos como enteros.
8. Un usuario autenticado puede **leer su propio** `usuarios/{uid}` aunque esté inactivo, para que la app distinga "sin perfil" de "desactivado" y muestre el mensaje correcto. Solo `activo == true` (booleano) da acceso.
9. Zona horaria: America/Bogota se maneja como UTC−5 fijo (Colombia no tiene horario de verano); ver `core/fechas.dart`.
