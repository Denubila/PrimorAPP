import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:primorapp/features/auth/data/perfil_repositorio_firestore.dart';
import 'package:primorapp/features/auth/domain/rol_usuario.dart';

void main() {
  test('documento inexistente → null', () {
    expect(perfilDesdeFirestore('u1', null), isNull);
  });

  test('rol desconocido o ausente → null', () {
    expect(perfilDesdeFirestore('u1', {'activo': true}), isNull);
    expect(
      perfilDesdeFirestore('u1', {'rol': 'superadmin', 'activo': true}),
      isNull,
    );
  });

  test('solo activo == true habilita', () {
    expect(
      perfilDesdeFirestore('u1', {'rol': 'admin', 'activo': 'true'})!.activo,
      isFalse,
    );
    expect(
      perfilDesdeFirestore('u1', {'rol': 'admin'})!.activo,
      isFalse,
    );
  });

  test('mapea todos los campos', () {
    final creado = DateTime.utc(2026, 11, 20, 13);
    final perfil = perfilDesdeFirestore('u1', {
      'nombre': ' Rosa Pérez ',
      'email': 'rosa@taller.co',
      'rol': 'dueno',
      'activo': true,
      'creadoEn': Timestamp.fromDate(creado),
    })!;
    expect(perfil.uid, 'u1');
    expect(perfil.nombre, 'Rosa Pérez');
    expect(perfil.email, 'rosa@taller.co');
    expect(perfil.rol, RolUsuario.dueno);
    expect(perfil.esDueno, isTrue);
    expect(perfil.activo, isTrue);
    expect(perfil.creadoEn!.isAtSameMomentAs(creado), isTrue);
  });
}
