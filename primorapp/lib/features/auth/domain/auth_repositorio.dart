/// Acceso a la autenticación. La implementación vive en `data/`.
abstract interface class AuthRepositorio {
  /// Emite el uid del usuario autenticado, o `null` si no hay sesión.
  Stream<String?> cambiosDeSesion();

  /// Inicia sesión. Lanza `FalloAutenticacion` si falla.
  Future<void> ingresar({required String email, required String clave});

  Future<void> cerrarSesion();
}
