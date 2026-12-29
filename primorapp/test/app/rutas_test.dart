import 'package:flutter_test/flutter_test.dart';
import 'package:primorapp/app/rutas.dart';
import 'package:primorapp/features/auth/domain/estado_sesion.dart';
import 'package:primorapp/features/auth/domain/perfil_usuario.dart';
import 'package:primorapp/features/auth/domain/rol_usuario.dart';

void main() {
  const activa = SesionActiva(
    PerfilUsuario(
      uid: 'u1',
      nombre: 'Ana',
      email: 'ana@taller.co',
      rol: RolUsuario.admin,
      activo: true,
    ),
  );

  test('cargando → pantalla de carga', () {
    expect(
      redirigirSegunSesion(const SesionCargando(), Rutas.clientes),
      Rutas.cargando,
    );
    expect(
      redirigirSegunSesion(const SesionCargando(), Rutas.cargando),
      isNull,
    );
  });

  test('sin sesión → login desde cualquier ruta', () {
    for (final ruta in [Rutas.inicio, Rutas.caja, Rutas.bloqueado]) {
      expect(redirigirSegunSesion(const SesionCerrada(), ruta), Rutas.login);
    }
    expect(redirigirSegunSesion(const SesionCerrada(), Rutas.login), isNull);
  });

  test('bloqueada → pantalla de bloqueo, incluso desde secciones', () {
    const bloqueada = SesionBloqueada(MotivoBloqueo.inactivo);
    expect(redirigirSegunSesion(bloqueada, Rutas.trabajos), Rutas.bloqueado);
    expect(redirigirSegunSesion(bloqueada, Rutas.login), Rutas.bloqueado);
    expect(redirigirSegunSesion(bloqueada, Rutas.bloqueado), isNull);
  });

  test('activa → sale de login/carga/bloqueo hacia Inicio', () {
    expect(redirigirSegunSesion(activa, Rutas.login), Rutas.inicio);
    expect(redirigirSegunSesion(activa, Rutas.cargando), Rutas.inicio);
    expect(redirigirSegunSesion(activa, Rutas.bloqueado), Rutas.inicio);
  });

  test('activa → permanece en las secciones', () {
    for (final ruta in [
      Rutas.inicio,
      Rutas.clientes,
      Rutas.trabajos,
      Rutas.agenda,
      Rutas.caja,
      Rutas.mas,
    ]) {
      expect(redirigirSegunSesion(activa, ruta), isNull);
    }
  });
}
