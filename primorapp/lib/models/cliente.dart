class Cliente {
  final String id;
  final String nombre;
  final String telefono;
  final String sexo; // "H" o "M"
  final String direccion;
  final Map<String, double> medidas; // { "busto": 90, ... }
  final DateTime? ultimaVisita;

  Cliente({
    required this.id,
    required this.nombre,
    required this.telefono,
    required this.sexo,
    required this.direccion,
    required this.medidas,
    this.ultimaVisita,
  });

  Map<String, dynamic> toMap() {
    return {
      'nombre': nombre,
      'telefono': telefono,
      'sexo': sexo,
      'direccion': direccion,
      'medidas': medidas,
      'ultimaVisita': ultimaVisita?.toIso8601String(),
    };
  }

  factory Cliente.fromDoc(String id, Map<String, dynamic> data) {
    return Cliente(
      id: id,
      nombre: (data['nombre'] ?? '') as String,
      telefono: (data['telefono'] ?? '') as String,
      sexo: (data['sexo'] ?? '') as String,
      direccion: (data['direccion'] ?? '') as String,
      medidas: (Map<String, dynamic>.from(data['medidas'] ?? {}))
        .map((k, v) => MapEntry(k, (v as num).toDouble())),
      ultimaVisita: data['ultimaVisita'] != null
        ? DateTime.tryParse(data['ultimaVisita'])
        : null,
    );
  }
}