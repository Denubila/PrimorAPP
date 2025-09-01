import 'package:flutter/material.dart';

class DetalleClientePage extends StatelessWidget {
  const DetalleClientePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Detalle Cliente')),
      body: const Center(child: Text('Detalle del cliente aquí')),
    );
  }
}