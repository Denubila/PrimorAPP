// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'perfil_repositorio_firestore.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(perfilRepositorio)
final perfilRepositorioProvider = PerfilRepositorioProvider._();

final class PerfilRepositorioProvider
    extends
        $FunctionalProvider<
          PerfilRepositorio,
          PerfilRepositorio,
          PerfilRepositorio
        >
    with $Provider<PerfilRepositorio> {
  PerfilRepositorioProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'perfilRepositorioProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$perfilRepositorioHash();

  @$internal
  @override
  $ProviderElement<PerfilRepositorio> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  PerfilRepositorio create(Ref ref) {
    return perfilRepositorio(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(PerfilRepositorio value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<PerfilRepositorio>(value),
    );
  }
}

String _$perfilRepositorioHash() => r'8821f7ebe62d1581f24e704624a798125ff82c1c';
