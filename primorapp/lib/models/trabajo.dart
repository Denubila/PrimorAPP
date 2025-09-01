class Trabajo {
  final String tipo;
  final DateTime fechaLlegada;
  final DateTime fechaEntrega;
  final double precio;
  final double abono;
  final double saldo;
  final String descripcion; //Opcional


  Trabajo({
    required this.tipo,
    required this.fechaLlegada,
    required this.fechaEntrega,
    required this.precio,
    required this.abono,
    required this.saldo,
    this.descripcion = '',
  });
}
