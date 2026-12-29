import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:primorapp/features/auth/presentation/cierre_sesion_controlador.dart';
import 'package:primorapp/features/auth/presentation/sesion_providers.dart';

/// "Más": perfil, opciones del dueño y cierre de sesión.
class MasPantalla extends ConsumerWidget {
  const MasPantalla({super.key});

  Future<void> _confirmarCierre(BuildContext context, WidgetRef ref) async {
    final confirmado = await showDialog<bool>(
      context: context,
      builder: (contexto) => AlertDialog(
        title: const Text('Cerrar sesión'),
        content: const Text('¿Quieres cerrar tu sesión en este dispositivo?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(contexto).pop(false),
            child: const Text('Cancelar'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(contexto).pop(true),
            child: const Text('Cerrar sesión'),
          ),
        ],
      ),
    );
    if (confirmado ?? false) {
      await ref.read(cierreSesionControladorProvider.notifier).cerrarSesion();
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final perfil = ref.watch(perfilActualProvider);
    final cerrando = ref.watch(cierreSesionControladorProvider).isLoading;
    final esDueno = perfil?.esDueno ?? false;

    return Scaffold(
      appBar: AppBar(title: const Text('Más')),
      body: ListView(
        children: [
          if (perfil != null)
            ListTile(
              leading: CircleAvatar(
                child: Text(
                  perfil.nombre.isEmpty
                      ? '?'
                      : perfil.nombre.characters.first.toUpperCase(),
                ),
              ),
              title: Text(perfil.nombre.isEmpty ? 'Sin nombre' : perfil.nombre),
              subtitle: Text('${perfil.email} · ${perfil.rol.etiqueta}'),
            ),
          const Divider(),
          if (esDueno) ...[
            const _OpcionPendiente(
              icono: Icons.groups_outlined,
              titulo: 'Modistas',
            ),
            const _OpcionPendiente(
              icono: Icons.manage_accounts_outlined,
              titulo: 'Usuarios',
            ),
            const _OpcionPendiente(
              icono: Icons.tune,
              titulo: 'Configuración del taller',
            ),
            const Divider(),
          ],
          ListTile(
            leading: const Icon(Icons.logout),
            title: const Text('Cerrar sesión'),
            enabled: !cerrando,
            onTap: () => _confirmarCierre(context, ref),
          ),
        ],
      ),
    );
  }
}

class _OpcionPendiente extends StatelessWidget {
  const _OpcionPendiente({required this.icono, required this.titulo});

  final IconData icono;
  final String titulo;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(icono),
      title: Text(titulo),
      subtitle: const Text('Próximamente'),
      enabled: false,
    );
  }
}
