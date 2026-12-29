import 'package:flutter/material.dart';
import 'package:primorapp/core/widgets/seccion_en_construccion.dart';

/// Sección Clientes (pendiente de implementar).
class ClientesPantalla extends StatelessWidget {
  const ClientesPantalla({super.key});

  @override
  Widget build(BuildContext context) {
    return const SeccionEnConstruccion(
      titulo: 'Clientes',
      icono: Icons.people_outline,
      descripcion: 'Registro de clientes y sus medidas.',
    );
  }
}
