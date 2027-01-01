// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'sync_key.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$SyncKey {

/// Base64: wie der Schlüssel abgeleitet wurde. Steht so auch am Anfang der
/// Datei, daran ist zu erkennen, ob er dazu passt.
 String get origin;/// Base64.
 String get key;
/// Create a copy of SyncKey
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SyncKeyCopyWith<SyncKey> get copyWith => _$SyncKeyCopyWithImpl<SyncKey>(this as SyncKey, _$identity);

  /// Serializes this SyncKey to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as SyncKey;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SyncKey&&(identical(other.origin, _this.origin) || other.origin == _this.origin)&&(identical(other.key, _this.key) || other.key == _this.key));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as SyncKey;
  return Object.hash(runtimeType,_this.origin,_this.key);
}



}

/// @nodoc
abstract mixin class $SyncKeyCopyWith<$Res>  {
  factory $SyncKeyCopyWith(SyncKey value, $Res Function(SyncKey) _then) = _$SyncKeyCopyWithImpl;
@useResult
$Res call({
 String origin, String key
});




}
/// @nodoc
class _$SyncKeyCopyWithImpl<$Res>
    implements $SyncKeyCopyWith<$Res> {
  _$SyncKeyCopyWithImpl(this._self, this._then);

  final SyncKey _self;
  final $Res Function(SyncKey) _then;

/// Create a copy of SyncKey
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? origin = null,Object? key = null,}) {
  return _then(SyncKey(
origin: null == origin ? _self.origin : origin // ignore: cast_nullable_to_non_nullable
as String,key: null == key ? _self.key : key // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [SyncKey].
extension SyncKeyPatterns on SyncKey {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SyncKey value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SyncKey() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SyncKey value)  $default,){
final _that = this;
switch (_that) {
case _SyncKey():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SyncKey value)?  $default,){
final _that = this;
switch (_that) {
case _SyncKey() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String origin,  String key)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SyncKey() when $default != null:
return $default(_that.origin,_that.key);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String origin,  String key)  $default,) {final _that = this;
switch (_that) {
case _SyncKey():
return $default(_that.origin,_that.key);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String origin,  String key)?  $default,) {final _that = this;
switch (_that) {
case _SyncKey() when $default != null:
return $default(_that.origin,_that.key);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SyncKey extends SyncKey {
  const _SyncKey({required this.origin, required this.key}): super._();
  factory _SyncKey.fromJson(Map<String, dynamic> json) => _$SyncKeyFromJson(json);

/// Base64: wie der Schlüssel abgeleitet wurde. Steht so auch am Anfang der
/// Datei, daran ist zu erkennen, ob er dazu passt.
@override final  String origin;
/// Base64.
@override final  String key;

/// Create a copy of SyncKey
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SyncKeyCopyWith<_SyncKey> get copyWith => __$SyncKeyCopyWithImpl<_SyncKey>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SyncKeyToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SyncKey&&(identical(other.origin, origin) || other.origin == origin)&&(identical(other.key, key) || other.key == key));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,origin,key);
}



}

/// @nodoc
abstract mixin class _$SyncKeyCopyWith<$Res> implements $SyncKeyCopyWith<$Res> {
  factory _$SyncKeyCopyWith(_SyncKey value, $Res Function(_SyncKey) _then) = __$SyncKeyCopyWithImpl;
@override @useResult
$Res call({
 String origin, String key
});




}
/// @nodoc
class __$SyncKeyCopyWithImpl<$Res>
    implements _$SyncKeyCopyWith<$Res> {
  __$SyncKeyCopyWithImpl(this._self, this._then);

  final _SyncKey _self;
  final $Res Function(_SyncKey) _then;

/// Create a copy of SyncKey
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? origin = null,Object? key = null,}) {
  return _then(_SyncKey(
origin: null == origin ? _self.origin : origin // ignore: cast_nullable_to_non_nullable
as String,key: null == key ? _self.key : key // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
