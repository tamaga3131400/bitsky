// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'ssh_key.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$SshKey {

 String get id; String get name; String get pem;/// Fehlt sie bei einem geschützten Schlüssel, fragt die App danach.
 String? get passphrase;
/// Create a copy of SshKey
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SshKeyCopyWith<SshKey> get copyWith => _$SshKeyCopyWithImpl<SshKey>(this as SshKey, _$identity);

  /// Serializes this SshKey to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as SshKey;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SshKey&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.pem, _this.pem) || other.pem == _this.pem)&&(identical(other.passphrase, _this.passphrase) || other.passphrase == _this.passphrase));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as SshKey;
  return Object.hash(runtimeType,_this.id,_this.name,_this.pem,_this.passphrase);
}



}

/// @nodoc
abstract mixin class $SshKeyCopyWith<$Res>  {
  factory $SshKeyCopyWith(SshKey value, $Res Function(SshKey) _then) = _$SshKeyCopyWithImpl;
@useResult
$Res call({
 String id, String name, String pem, String? passphrase
});




}
/// @nodoc
class _$SshKeyCopyWithImpl<$Res>
    implements $SshKeyCopyWith<$Res> {
  _$SshKeyCopyWithImpl(this._self, this._then);

  final SshKey _self;
  final $Res Function(SshKey) _then;

/// Create a copy of SshKey
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? pem = null,Object? passphrase = freezed,}) {
  return _then(SshKey(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,pem: null == pem ? _self.pem : pem // ignore: cast_nullable_to_non_nullable
as String,passphrase: freezed == passphrase ? _self.passphrase : passphrase // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [SshKey].
extension SshKeyPatterns on SshKey {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SshKey value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SshKey() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SshKey value)  $default,){
final _that = this;
switch (_that) {
case _SshKey():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SshKey value)?  $default,){
final _that = this;
switch (_that) {
case _SshKey() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  String pem,  String? passphrase)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SshKey() when $default != null:
return $default(_that.id,_that.name,_that.pem,_that.passphrase);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  String pem,  String? passphrase)  $default,) {final _that = this;
switch (_that) {
case _SshKey():
return $default(_that.id,_that.name,_that.pem,_that.passphrase);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  String pem,  String? passphrase)?  $default,) {final _that = this;
switch (_that) {
case _SshKey() when $default != null:
return $default(_that.id,_that.name,_that.pem,_that.passphrase);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SshKey extends SshKey {
  const _SshKey({required this.id, required this.name, required this.pem, this.passphrase}): super._();
  factory _SshKey.fromJson(Map<String, dynamic> json) => _$SshKeyFromJson(json);

@override final  String id;
@override final  String name;
@override final  String pem;
/// Fehlt sie bei einem geschützten Schlüssel, fragt die App danach.
@override final  String? passphrase;

/// Create a copy of SshKey
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SshKeyCopyWith<_SshKey> get copyWith => __$SshKeyCopyWithImpl<_SshKey>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SshKeyToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SshKey&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.pem, pem) || other.pem == pem)&&(identical(other.passphrase, passphrase) || other.passphrase == passphrase));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name,pem,passphrase);
}



}

/// @nodoc
abstract mixin class _$SshKeyCopyWith<$Res> implements $SshKeyCopyWith<$Res> {
  factory _$SshKeyCopyWith(_SshKey value, $Res Function(_SshKey) _then) = __$SshKeyCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, String pem, String? passphrase
});




}
/// @nodoc
class __$SshKeyCopyWithImpl<$Res>
    implements _$SshKeyCopyWith<$Res> {
  __$SshKeyCopyWithImpl(this._self, this._then);

  final _SshKey _self;
  final $Res Function(_SshKey) _then;

/// Create a copy of SshKey
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? pem = null,Object? passphrase = freezed,}) {
  return _then(_SshKey(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,pem: null == pem ? _self.pem : pem // ignore: cast_nullable_to_non_nullable
as String,passphrase: freezed == passphrase ? _self.passphrase : passphrase // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
