// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'login_controlador.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Envía el formulario de inicio de sesión. La navegación posterior la hace
/// el router al cambiar el estado de sesión.

@ProviderFor(LoginControlador)
final loginControladorProvider = LoginControladorProvider._();

/// Envía el formulario de inicio de sesión. La navegación posterior la hace
/// el router al cambiar el estado de sesión.
final class LoginControladorProvider
    extends $AsyncNotifierProvider<LoginControlador, void> {
  /// Envía el formulario de inicio de sesión. La navegación posterior la hace
  /// el router al cambiar el estado de sesión.
  LoginControladorProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'loginControladorProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$loginControladorHash();

  @$internal
  @override
  LoginControlador create() => LoginControlador();
}

String _$loginControladorHash() => r'633b3cc90739399529f7e0911322939dc7ab0108';

/// Envía el formulario de inicio de sesión. La navegación posterior la hace
/// el router al cambiar el estado de sesión.

abstract class _$LoginControlador extends $AsyncNotifier<void> {
  FutureOr<void> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref = this.ref as $Ref<AsyncValue<void>, void>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<void>, void>,
              AsyncValue<void>,
              Object?,
              Object?
            >;
    element.handleCreate(ref, build);
  }
}
