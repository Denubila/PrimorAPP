import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:primorapp/features/auth/domain/estado_sesion.dart';
import 'package:primorapp/features/auth/presentation/cierre_sesion_controlador.dart';
import 'package:primorapp/features/auth/presentation/sesion_providers.dart';

/// Se muestra cuando el usuario está autenticado pero no tiene perfil, su
/// perfil está inactivo o no se pudo leer.
class AccesoBloqueadoPantalla extends ConsumerWidget {
  const AccesoBloqueadoPantalla({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final estado = ref.watch(estadoSesionProvider);
    final motivo = estado is SesionBloqueada
        ? estado.motivo
        : MotivoBloqueo.sinPerfil;
    final cerrando = ref.watch(cierreSesionControladorProvider).isLoading;
    final tema = Theme.of(context);

    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 400),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Icon(
                    Icons.lock_person_outlined,
                    size: 56,
                    color: tema.colorScheme.error,
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'Acceso no permitido',
                    textAlign: TextAlign.center,
                    style: tema.textTheme.headlineSmall,
                  ),
                  const SizedBox(height: 12),
                  Text(
                    motivo.mensaje,
                    textAlign: TextAlign.center,
                    style: tema.textTheme.bodyLarge,
                  ),
                  const SizedBox(height: 32),
                  FilledButton.tonalIcon(
                    onPressed: cerrando
                        ? null
                        : () => ref
                              .read(cierreSesionControladorProvider.notifier)
                              .cerrarSesion(),
                    icon: const Icon(Icons.logout),
                    label: const Text('Cerrar sesión'),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
