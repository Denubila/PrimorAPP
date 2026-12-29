import 'package:primorapp/features/auth/domain/estado_sesion.dart';

/// Rutas de la app.
abstract final class Rutas {
  static const cargando = '/cargando';
  static const login = '/login';
  static const bloqueado = '/bloqueado';

  static const inicio = '/inicio';
  static const clientes = '/clientes';
  static const trabajos = '/trabajos';
  static const agenda = '/agenda';
  static const caja = '/caja';
  static const mas = '/mas';
}

/// Decide a dónde redirigir según la sesión. `null` = quedarse.
///
/// - Cargando → pantalla de carga.
/// - Sin sesión → login.
/// - Bloqueada (sin perfil / inactivo) → pantalla de acceso bloqueado.
/// - Activa → fuera de login/carga/bloqueo, hacia Inicio.
String? redirigirSegunSesion(EstadoSesion sesion, String ubicacion) {
  final destino = switch (sesion) {
    SesionCargando() => Rutas.cargando,
    SesionCerrada() => Rutas.login,
    SesionBloqueada() => Rutas.bloqueado,
    SesionActiva() => null,
  };
  if (destino != null) return ubicacion == destino ? null : destino;

  const rutasSinSesion = {Rutas.cargando, Rutas.login, Rutas.bloqueado};
  return rutasSinSesion.contains(ubicacion) ? Rutas.inicio : null;
}
