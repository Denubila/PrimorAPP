import 'package:primorapp/features/auth/data/auth_repositorio_firebase.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'login_controlador.g.dart';

/// Envía el formulario de inicio de sesión. La navegación posterior la hace
/// el router al cambiar el estado de sesión.
@riverpod
class LoginControlador extends _$LoginControlador {
  @override
  FutureOr<void> build() {}

  Future<void> ingresar({
    required String email,
    required String clave,
  }) async {
    state = const AsyncLoading();
    final repositorio = ref.read(authRepositorioProvider);
    final resultado = await AsyncValue.guard(
      () => repositorio.ingresar(email: email, clave: clave),
    );
    if (ref.mounted) state = resultado;
  }
}
