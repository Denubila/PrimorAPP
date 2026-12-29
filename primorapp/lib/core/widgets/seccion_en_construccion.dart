import 'package:flutter/material.dart';

/// Contenido provisional para secciones aún no implementadas.
class SeccionEnConstruccion extends StatelessWidget {
  const SeccionEnConstruccion({
    required this.titulo,
    required this.icono,
    this.descripcion,
    super.key,
  });

  final String titulo;
  final IconData icono;
  final String? descripcion;

  @override
  Widget build(BuildContext context) {
    final tema = Theme.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(titulo)),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icono, size: 64, color: tema.colorScheme.primary),
              const SizedBox(height: 16),
              Text(titulo, style: tema.textTheme.titleLarge),
              const SizedBox(height: 8),
              Text(
                descripcion ?? 'Esta sección estará disponible pronto.',
                textAlign: TextAlign.center,
                style: tema.textTheme.bodyMedium?.copyWith(
                  color: tema.colorScheme.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
