// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'credential.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$Credential {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is Credential);
}


@override
int get hashCode => runtimeType.hashCode;



}

/// @nodoc
class $CredentialCopyWith<$Res>  {
$CredentialCopyWith(Credential _, $Res Function(Credential) __);
}


/// Adds pattern-matching-related methods to [Credential].
extension CredentialPatterns on Credential {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( PasswordCredential value)?  password,TResult Function( KeyCredential value)?  key,required TResult orElse(),}){
final _that = this;
switch (_that) {
case PasswordCredential() when password != null:
return password(_that);case KeyCredential() when key != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( PasswordCredential value)  password,required TResult Function( KeyCredential value)  key,}){
final _that = this;
switch (_that) {
case PasswordCredential():
return password(_that);case KeyCredential():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( PasswordCredential value)?  password,TResult? Function( KeyCredential value)?  key,}){
final _that = this;
switch (_that) {
case PasswordCredential() when password != null:
return password(_that);case KeyCredential() when key != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( String password)?  password,TResult Function( String pem,  String? passphrase)?  key,required TResult orElse(),}) {final _that = this;
switch (_that) {
case PasswordCredential() when password != null:
return password(_that.password);case KeyCredential() when key != null:
return key(_that.pem,_that.passphrase);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( String password)  password,required TResult Function( String pem,  String? passphrase)  key,}) {final _that = this;
switch (_that) {
case PasswordCredential():
return password(_that.password);case KeyCredential():
return key(_that.pem,_that.passphrase);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( String password)?  password,TResult? Function( String pem,  String? passphrase)?  key,}) {final _that = this;
switch (_that) {
case PasswordCredential() when password != null:
return password(_that.password);case KeyCredential() when key != null:
return key(_that.pem,_that.passphrase);case _:
  return null;

}
}

}

/// @nodoc


class PasswordCredential extends Credential {
  const PasswordCredential(this.password): super._();
  

 final  String password;

/// Create a copy of Credential
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PasswordCredentialCopyWith<PasswordCredential> get copyWith => _$PasswordCredentialCopyWithImpl<PasswordCredential>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is PasswordCredential&&(identical(other.password, password) || other.password == password));
}


@override
int get hashCode {
    return Object.hash(runtimeType,password);
}



}

/// @nodoc
abstract mixin class $PasswordCredentialCopyWith<$Res> implements $CredentialCopyWith<$Res> {
  factory $PasswordCredentialCopyWith(PasswordCredential value, $Res Function(PasswordCredential) _then) = _$PasswordCredentialCopyWithImpl;
@useResult
$Res call({
 String password
});




}
/// @nodoc
class _$PasswordCredentialCopyWithImpl<$Res>
    implements $PasswordCredentialCopyWith<$Res> {
  _$PasswordCredentialCopyWithImpl(this._self, this._then);

  final PasswordCredential _self;
  final $Res Function(PasswordCredential) _then;

/// Create a copy of Credential
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? password = null,}) {
  return _then(PasswordCredential(
null == password ? _self.password : password // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class KeyCredential extends Credential {
  const KeyCredential(this.pem, {this.passphrase}): super._();
  

 final  String pem;
 final  String? passphrase;

/// Create a copy of Credential
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$KeyCredentialCopyWith<KeyCredential> get copyWith => _$KeyCredentialCopyWithImpl<KeyCredential>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is KeyCredential&&(identical(other.pem, pem) || other.pem == pem)&&(identical(other.passphrase, passphrase) || other.passphrase == passphrase));
}


@override
int get hashCode {
    return Object.hash(runtimeType,pem,passphrase);
}



}

/// @nodoc
abstract mixin class $KeyCredentialCopyWith<$Res> implements $CredentialCopyWith<$Res> {
  factory $KeyCredentialCopyWith(KeyCredential value, $Res Function(KeyCredential) _then) = _$KeyCredentialCopyWithImpl;
@useResult
$Res call({
 String pem, String? passphrase
});




}
/// @nodoc
class _$KeyCredentialCopyWithImpl<$Res>
    implements $KeyCredentialCopyWith<$Res> {
  _$KeyCredentialCopyWithImpl(this._self, this._then);

  final KeyCredential _self;
  final $Res Function(KeyCredential) _then;

/// Create a copy of Credential
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? pem = null,Object? passphrase = freezed,}) {
  return _then(KeyCredential(
null == pem ? _self.pem : pem // ignore: cast_nullable_to_non_nullable
as String,passphrase: freezed == passphrase ? _self.passphrase : passphrase // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
