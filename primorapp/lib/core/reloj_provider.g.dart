// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'reloj_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Reloj de la app. Sobrescribir en tests con `RelojFijo`.

@ProviderFor(reloj)
final relojProvider = RelojProvider._();

/// Reloj de la app. Sobrescribir en tests con `RelojFijo`.

final class RelojProvider extends $FunctionalProvider<Reloj, Reloj, Reloj>
    with $Provider<Reloj> {
  /// Reloj de la app. Sobrescribir en tests con `RelojFijo`.
  RelojProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'relojProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$relojHash();

  @$internal
  @override
  $ProviderElement<Reloj> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  Reloj create(Ref ref) {
    return reloj(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(Reloj value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<Reloj>(value),
    );
  }
}

String _$relojHash() => r'02ad2a95eb7140f6b2993e2133be5f29d1df9e9a';
