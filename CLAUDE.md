# CLAUDE.md — PrimorAPP

App de gestión para un taller de modistería: clientes y medidas, trabajos con flujo de estados, agenda/aforo y cuentas (caja).
Usuarios: ~5 personas (dueño + administradores) usando la app **al mismo tiempo** desde celular y PC.

> Antes de implementar cualquier módulo, lee `docs/ESPECIFICACION.md` (requisitos y modelo de datos).
> El orden de construcción y los criterios de "terminado" están en `docs/PLAN_DE_TRABAJO.md`.

## Stack (no cambiar sin preguntar)

- **Flutter** (stable más reciente), Dart con null-safety estricto.
- Plataformas objetivo: **Android, iOS y Windows**. (Web opcional más adelante.)
- **Firebase plan Spark (gratuito)**: Authentication (email/contraseña) + Cloud Firestore.
  - NO usar Cloud Functions, Storage ni FCM: requieren plan Blaze. Toda la lógica va en el cliente + reglas de seguridad.
- Estado: **Riverpod** (`flutter_riverpod` + `riverpod_annotation`/`riverpod_generator`).
- Navegación: **go_router** (con redirección según sesión).
- Modelos: **freezed** + **json_serializable**.
- Calendario: `table_calendar` (mes) + vista semanal propia.
- Gráficas: `fl_chart`.
- Notificaciones locales: `flutter_local_notifications` (Android/iOS/Windows).
- Formatos: `intl` con locale `es_CO`, moneda COP sin decimales (`$ 45.000`).

## Arquitectura

Feature-first, con 3 capas por feature:

```
lib/
  main.dart
  app/                 # MaterialApp, router, tema, inicialización Firebase
  core/                # utilidades compartidas: formatos, fechas, widgets base, errores, constantes
  features/
    auth/
    clientes/
    trabajos/
    agenda/
    cuentas/
    modistas/
    configuracion/
  each feature/
    data/              # repositorios Firestore, DTOs, mappers
    domain/            # modelos freezed, enums, reglas de negocio puras (sin Flutter ni Firebase)
    presentation/      # pantallas, widgets, providers/controllers
test/                  # espejo de lib/
```

Reglas:
- La UI **nunca** llama a Firestore directamente: siempre a través de un repositorio expuesto por un provider.
- Las reglas de negocio (saldo, estado de pago, conteo de aforo, transiciones de estado) viven en `domain/` como funciones puras con tests unitarios.
- Operaciones que tocan más de un documento (registrar un abono = actualizar trabajo + crear movimiento) usan **`runTransaction` o `WriteBatch`**. Nunca dos escrituras sueltas.
- Fechas: guardar como `Timestamp`. Para "fecha de entrega" comparar por **día local (America/Bogota)**; usar helpers de `core/fechas.dart`, no `DateTime.now()` disperso.
- Dinero: enteros (`int`, pesos). Nunca `double` para montos.

## UI / UX

- Idioma de la interfaz: **español (Colombia)**. Código (nombres de clases, variables) en español también, para mantener coherencia con el dominio (`Cliente`, `Trabajo`, `Movimiento`).
- Material 3, diseño **responsive**: `NavigationBar` en móvil, `NavigationRail` en pantallas ≥ 840 px (Windows/tablet). En escritorio las listas usan panel maestro-detalle.
- Formularios largos (medidas) en secciones colapsables; teclado numérico para medidas y montos.
- Todo listado tiene búsqueda y estado vacío; toda acción destructiva pide confirmación.

## Convenciones de código

- `flutter analyze` sin warnings; usar `very_good_analysis` o `flutter_lints` estricto.
- Generar código con `dart run build_runner build --delete-conflicting-outputs` tras cambiar modelos/providers.
- Archivos en `snake_case`, un widget público por archivo.
- No dejar `print`; usar `debugPrint` o un logger.
- No subir `google-services.json`, `GoogleService-Info.plist` ni `firebase_options.dart` con claves de producción a repos públicos.

## Comandos

```bash
flutter pub get
dart run build_runner build --delete-conflicting-outputs
flutter analyze
flutter test
flutter run -d windows        # escritorio
flutter run -d <android-id>   # móvil
firebase deploy --only firestore:rules,firestore:indexes
```

## Forma de trabajar

- Trabaja **una fase a la vez** según `docs/PLAN_DE_TRABAJO.md`. Al terminar una fase: `flutter analyze` + `flutter test` en verde, y resume qué se hizo y qué falta.
- Si un requisito es ambiguo, consulta `docs/ESPECIFICACION.md` → sección "Decisiones tomadas". Si no está ahí, pregunta antes de inventar.
- Cualquier cambio en el modelo de datos se refleja también en `docs/ESPECIFICACION.md` y en `firestore.rules`.
