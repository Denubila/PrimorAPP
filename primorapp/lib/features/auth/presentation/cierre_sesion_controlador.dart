import 'package:primorapp/features/auth/data/auth_repositorio_firebase.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'cierre_sesion_controlador.g.dart';

/// Cierra la sesión actual. El router lleva al login al cambiar la sesión.
@riverpod
class CierreSesionControlador extends _$CierreSesionControlador {
  @override
  FutureOr<void> build() {}

  Future<void> cerrarSesion() async {
    state = const AsyncLoading();
    final repositorio = ref.read(authRepositorioProvider);
    final resultado = await AsyncValue.guard(repositorio.cerrarSesion);
    if (ref.mounted) state = resultado;
  }
}
