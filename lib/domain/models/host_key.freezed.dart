// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'host_key.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$HostKey {

 String get host; int get port;/// Art des Schlüssels, z. B. `ssh-ed25519` oder `ssh-rsa`.
 String get type;/// `SHA256:` und der Wert ohne `=` am Ende, wie bei OpenSSH.
 String get fingerprint;
/// Create a copy of HostKey
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HostKeyCopyWith<HostKey> get copyWith => _$HostKeyCopyWithImpl<HostKey>(this as HostKey, _$identity);

  /// Serializes this HostKey to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as HostKey;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HostKey&&(identical(other.host, _this.host) || other.host == _this.host)&&(identical(other.port, _this.port) || other.port == _this.port)&&(identical(other.type, _this.type) || other.type == _this.type)&&(identical(other.fingerprint, _this.fingerprint) || other.fingerprint == _this.fingerprint));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as HostKey;
  return Object.hash(runtimeType,_this.host,_this.port,_this.type,_this.fingerprint);
}

@override
String toString() {
  final _this = this as HostKey;
  return 'HostKey(host: ${_this.host}, port: ${_this.port}, type: ${_this.type}, fingerprint: ${_this.fingerprint})';
}


}

/// @nodoc
abstract mixin class $HostKeyCopyWith<$Res>  {
  factory $HostKeyCopyWith(HostKey value, $Res Function(HostKey) _then) = _$HostKeyCopyWithImpl;
@useResult
$Res call({
 String host, int port, String type, String fingerprint
});




}
/// @nodoc
class _$HostKeyCopyWithImpl<$Res>
    implements $HostKeyCopyWith<$Res> {
  _$HostKeyCopyWithImpl(this._self, this._then);

  final HostKey _self;
  final $Res Function(HostKey) _then;

/// Create a copy of HostKey
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? host = null,Object? port = null,Object? type = null,Object? fingerprint = null,}) {
  return _then(HostKey(
host: null == host ? _self.host : host // ignore: cast_nullable_to_non_nullable
as String,port: null == port ? _self.port : port // ignore: cast_nullable_to_non_nullable
as int,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,fingerprint: null == fingerprint ? _self.fingerprint : fingerprint // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [HostKey].
extension HostKeyPatterns on HostKey {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _HostKey value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _HostKey() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _HostKey value)  $default,){
final _that = this;
switch (_that) {
case _HostKey():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _HostKey value)?  $default,){
final _that = this;
switch (_that) {
case _HostKey() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String host,  int port,  String type,  String fingerprint)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _HostKey() when $default != null:
return $default(_that.host,_that.port,_that.type,_that.fingerprint);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String host,  int port,  String type,  String fingerprint)  $default,) {final _that = this;
switch (_that) {
case _HostKey():
return $default(_that.host,_that.port,_that.type,_that.fingerprint);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String host,  int port,  String type,  String fingerprint)?  $default,) {final _that = this;
switch (_that) {
case _HostKey() when $default != null:
return $default(_that.host,_that.port,_that.type,_that.fingerprint);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _HostKey extends HostKey {
  const _HostKey({required this.host, required this.port, required this.type, required this.fingerprint}): super._();
  factory _HostKey.fromJson(Map<String, dynamic> json) => _$HostKeyFromJson(json);

@override final  String host;
@override final  int port;
/// Art des Schlüssels, z. B. `ssh-ed25519` oder `ssh-rsa`.
@override final  String type;
/// `SHA256:` und der Wert ohne `=` am Ende, wie bei OpenSSH.
@override final  String fingerprint;

/// Create a copy of HostKey
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$HostKeyCopyWith<_HostKey> get copyWith => __$HostKeyCopyWithImpl<_HostKey>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$HostKeyToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _HostKey&&(identical(other.host, host) || other.host == host)&&(identical(other.port, port) || other.port == port)&&(identical(other.type, type) || other.type == type)&&(identical(other.fingerprint, fingerprint) || other.fingerprint == fingerprint));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,host,port,type,fingerprint);
}

@override
String toString() {
    return 'HostKey(host: $host, port: $port, type: $type, fingerprint: $fingerprint)';
}


}

/// @nodoc
abstract mixin class _$HostKeyCopyWith<$Res> implements $HostKeyCopyWith<$Res> {
  factory _$HostKeyCopyWith(_HostKey value, $Res Function(_HostKey) _then) = __$HostKeyCopyWithImpl;
@override @useResult
$Res call({
 String host, int port, String type, String fingerprint
});




}
/// @nodoc
class __$HostKeyCopyWithImpl<$Res>
    implements _$HostKeyCopyWith<$Res> {
  __$HostKeyCopyWithImpl(this._self, this._then);

  final _HostKey _self;
  final $Res Function(_HostKey) _then;

/// Create a copy of HostKey
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? host = null,Object? port = null,Object? type = null,Object? fingerprint = null,}) {
  return _then(_HostKey(
host: null == host ? _self.host : host // ignore: cast_nullable_to_non_nullable
as String,port: null == port ? _self.port : port // ignore: cast_nullable_to_non_nullable
as int,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,fingerprint: null == fingerprint ? _self.fingerprint : fingerprint // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
