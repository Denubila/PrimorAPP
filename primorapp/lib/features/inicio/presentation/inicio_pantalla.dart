import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:primorapp/core/formatos.dart';
import 'package:primorapp/core/reloj_provider.dart';
import 'package:primorapp/features/auth/presentation/sesion_providers.dart';

/// Inicio: saludo y, en fases siguientes, alertas de pendientes.
class InicioPantalla extends ConsumerWidget {
  const InicioPantalla({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final perfil = ref.watch(perfilActualProvider);
    final hoy = ref.watch(relojProvider).ahora();
    final tema = Theme.of(context);
    final nombre = (perfil?.nombre.isNotEmpty ?? false)
        ? perfil!.nombre.split(' ').first
        : null;

    return Scaffold(
      appBar: AppBar(title: const Text('Inicio')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(
            nombre == null ? 'Hola' : 'Hola, $nombre',
            style: tema.textTheme.headlineSmall,
          ),
          const SizedBox(height: 4),
          Text(
            _capitalizar(formatearFechaLarga(hoy)),
            style: tema.textTheme.bodyLarge?.copyWith(
              color: tema.colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 24),
          const Card(
            child: ListTile(
              leading: Icon(Icons.notifications_active_outlined),
              title: Text('Pendientes de hoy y mañana'),
              subtitle: Text(
                'Aquí verás los trabajos para hoy, para mañana y los '
                'vencidos cuando el módulo de trabajos esté listo.',
              ),
            ),
          ),
        ],
      ),
    );
  }
}

String _capitalizar(String texto) =>
    texto.isEmpty ? texto : '${texto[0].toUpperCase()}${texto.substring(1)}';
