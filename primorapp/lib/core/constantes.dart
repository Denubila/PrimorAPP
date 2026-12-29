/// Constantes compartidas de la app.
library;

/// Ancho a partir del cual se usa el diseño de escritorio
/// (`NavigationRail` y panel maestro-detalle).
const double anchoEscritorio = 840;

/// Ancho a partir del cual el `NavigationRail` se muestra extendido.
const double anchoRailExtendido = 1200;

/// Nombre visible de la aplicación.
const String nombreApp = 'PrimorAPP';

/// Colecciones de Firestore.
abstract final class Colecciones {
  static const usuarios = 'usuarios';
  static const modistas = 'modistas';
  static const clientes = 'clientes';
  static const trabajos = 'trabajos';
  static const movimientos = 'movimientos';
  static const configuracion = 'configuracion';
}
