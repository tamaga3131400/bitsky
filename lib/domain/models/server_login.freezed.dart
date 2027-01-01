// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'server_login.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
ServerLogin _$ServerLoginFromJson(
  Map<String, dynamic> json
) {
        switch (json['runtimeType']) {
                  case 'password':
          return PasswordLogin.fromJson(
            json
          );
                case 'key':
          return KeyLogin.fromJson(
            json
          );
        
          default:
            throw CheckedFromJsonException(
  json,
  'runtimeType',
  'ServerLogin',
  'Invalid union type "${json['runtimeType']}"!'
);
        }
      
}

/// @nodoc
mixin _$ServerLogin {



  /// Serializes this ServerLogin to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ServerLogin);
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => runtimeType.hashCode;



}

/// @nodoc
class $ServerLoginCopyWith<$Res>  {
$ServerLoginCopyWith(ServerLogin _, $Res Function(ServerLogin) __);
}


/// Adds pattern-matching-related methods to [ServerLogin].
extension ServerLoginPatterns on ServerLogin {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( PasswordLogin value)?  password,TResult Function( KeyLogin value)?  key,required TResult orElse(),}){
final _that = this;
switch (_that) {
case PasswordLogin() when password != null:
return password(_that);case KeyLogin() when key != null:
return key(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( PasswordLogin value)  password,required TResult Function( KeyLogin value)  key,}){
final _that = this;
switch (_that) {
case PasswordLogin():
return password(_that);case KeyLogin():
return key(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( PasswordLogin value)?  password,TResult? Function( KeyLogin value)?  key,}){
final _that = this;
switch (_that) {
case PasswordLogin() when password != null:
return password(_that);case KeyLogin() when key != null:
return key(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( String password)?  password,TResult Function( String keyId)?  key,required TResult orElse(),}) {final _that = this;
switch (_that) {
case PasswordLogin() when password != null:
return password(_that.password);case KeyLogin() when key != null:
return key(_that.keyId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( String password)  password,required TResult Function( String keyId)  key,}) {final _that = this;
switch (_that) {
case PasswordLogin():
return password(_that.password);case KeyLogin():
return key(_that.keyId);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( String password)?  password,TResult? Function( String keyId)?  key,}) {final _that = this;
switch (_that) {
case PasswordLogin() when password != null:
return password(_that.password);case KeyLogin() when key != null:
return key(_that.keyId);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class PasswordLogin extends ServerLogin {
  const PasswordLogin(this.password, { String? $type}): $type = $type ?? 'password',super._();
  factory PasswordLogin.fromJson(Map<String, dynamic> json) => _$PasswordLoginFromJson(json);

 final  String password;

@JsonKey(name: 'runtimeType')
final String $type;


/// Create a copy of ServerLogin
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PasswordLoginCopyWith<PasswordLogin> get copyWith => _$PasswordLoginCopyWithImpl<PasswordLogin>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PasswordLoginToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is PasswordLogin&&(identical(other.password, password) || other.password == password));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,password);
}



}

/// @nodoc
abstract mixin class $PasswordLoginCopyWith<$Res> implements $ServerLoginCopyWith<$Res> {
  factory $PasswordLoginCopyWith(PasswordLogin value, $Res Function(PasswordLogin) _then) = _$PasswordLoginCopyWithImpl;
@useResult
$Res call({
 String password
});




}
/// @nodoc
class _$PasswordLoginCopyWithImpl<$Res>
    implements $PasswordLoginCopyWith<$Res> {
  _$PasswordLoginCopyWithImpl(this._self, this._then);

  final PasswordLogin _self;
  final $Res Function(PasswordLogin) _then;

/// Create a copy of ServerLogin
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? password = null,}) {
  return _then(PasswordLogin(
null == password ? _self.password : password // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc
@JsonSerializable()

class KeyLogin extends ServerLogin {
  const KeyLogin(this.keyId, { String? $type}): $type = $type ?? 'key',super._();
  factory KeyLogin.fromJson(Map<String, dynamic> json) => _$KeyLoginFromJson(json);

 final  String keyId;

@JsonKey(name: 'runtimeType')
final String $type;


/// Create a copy of ServerLogin
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$KeyLoginCopyWith<KeyLogin> get copyWith => _$KeyLoginCopyWithImpl<KeyLogin>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$KeyLoginToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is KeyLogin&&(identical(other.keyId, keyId) || other.keyId == keyId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,keyId);
}



}

/// @nodoc
abstract mixin class $KeyLoginCopyWith<$Res> implements $ServerLoginCopyWith<$Res> {
  factory $KeyLoginCopyWith(KeyLogin value, $Res Function(KeyLogin) _then) = _$KeyLoginCopyWithImpl;
@useResult
$Res call({
 String keyId
});




}
/// @nodoc
class _$KeyLoginCopyWithImpl<$Res>
    implements $KeyLoginCopyWith<$Res> {
  _$KeyLoginCopyWithImpl(this._self, this._then);

  final KeyLogin _self;
  final $Res Function(KeyLogin) _then;

/// Create a copy of ServerLogin
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? keyId = null,}) {
  return _then(KeyLogin(
null == keyId ? _self.keyId : keyId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
