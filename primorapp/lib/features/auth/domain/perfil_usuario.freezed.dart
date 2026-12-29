// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'perfil_usuario.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$PerfilUsuario {

 String get uid; String get nombre; String get email; RolUsuario get rol; bool get activo; DateTime? get creadoEn;
/// Create a copy of PerfilUsuario
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PerfilUsuarioCopyWith<PerfilUsuario> get copyWith => _$PerfilUsuarioCopyWithImpl<PerfilUsuario>(this as PerfilUsuario, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PerfilUsuario&&(identical(other.uid, uid) || other.uid == uid)&&(identical(other.nombre, nombre) || other.nombre == nombre)&&(identical(other.email, email) || other.email == email)&&(identical(other.rol, rol) || other.rol == rol)&&(identical(other.activo, activo) || other.activo == activo)&&(identical(other.creadoEn, creadoEn) || other.creadoEn == creadoEn));
}


@override
int get hashCode => Object.hash(runtimeType,uid,nombre,email,rol,activo,creadoEn);

@override
String toString() {
  return 'PerfilUsuario(uid: $uid, nombre: $nombre, email: $email, rol: $rol, activo: $activo, creadoEn: $creadoEn)';
}


}

/// @nodoc
abstract mixin class $PerfilUsuarioCopyWith<$Res>  {
  factory $PerfilUsuarioCopyWith(PerfilUsuario value, $Res Function(PerfilUsuario) _then) = _$PerfilUsuarioCopyWithImpl;
@useResult
$Res call({
 String uid, String nombre, String email, RolUsuario rol, bool activo, DateTime? creadoEn
});




}
/// @nodoc
class _$PerfilUsuarioCopyWithImpl<$Res>
    implements $PerfilUsuarioCopyWith<$Res> {
  _$PerfilUsuarioCopyWithImpl(this._self, this._then);

  final PerfilUsuario _self;
  final $Res Function(PerfilUsuario) _then;

/// Create a copy of PerfilUsuario
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? uid = null,Object? nombre = null,Object? email = null,Object? rol = null,Object? activo = null,Object? creadoEn = freezed,}) {
  return _then(_self.copyWith(
uid: null == uid ? _self.uid : uid // ignore: cast_nullable_to_non_nullable
as String,nombre: null == nombre ? _self.nombre : nombre // ignore: cast_nullable_to_non_nullable
as String,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,rol: null == rol ? _self.rol : rol // ignore: cast_nullable_to_non_nullable
as RolUsuario,activo: null == activo ? _self.activo : activo // ignore: cast_nullable_to_non_nullable
as bool,creadoEn: freezed == creadoEn ? _self.creadoEn : creadoEn // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [PerfilUsuario].
extension PerfilUsuarioPatterns on PerfilUsuario {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PerfilUsuario value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PerfilUsuario() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PerfilUsuario value)  $default,){
final _that = this;
switch (_that) {
case _PerfilUsuario():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PerfilUsuario value)?  $default,){
final _that = this;
switch (_that) {
case _PerfilUsuario() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String uid,  String nombre,  String email,  RolUsuario rol,  bool activo,  DateTime? creadoEn)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PerfilUsuario() when $default != null:
return $default(_that.uid,_that.nombre,_that.email,_that.rol,_that.activo,_that.creadoEn);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String uid,  String nombre,  String email,  RolUsuario rol,  bool activo,  DateTime? creadoEn)  $default,) {final _that = this;
switch (_that) {
case _PerfilUsuario():
return $default(_that.uid,_that.nombre,_that.email,_that.rol,_that.activo,_that.creadoEn);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String uid,  String nombre,  String email,  RolUsuario rol,  bool activo,  DateTime? creadoEn)?  $default,) {final _that = this;
switch (_that) {
case _PerfilUsuario() when $default != null:
return $default(_that.uid,_that.nombre,_that.email,_that.rol,_that.activo,_that.creadoEn);case _:
  return null;

}
}

}

/// @nodoc


class _PerfilUsuario extends PerfilUsuario {
  const _PerfilUsuario({required this.uid, required this.nombre, required this.email, required this.rol, required this.activo, this.creadoEn}): super._();
  

@override final  String uid;
@override final  String nombre;
@override final  String email;
@override final  RolUsuario rol;
@override final  bool activo;
@override final  DateTime? creadoEn;

/// Create a copy of PerfilUsuario
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PerfilUsuarioCopyWith<_PerfilUsuario> get copyWith => __$PerfilUsuarioCopyWithImpl<_PerfilUsuario>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PerfilUsuario&&(identical(other.uid, uid) || other.uid == uid)&&(identical(other.nombre, nombre) || other.nombre == nombre)&&(identical(other.email, email) || other.email == email)&&(identical(other.rol, rol) || other.rol == rol)&&(identical(other.activo, activo) || other.activo == activo)&&(identical(other.creadoEn, creadoEn) || other.creadoEn == creadoEn));
}


@override
int get hashCode => Object.hash(runtimeType,uid,nombre,email,rol,activo,creadoEn);

@override
String toString() {
  return 'PerfilUsuario(uid: $uid, nombre: $nombre, email: $email, rol: $rol, activo: $activo, creadoEn: $creadoEn)';
}


}

/// @nodoc
abstract mixin class _$PerfilUsuarioCopyWith<$Res> implements $PerfilUsuarioCopyWith<$Res> {
  factory _$PerfilUsuarioCopyWith(_PerfilUsuario value, $Res Function(_PerfilUsuario) _then) = __$PerfilUsuarioCopyWithImpl;
@override @useResult
$Res call({
 String uid, String nombre, String email, RolUsuario rol, bool activo, DateTime? creadoEn
});




}
/// @nodoc
class __$PerfilUsuarioCopyWithImpl<$Res>
    implements _$PerfilUsuarioCopyWith<$Res> {
  __$PerfilUsuarioCopyWithImpl(this._self, this._then);

  final _PerfilUsuario _self;
  final $Res Function(_PerfilUsuario) _then;

/// Create a copy of PerfilUsuario
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? uid = null,Object? nombre = null,Object? email = null,Object? rol = null,Object? activo = null,Object? creadoEn = freezed,}) {
  return _then(_PerfilUsuario(
uid: null == uid ? _self.uid : uid // ignore: cast_nullable_to_non_nullable
as String,nombre: null == nombre ? _self.nombre : nombre // ignore: cast_nullable_to_non_nullable
as String,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,rol: null == rol ? _self.rol : rol // ignore: cast_nullable_to_non_nullable
as RolUsuario,activo: null == activo ? _self.activo : activo // ignore: cast_nullable_to_non_nullable
as bool,creadoEn: freezed == creadoEn ? _self.creadoEn : creadoEn // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}

// dart format on
