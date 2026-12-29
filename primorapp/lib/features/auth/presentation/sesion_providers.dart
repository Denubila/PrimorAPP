import 'package:primorapp/features/auth/data/auth_repositorio_firebase.dart';
import 'package:primorapp/features/auth/data/perfil_repositorio_firestore.dart';
import 'package:primorapp/features/auth/domain/estado_sesion.dart';
import 'package:primorapp/features/auth/domain/perfil_usuario.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'sesion_providers.g.dart';

/// uid del usuario autenticado (`null` sin sesión).
@Riverpod(keepAlive: true)
Stream<String?> uidSesion(Ref ref) =>
    ref.watch(authRepositorioProvider).cambiosDeSesion();

/// Sin reintentos automáticos: un error de lectura del perfil se muestra
/// como acceso bloqueado con opción de cerrar sesión.
Duration? _sinReintento(int intento, Object error) => null;

/// Perfil `usuarios/{uid}` en tiempo real. Si el dueño desactiva a un
/// usuario, su sesión se bloquea de inmediato.
@Riverpod(keepAlive: true, retry: _sinReintento)
Stream<PerfilUsuario?> perfilUsuario(Ref ref, String uid) =>
    ref.watch(perfilRepositorioProvider).observarPerfil(uid);

/// Estado de acceso a la app. Lo usa el router para redirigir.
@Riverpod(keepAlive: true)
EstadoSesion estadoSesion(Ref ref) {
  final uid = ref.watch(uidSesionProvider);
  switch (uid) {
    case AsyncData(value: null):
    case AsyncError():
      return const SesionCerrada();
    case AsyncData(:final String value):
      return switch (ref.watch(perfilUsuarioProvider(value))) {
        AsyncData(:final value) => evaluarAcceso(value),
        AsyncError() => const SesionBloqueada(MotivoBloqueo.errorPerfil),
        _ => const SesionCargando(),
      };
    default:
      return const SesionCargando();
  }
}

/// Perfil del usuario con sesión activa, o `null`.
@riverpod
PerfilUsuario? perfilActual(Ref ref) =>
    switch (ref.watch(estadoSesionProvider)) {
      SesionActiva(:final perfil) => perfil,
      _ => null,
    };
