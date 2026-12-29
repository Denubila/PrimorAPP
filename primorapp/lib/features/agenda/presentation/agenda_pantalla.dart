import 'package:flutter/material.dart';
import 'package:primorapp/core/widgets/seccion_en_construccion.dart';

/// Sección Agenda (pendiente de implementar).
class AgendaPantalla extends StatelessWidget {
  const AgendaPantalla({super.key});

  @override
  Widget build(BuildContext context) {
    return const SeccionEnConstruccion(
      titulo: 'Agenda',
      icono: Icons.calendar_month_outlined,
      descripcion: 'Calendario de entregas y aforo por día.',
    );
  }
}
