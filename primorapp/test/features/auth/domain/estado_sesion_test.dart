import 'package:flutter_test/flutter_test.dart';
import 'package:primorapp/features/auth/domain/estado_sesion.dart';
import 'package:primorapp/features/auth/domain/fallo_autenticacion.dart';
import 'package:primorapp/features/auth/domain/perfil_usuario.dart';
import 'package:primorapp/features/auth/domain/rol_usuario.dart';

void main() {
  const perfil = PerfilUsuario(
    uid: 'u1',
    nombre: 'Ana',
    email: 'ana@taller.co',
    rol: RolUsuario.admin,
    activo: true,
  );

  group('evaluarAcceso', () {
    test('sin perfil → bloqueada (sinPerfil)', () {
      expect(
        evaluarAcceso(null),
        const SesionBloqueada(MotivoBloqueo.sinPerfil),
      );
    });

    test('perfil inactivo → bloqueada (inactivo)', () {
      expect(
        evaluarAcceso(perfil.copyWith(activo: false)),
        const SesionBloqueada(MotivoBloqueo.inactivo),
      );
    });

    test('perfil activo → sesión activa con ese perfil', () {
      expect(evaluarAcceso(perfil), const SesionActiva(perfil));
    });
  });

  test('RolUsuario.desdeValor', () {
    expect(RolUsuario.desdeValor('dueno'), RolUsuario.dueno);
    expect(RolUsuario.desdeValor('admin'), RolUsuario.admin);
    expect(RolUsuario.desdeValor('Dueño'), isNull);
    expect(RolUsuario.desdeValor(null), isNull);
  });

  test('mensajeFalloAutenticacion traduce los códigos comunes', () {
    expect(
      mensajeFalloAutenticacion('invalid-credential'),
      'Correo o contraseña incorrectos.',
    );
    expect(
      mensajeFalloAutenticacion('network-request-failed'),
      contains('Sin conexión'),
    );
    expect(mensajeFalloAutenticacion('otro-codigo'), contains('otro-codigo'));
  });
}
