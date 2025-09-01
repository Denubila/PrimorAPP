import 'package:flutter/material.dart';
import '../models/cliente.dart';

class ClienteCard extends StatelessWidget {
  final Cliente cliente;
  final String Function(String) obtenerIniciales;

  const ClienteCard({
    super.key,
    required this.cliente,
    required this.obtenerIniciales,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      margin: const EdgeInsets.symmetric(vertical: 8),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: Colors.pink[100],
          child: Text(obtenerIniciales(cliente.nombre)),
        ),
        title: Text(cliente.nombre),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(cliente.telefono),
            Text(cliente.direccion),
            Text("Última visita: ${cliente.ultimaVisita}", style: const TextStyle(fontSize: 12)),
          ],
        ),
      ),
    );
  }
}
