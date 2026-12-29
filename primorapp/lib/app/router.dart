import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';
import 'package:primorapp/app/rutas.dart';
import 'package:primorapp/app/shell_principal.dart';
import 'package:primorapp/core/widgets/pantalla_carga.dart';
import 'package:primorapp/features/agenda/presentation/agenda_pantalla.dart';
import 'package:primorapp/features/auth/domain/estado_sesion.dart';
import 'package:primorapp/features/auth/presentation/acceso_bloqueado_pantalla.dart';
import 'package:primorapp/features/auth/presentation/login_pantalla.dart';
import 'package:primorapp/features/auth/presentation/sesion_providers.dart';
import 'package:primorapp/features/clientes/presentation/clientes_pantalla.dart';
import 'package:primorapp/features/configuracion/presentation/mas_pantalla.dart';
import 'package:primorapp/features/cuentas/presentation/caja_pantalla.dart';
import 'package:primorapp/features/inicio/presentation/inicio_pantalla.dart';
import 'package:primorapp/features/trabajos/presentation/trabajos_pantalla.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'router.g.dart';

/// Router de la app con redirección según la sesión.
@Riverpod(keepAlive: true)
GoRouter router(Ref ref) {
  final sesion = ValueNotifier<EstadoSesion>(ref.read(estadoSesionProvider));
  ref
    ..listen(estadoSesionProvider, (_, nuevo) => sesion.value = nuevo)
    ..onDispose(sesion.dispose);

  final router = GoRouter(
    initialLocation: Rutas.inicio,
    refreshListenable: sesion,
    redirect: (_, estado) =>
        redirigirSegunSesion(sesion.value, estado.matchedLocation),
    routes: [
      GoRoute(
        path: Rutas.cargando,
        builder: (_, _) => const PantallaCarga(),
      ),
      GoRoute(
        path: Rutas.login,
        builder: (_, _) => const LoginPantalla(),
      ),
      GoRoute(
        path: Rutas.bloqueado,
        builder: (_, _) => const AccesoBloqueadoPantalla(),
      ),
      StatefulShellRoute.indexedStack(
        builder: (_, _, shell) => ShellPrincipal(navegacion: shell),
        branches: [
          _rama(Rutas.inicio, const InicioPantalla()),
          _rama(Rutas.clientes, const ClientesPantalla()),
          _rama(Rutas.trabajos, const TrabajosPantalla()),
          _rama(Rutas.agenda, const AgendaPantalla()),
          _rama(Rutas.caja, const CajaPantalla()),
          _rama(Rutas.mas, const MasPantalla()),
        ],
      ),
    ],
  );
  ref.onDispose(router.dispose);
  return router;
}

StatefulShellBranch _rama(String ruta, Widget pantalla) => StatefulShellBranch(
  routes: [GoRoute(path: ruta, builder: (_, _) => pantalla)],
);
