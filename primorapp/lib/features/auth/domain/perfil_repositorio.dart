import 'package:primorapp/features/auth/domain/perfil_usuario.dart';

/// Lectura del perfil `usuarios/{uid}`.
// Interfaz para poder sustituirla en tests.
// ignore: one_member_abstracts
abstract interface class PerfilRepositorio {
  /// Emite el perfil en tiempo real; `null` si el documento no existe o es
  /// inválido.
  Stream<PerfilUsuario?> observarPerfil(String uid);
}
