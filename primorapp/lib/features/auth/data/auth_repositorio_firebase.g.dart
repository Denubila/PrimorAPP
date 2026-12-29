// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'auth_repositorio_firebase.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(authRepositorio)
final authRepositorioProvider = AuthRepositorioProvider._();

final class AuthRepositorioProvider
    extends
        $FunctionalProvider<AuthRepositorio, AuthRepositorio, AuthRepositorio>
    with $Provider<AuthRepositorio> {
  AuthRepositorioProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'authRepositorioProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$authRepositorioHash();

  @$internal
  @override
  $ProviderElement<AuthRepositorio> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  AuthRepositorio create(Ref ref) {
    return authRepositorio(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AuthRepositorio value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AuthRepositorio>(value),
    );
  }
}

String _$authRepositorioHash() => r'6a18dc760387905b94ca26e862485e704c4de6e3';
