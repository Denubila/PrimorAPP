import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:primorapp/app/app.dart';
import 'package:primorapp/core/fechas.dart';
import 'package:primorapp/core/formatos.dart';
import 'package:primorapp/core/reloj_provider.dart';
import 'package:primorapp/features/auth/data/auth_repositorio_firebase.dart';
import 'package:primorapp/features/auth/data/perfil_repositorio_firestore.dart';
import 'package:primorapp/features/auth/domain/auth_repositorio.dart';
import 'package:primorapp/features/auth/domain/estado_sesion.dart';
import 'package:primorapp/features/auth/domain/fallo_autenticacion.dart';
import 'package:primorapp/features/auth/domain/perfil_repositorio.dart';
import 'package:primorapp/features/auth/domain/perfil_usuario.dart';
import 'package:primorapp/features/auth/domain/rol_usuario.dart';

class _AuthFalso implements AuthRepositorio {
  _AuthFalso({String? uidInicial}) : _uid = uidInicial;

  String? _uid;
  final _cambios = StreamController<String?>.broadcast();
  String claveValida = 'secreta';

  @override
  Stream<String?> cambiosDeSesion() async* {
    yield _uid;
    yield* _cambios.stream;
  }

  @override
  Future<void> ingresar({required String email, required String clave}) async {
    if (clave != claveValida) {
      throw const FalloAutenticacion('invalid-credential');
    }
    _cambios.add(_uid = 'u1');
  }

  @override
  Future<void> cerrarSesion() async => _cambios.add(_uid = null);
}

class _PerfilesFalsos implements PerfilRepositorio {
  _PerfilesFalsos(this.perfiles);

  final Map<String, PerfilUsuario?> perfiles;

  @override
  Stream<PerfilUsuario?> observarPerfil(String uid) =>
      Stream.value(perfiles[uid]);
}

const _perfilActivo = PerfilUsuario(
  uid: 'u1',
  nombre: 'Rosa Pérez',
  email: 'rosa@taller.co',
  rol: RolUsuario.dueno,
  activo: true,
);

Future<_AuthFalso> _montar(
  WidgetTester tester, {
  required Size tamano,
  String? uid,
  PerfilUsuario? perfil = _perfilActivo,
}) async {
  tester.view
    ..physicalSize = tamano
    ..devicePixelRatio = 1;
  addTearDown(tester.view.reset);

  final auth = _AuthFalso(uidInicial: uid);
  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        authRepositorioProvider.overrideWithValue(auth),
        perfilRepositorioProvider.overrideWithValue(
          _PerfilesFalsos({'u1': perfil}),
        ),
        relojProvider.overrideWithValue(
          RelojFijo(DateTime.utc(2026, 11, 20, 15)),
        ),
      ],
      child: const PrimorApp(),
    ),
  );
  await tester.pumpAndSettle();
  return auth;
}

void main() {
  setUpAll(() => initializeDateFormatting(localeApp));

  const movil = Size(400, 800);
  const escritorio = Size(1280, 800);
  const etiquetas = ['Inicio', 'Clientes', 'Trabajos', 'Agenda', 'Caja', 'Más'];

  testWidgets('sin sesión muestra el login', (tester) async {
    await _montar(tester, tamano: movil);
    expect(find.text('Ingresar'), findsOneWidget);
    expect(find.byType(NavigationBar), findsNothing);
  });

  testWidgets('login con clave errada muestra el error', (tester) async {
    await _montar(tester, tamano: movil);
    await tester.enterText(find.byType(TextFormField).at(0), 'a@b.co');
    await tester.enterText(find.byType(TextFormField).at(1), 'mala');
    await tester.tap(find.text('Ingresar'));
    await tester.pumpAndSettle();
    expect(find.text('Correo o contraseña incorrectos.'), findsOneWidget);
  });

  testWidgets('login correcto lleva a Inicio con NavigationBar en móvil', (
    tester,
  ) async {
    await _montar(tester, tamano: movil);
    await tester.enterText(find.byType(TextFormField).at(0), 'a@b.co');
    await tester.enterText(find.byType(TextFormField).at(1), 'secreta');
    await tester.tap(find.text('Ingresar'));
    await tester.pumpAndSettle();

    expect(find.byType(NavigationBar), findsOneWidget);
    expect(find.byType(NavigationRail), findsNothing);
    expect(find.text('Hola, Rosa'), findsOneWidget);
    for (final e in etiquetas) {
      expect(
        find.descendant(of: find.byType(NavigationBar), matching: find.text(e)),
        findsOneWidget,
      );
    }
  });

  testWidgets('en escritorio usa NavigationRail y navega', (tester) async {
    await _montar(tester, tamano: escritorio, uid: 'u1');
    expect(find.byType(NavigationRail), findsOneWidget);
    expect(find.byType(NavigationBar), findsNothing);

    await tester.tap(
      find.descendant(
        of: find.byType(NavigationRail),
        matching: find.text('Clientes'),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('Registro de clientes y sus medidas.'), findsOneWidget);
  });

  testWidgets('sin perfil bloquea el acceso con mensaje', (tester) async {
    await _montar(tester, tamano: movil, uid: 'u1', perfil: null);
    expect(find.text('Acceso no permitido'), findsOneWidget);
    expect(find.text(MotivoBloqueo.sinPerfil.mensaje), findsOneWidget);
    expect(find.byType(NavigationBar), findsNothing);
  });

  testWidgets('perfil inactivo bloquea y permite cerrar sesión', (
    tester,
  ) async {
    await _montar(
      tester,
      tamano: movil,
      uid: 'u1',
      perfil: _perfilActivo.copyWith(activo: false),
    );
    expect(find.text(MotivoBloqueo.inactivo.mensaje), findsOneWidget);

    await tester.tap(find.text('Cerrar sesión'));
    await tester.pumpAndSettle();
    expect(find.text('Ingresar'), findsOneWidget);
  });

  testWidgets('cerrar sesión desde Más pide confirmación', (tester) async {
    await _montar(tester, tamano: movil, uid: 'u1');
    await tester.tap(find.text('Más'));
    await tester.pumpAndSettle();
    expect(find.text('Rosa Pérez'), findsOneWidget);

    await tester.tap(find.widgetWithText(ListTile, 'Cerrar sesión'));
    await tester.pumpAndSettle();
    expect(find.byType(AlertDialog), findsOneWidget);

    await tester.tap(find.widgetWithText(FilledButton, 'Cerrar sesión'));
    await tester.pumpAndSettle();
    expect(find.text('Ingresar'), findsOneWidget);
  });

  test('Dia de hoy del reloj fijo', () {
    expect(RelojFijo(DateTime.utc(2026, 11, 20, 15)).hoy(), Dia(2026, 11, 20));
  });
}
