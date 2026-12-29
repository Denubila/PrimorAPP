/// Error al iniciar sesión, independiente de Firebase.
class FalloAutenticacion implements Exception {
  const FalloAutenticacion(this.codigo);

  /// Código del proveedor (ej. `invalid-credential`).
  final String codigo;

  /// Mensaje en español para mostrar al usuario.
  String get mensaje => mensajeFalloAutenticacion(codigo);

  @override
  String toString() => 'FalloAutenticacion($codigo)';
}

/// Traduce un código de error de autenticación a un mensaje para el usuario.
String mensajeFalloAutenticacion(String codigo) {
  switch (codigo) {
    case 'invalid-credential':
    case 'wrong-password':
    case 'user-not-found':
    case 'INVALID_LOGIN_CREDENTIALS':
      return 'Correo o contraseña incorrectos.';
    case 'invalid-email':
      return 'El correo no es válido.';
    case 'user-disabled':
      return 'Esta cuenta fue deshabilitada.';
    case 'too-many-requests':
      return 'Demasiados intentos. Espera unos minutos e inténtalo de nuevo.';
    case 'network-request-failed':
      return 'Sin conexión. Revisa tu internet e inténtalo de nuevo.';
    default:
      return 'No se pudo iniciar sesión ($codigo).';
  }
}
