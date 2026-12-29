import 'package:flutter/material.dart';
import 'package:primorapp/core/widgets/seccion_en_construccion.dart';

/// Sección Caja (pendiente de implementar).
class CajaPantalla extends StatelessWidget {
  const CajaPantalla({super.key});

  @override
  Widget build(BuildContext context) {
    return const SeccionEnConstruccion(
      titulo: 'Caja',
      icono: Icons.point_of_sale_outlined,
      descripcion: 'Ingresos, gastos y reportes del taller.',
    );
  }
}
