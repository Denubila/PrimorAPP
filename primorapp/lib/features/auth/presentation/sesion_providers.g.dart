// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sesion_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// uid del usuario autenticado (`null` sin sesión).

@ProviderFor(uidSesion)
final uidSesionProvider = UidSesionProvider._();

/// uid del usuario autenticado (`null` sin sesión).

final class UidSesionProvider
    extends $FunctionalProvider<AsyncValue<String?>, String?, Stream<String?>>
    with $FutureModifier<String?>, $StreamProvider<String?> {
  /// uid del usuario autenticado (`null` sin sesión).
  UidSesionProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'uidSesionProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$uidSesionHash();

  @$internal
  @override
  $StreamProviderElement<String?> $createElement($ProviderPointer pointer) =>
      $StreamProviderElement(pointer);

  @override
  Stream<String?> create(Ref ref) {
    return uidSesion(ref);
  }
}

String _$uidSesionHash() => r'8d03e188ced28d5d7737c4bbdc9839990741086a';

/// Perfil `usuarios/{uid}` en tiempo real. Si el dueño desactiva a un
/// usuario, su sesión se bloquea de inmediato.

@ProviderFor(perfilUsuario)
final perfilUsuarioProvider = PerfilUsuarioFamily._();

/// Perfil `usuarios/{uid}` en tiempo real. Si el dueño desactiva a un
/// usuario, su sesión se bloquea de inmediato.

final class PerfilUsuarioProvider
    extends
        $FunctionalProvider<
          AsyncValue<PerfilUsuario?>,
          PerfilUsuario?,
          Stream<PerfilUsuario?>
        >
    with $FutureModifier<PerfilUsuario?>, $StreamProvider<PerfilUsuario?> {
  /// Perfil `usuarios/{uid}` en tiempo real. Si el dueño desactiva a un
  /// usuario, su sesión se bloquea de inmediato.
  PerfilUsuarioProvider._({
    required PerfilUsuarioFamily super.from,
    required String super.argument,
  }) : super(
         retry: _sinReintento,
         name: r'perfilUsuarioProvider',
         isAutoDispose: false,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$perfilUsuarioHash();

  @override
  String toString() {
    return r'perfilUsuarioProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $StreamProviderElement<PerfilUsuario?> $createElement(
    $ProviderPointer pointer,
  ) => $StreamProviderElement(pointer);

  @override
  Stream<PerfilUsuario?> create(Ref ref) {
    final argument = this.argument as String;
    return perfilUsuario(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is PerfilUsuarioProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$perfilUsuarioHash() => r'1b8a0e79172753660d6885b628c24aeb4298f2c0';

/// Perfil `usuarios/{uid}` en tiempo real. Si el dueño desactiva a un
/// usuario, su sesión se bloquea de inmediato.

final class PerfilUsuarioFamily extends $Family
    with $FunctionalFamilyOverride<Stream<PerfilUsuario?>, String> {
  PerfilUsuarioFamily._()
    : super(
        retry: _sinReintento,
        name: r'perfilUsuarioProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: false,
      );

  /// Perfil `usuarios/{uid}` en tiempo real. Si el dueño desactiva a un
  /// usuario, su sesión se bloquea de inmediato.

  PerfilUsuarioProvider call(String uid) =>
      PerfilUsuarioProvider._(argument: uid, from: this);

  @override
  String toString() => r'perfilUsuarioProvider';
}

/// Estado de acceso a la app. Lo usa el router para redirigir.

@ProviderFor(estadoSesion)
final estadoSesionProvider = EstadoSesionProvider._();

/// Estado de acceso a la app. Lo usa el router para redirigir.

final class EstadoSesionProvider
    extends $FunctionalProvider<EstadoSesion, EstadoSesion, EstadoSesion>
    with $Provider<EstadoSesion> {
  /// Estado de acceso a la app. Lo usa el router para redirigir.
  EstadoSesionProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'estadoSesionProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$estadoSesionHash();

  @$internal
  @override
  $ProviderElement<EstadoSesion> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  EstadoSesion create(Ref ref) {
    return estadoSesion(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(EstadoSesion value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<EstadoSesion>(value),
    );
  }
}

String _$estadoSesionHash() => r'f72b7c182bede9b372184d52ad44c0a9826320b7';

/// Perfil del usuario con sesión activa, o `null`.

@ProviderFor(perfilActual)
final perfilActualProvider = PerfilActualProvider._();

/// Perfil del usuario con sesión activa, o `null`.

final class PerfilActualProvider
    extends $FunctionalProvider<PerfilUsuario?, PerfilUsuario?, PerfilUsuario?>
    with $Provider<PerfilUsuario?> {
  /// Perfil del usuario con sesión activa, o `null`.
  PerfilActualProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'perfilActualProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$perfilActualHash();

  @$internal
  @override
  $ProviderElement<PerfilUsuario?> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  PerfilUsuario? create(Ref ref) {
    return perfilActual(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(PerfilUsuario? value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<PerfilUsuario?>(value),
    );
  }
}

String _$perfilActualHash() => r'ce4721f55d02726b16dfb8617f816b5c06bd7159';
