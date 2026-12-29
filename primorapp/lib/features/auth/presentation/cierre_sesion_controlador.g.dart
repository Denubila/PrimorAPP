// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'cierre_sesion_controlador.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Cierra la sesión actual. El router lleva al login al cambiar la sesión.

@ProviderFor(CierreSesionControlador)
final cierreSesionControladorProvider = CierreSesionControladorProvider._();

/// Cierra la sesión actual. El router lleva al login al cambiar la sesión.
final class CierreSesionControladorProvider
    extends $AsyncNotifierProvider<CierreSesionControlador, void> {
  /// Cierra la sesión actual. El router lleva al login al cambiar la sesión.
  CierreSesionControladorProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'cierreSesionControladorProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$cierreSesionControladorHash();

  @$internal
  @override
  CierreSesionControlador create() => CierreSesionControlador();
}

String _$cierreSesionControladorHash() =>
    r'86e7347a95dd7c0513e8cc28866240d48689dd6e';

/// Cierra la sesión actual. El router lleva al login al cambiar la sesión.

abstract class _$CierreSesionControlador extends $AsyncNotifier<void> {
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
