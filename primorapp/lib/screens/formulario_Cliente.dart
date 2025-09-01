import 'package:flutter/material.dart';

class ClienteFormPage extends StatelessWidget {
  const ClienteFormPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Agregar Cliente')),
      body: const Center(child: Text('Formulario de cliente aquí')),
    );
  }
}