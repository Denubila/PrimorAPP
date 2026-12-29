import 'package:meta/meta.dart';
import 'package:primorapp/features/auth/domain/perfil_usuario.dart';

/// Estado de acceso a la app, combinando Firebase Auth y `usuarios/{uid}`.
@immutable
sealed class EstadoSesion {
  const EstadoSesion();
}

/// Aún no se sabe si hay sesión o se está cargando el perfil.
final class SesionCargando extends EstadoSesion {
  const SesionCargando();
}

/// No hay usuario autenticado.
final class SesionCerrada extends EstadoSesion {
  const SesionCerrada();
}

/// Usuario autenticado con perfil activo: puede usar la app.
final class SesionActiva extends EstadoSesion {
  const SesionActiva(this.perfil);

  final PerfilUsuario perfil;

  @override
  bool operator ==(Object other) =>
      other is SesionActiva && other.perfil == perfil;

  @override
  int get hashCode => perfil.hashCode;
}

/// Usuario autenticado pero sin permiso para usar la app.
final class SesionBloqueada extends EstadoSesion {
  const SesionBloqueada(this.motivo);

  final MotivoBloqueo motivo;

  @override
  bool operator ==(Object other) =>
      other is SesionBloqueada && other.motivo == motivo;

  @override
  int get hashCode => motivo.hashCode;
}

/// Por qué se bloquea el acceso.
enum MotivoBloqueo {
  /// No existe `usuarios/{uid}` (o tiene datos inválidos).
  sinPerfil(
    'Tu cuenta no está habilitada en PrimorAPP. '
    'Pide al dueño del taller que te dé acceso.',
  ),

  /// El perfil existe pero `activo` es `false`.
  inactivo(
    'Tu usuario está desactivado. '
    'Comunícate con el dueño del taller.',
  ),

  /// No se pudo leer el perfil (sin conexión, permisos…).
  errorPerfil(
    'No pudimos verificar tu acceso. '
    'Revisa tu conexión e inténtalo de nuevo.',
  );

  const MotivoBloqueo(this.mensaje);

  final String mensaje;
}

/// Decide el acceso de un usuario autenticado a partir de su perfil.
EstadoSesion evaluarAcceso(PerfilUsuario? perfil) {
  if (perfil == null) return const SesionBloqueada(MotivoBloqueo.sinPerfil);
  if (!perfil.activo) return const SesionBloqueada(MotivoBloqueo.inactivo);
  return SesionActiva(perfil);
}
