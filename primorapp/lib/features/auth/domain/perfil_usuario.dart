import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:primorapp/features/auth/domain/rol_usuario.dart';

part 'perfil_usuario.freezed.dart';

/// Perfil de la app guardado en `usuarios/{uid}`.
@freezed
abstract class PerfilUsuario with _$PerfilUsuario {
  const factory PerfilUsuario({
    required String uid,
    required String nombre,
    required String email,
    required RolUsuario rol,
    required bool activo,
    DateTime? creadoEn,
  }) = _PerfilUsuario;

  const PerfilUsuario._();

  bool get esDueno => rol == RolUsuario.dueno;
}
