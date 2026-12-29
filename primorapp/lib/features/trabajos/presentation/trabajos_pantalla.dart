import 'package:flutter/material.dart';
import 'package:primorapp/core/widgets/seccion_en_construccion.dart';

/// Sección Trabajos (pendiente de implementar).
class TrabajosPantalla extends StatelessWidget {
  const TrabajosPantalla({super.key});

  @override
  Widget build(BuildContext context) {
    return const SeccionEnConstruccion(
      titulo: 'Trabajos',
      icono: Icons.content_cut_outlined,
      descripcion: 'Confecciones, arreglos y bordados con su estado.',
    );
  }
}
