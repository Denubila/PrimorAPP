**PrimorAPP**

Quiero que construyas una aplicación para un taller de modistería. La app debe tener las siguientes funciones o modulos principales:

1\. Registro y gestion de clientes y trabajos:

Se debe poder registrar nuevos clientes, editar sus datos y poder borrarlos (un crud completo)

Tambien debe poder hacerce un registro de trabajos, con la diferencia que estos tienen un flujo o estado (sin hacer, hecho, entregado) también es posible que un trabajo vuelva a entrar por garantía o algún tipo de ajuste.

Clientes: la información de los clientes que se debe guardar es nombre, teléfono, sexo, dirección (opcional), medidas y sus trabajos asociados. Las medidas van a depender del sexo (si es M o F). 



Medidas de mujer:

Ancho de espalda

contorno de busto

contorno de torax

altura de busto

altura de torax

contorno de cintura

talle delantero

talle tracero

contorno de cadera

largo de blusa

largo de manga

contorno de brazo

puño

cintura pantalon

altura de cadera

contorno de pierna

contorno de rodilla

altura de rodilla

largo de pantalon

contorno de bota

largo de vestido

largo de short

escote delantero

escote trasero

separacion de busto

encima de busto



medidas de hombre:

Ancho de espalda

pecho

cintura

cadera

largo de camisa

largo de manga

brazo

puño

talle

cintura pantalon

altura de cadera

contorno de pierna

contorno de rodilla

altura de rodilla

largo de pantalon

largo de bermuda

escote delantero

bota



Los únicos campos obligatorios son nombre, teléfono y sexo.



Trabajos: Para los trabajos se cuentan 3 tipos: confección, arreglo y bordado.

los trabajos deberían tener el dueño del trabajo, el sistema debe permitir relacionarlo con un cliente guardado en la base de clientes o guardarlo como un cliente temporal y aun asi necesita sus datos mínimo de nombre y teléfono. la fecha en la que entra el trabajo y la fecha que se espera sea entregado, el valor del trabajo y a esto asociarle si esta pagado, si se hace un deposito (en este caso también debería mostrarse el saldo pendiente) y si no se ha cancelado. Adicionalmente podría haber un recuadro para agregar una descripción o detalles del trabajo que se va a realizar.

esta es la función principal o la base para la aplicación.



2\. La aplicación debe tener un sistema de control del "Aforo" o la capacidad de los trabajos junto con una agenda o calendario. Quiero que se implemente un modulo con una vista de calendario ajustable (principalmente semanal) que se pueda visualizar cuales son los trabajos que están pendientes en la semana y si hay muchos trabajos para un dia que el sistema de guardado realice un aviso de que ya han agendado muchos trabajos para ese dia en especifico. quiero implementan un sistema de alerta que avise de los trabajos pendientes para el mismo dia y el dia siguiente.



3\. El ultimo modulo seria un registro de las cuentas del almacen, para poder llevar un control de las entradas diarias, semanales y mensuales. Quiero que se guarden los pagos y los gastos que se realizaron durante el dia, pero aun no se como gestionar el tema de los pagos, recomiendame si debería llevarse como una sección aparte o si debe depender de como se realicen los trabajos. Porque obviamente un trabajo que se paga entra en el registro, sin embargo hay registros adicionales que no entran en la sección de trabajos, por ejemplo compra de insumos, pagos de trabajos viejos y que no están registrados, trabajos que se hacen de manera inmediata y sin registro o servicios especiales.



Tambien quiero una opción adicional en trabajos y es relacionarlo con la modista (opcional) para que esto se vea reflejado en ventas y poder filtrar por la producción de cada modista en especifico en el modulo de las cuentas.



Tenia pensado realizar esta aplicación en flutter y utilizar firebase debido a que el dueño y los administradores deben tener acceso simultaneo a ella. Es una aplicación pequeña, lo utilizaran alrededor de 5 personas entonces ajusta la app para un entorno pequeño, no se y no creo que sea necesario comprar servidores o algo por el estilo.

