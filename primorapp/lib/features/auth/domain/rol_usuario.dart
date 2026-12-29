/// Rol de un usuario de la app (ver especificación, sección "Roles").
enum RolUsuario {
  dueno('dueno', 'Dueño'),
  admin('admin', 'Administrador');

  const RolUsuario(this.valor, this.etiqueta);

  /// Valor guardado en Firestore.
  final String valor;

  /// Texto para mostrar.
  final String etiqueta;

  /// Interpreta el valor de Firestore; `null` si no es un rol conocido.
  static RolUsuario? desdeValor(Object? valor) {
    for (final rol in values) {
      if (rol.valor == valor) return rol;
    }
    return null;
  }
}
