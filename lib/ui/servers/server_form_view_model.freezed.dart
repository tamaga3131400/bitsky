// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'server_form_view_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ServerFormData {

/// `null` bei einem neuen Server.
 Server? get server; ServerLogin? get login; List<SshKey> get keys; List<String> get groups; bool get hasHostKey;/// Als Sprungserver möglich, ohne dass ein Kreis entsteht.
 List<Server> get jumpServers;/// So viele Server werden über diesen erreicht.
 int get reachedThrough;
/// Create a copy of ServerFormData
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ServerFormDataCopyWith<ServerFormData> get copyWith => _$ServerFormDataCopyWithImpl<ServerFormData>(this as ServerFormData, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ServerFormData;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ServerFormData&&(identical(other.server, _this.server) || other.server == _this.server)&&(identical(other.login, _this.login) || other.login == _this.login)&&const DeepCollectionEquality().equals(other.keys, _this.keys)&&const DeepCollectionEquality().equals(other.groups, _this.groups)&&(identical(other.hasHostKey, _this.hasHostKey) || other.hasHostKey == _this.hasHostKey)&&const DeepCollectionEquality().equals(other.jumpServers, _this.jumpServers)&&(identical(other.reachedThrough, _this.reachedThrough) || other.reachedThrough == _this.reachedThrough));
}


@override
int get hashCode {
  final _this = this as ServerFormData;
  return Object.hash(runtimeType,_this.server,_this.login,const DeepCollectionEquality().hash(_this.keys),const DeepCollectionEquality().hash(_this.groups),_this.hasHostKey,const DeepCollectionEquality().hash(_this.jumpServers),_this.reachedThrough);
}

@override
String toString() {
  final _this = this as ServerFormData;
  return 'ServerFormData(server: ${_this.server}, login: ${_this.login}, keys: ${_this.keys}, groups: ${_this.groups}, hasHostKey: ${_this.hasHostKey}, jumpServers: ${_this.jumpServers}, reachedThrough: ${_this.reachedThrough})';
}


}

/// @nodoc
abstract mixin class $ServerFormDataCopyWith<$Res>  {
  factory $ServerFormDataCopyWith(ServerFormData value, $Res Function(ServerFormData) _then) = _$ServerFormDataCopyWithImpl;
@useResult
$Res call({
 Server? server, ServerLogin? login, List<SshKey> keys, List<String> groups, bool hasHostKey, List<Server> jumpServers, int reachedThrough
});


$ServerCopyWith<$Res>? get server;$ServerLoginCopyWith<$Res>? get login;

}
/// @nodoc
class _$ServerFormDataCopyWithImpl<$Res>
    implements $ServerFormDataCopyWith<$Res> {
  _$ServerFormDataCopyWithImpl(this._self, this._then);

  final ServerFormData _self;
  final $Res Function(ServerFormData) _then;

/// Create a copy of ServerFormData
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? server = freezed,Object? login = freezed,Object? keys = null,Object? groups = null,Object? hasHostKey = null,Object? jumpServers = null,Object? reachedThrough = null,}) {
  return _then(ServerFormData(
server: freezed == server ? _self.server : server // ignore: cast_nullable_to_non_nullable
as Server?,login: freezed == login ? _self.login : login // ignore: cast_nullable_to_non_nullable
as ServerLogin?,keys: null == keys ? _self.keys : keys // ignore: cast_nullable_to_non_nullable
as List<SshKey>,groups: null == groups ? _self.groups : groups // ignore: cast_nullable_to_non_nullable
as List<String>,hasHostKey: null == hasHostKey ? _self.hasHostKey : hasHostKey // ignore: cast_nullable_to_non_nullable
as bool,jumpServers: null == jumpServers ? _self.jumpServers : jumpServers // ignore: cast_nullable_to_non_nullable
as List<Server>,reachedThrough: null == reachedThrough ? _self.reachedThrough : reachedThrough // ignore: cast_nullable_to_non_nullable
as int,
  ));
}
/// Create a copy of ServerFormData
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ServerCopyWith<$Res>? get server {
    if (_self.server == null) {
    return null;
  }

  return $ServerCopyWith<$Res>(_self.server!, (value) {
    return _then(_self.copyWith(server: value));
  });
}/// Create a copy of ServerFormData
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ServerLoginCopyWith<$Res>? get login {
    if (_self.login == null) {
    return null;
  }

  return $ServerLoginCopyWith<$Res>(_self.login!, (value) {
    return _then(_self.copyWith(login: value));
  });
}
}


/// Adds pattern-matching-related methods to [ServerFormData].
extension ServerFormDataPatterns on ServerFormData {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ServerFormData value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ServerFormData() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ServerFormData value)  $default,){
final _that = this;
switch (_that) {
case _ServerFormData():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ServerFormData value)?  $default,){
final _that = this;
switch (_that) {
case _ServerFormData() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Server? server,  ServerLogin? login,  List<SshKey> keys,  List<String> groups,  bool hasHostKey,  List<Server> jumpServers,  int reachedThrough)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ServerFormData() when $default != null:
return $default(_that.server,_that.login,_that.keys,_that.groups,_that.hasHostKey,_that.jumpServers,_that.reachedThrough);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Server? server,  ServerLogin? login,  List<SshKey> keys,  List<String> groups,  bool hasHostKey,  List<Server> jumpServers,  int reachedThrough)  $default,) {final _that = this;
switch (_that) {
case _ServerFormData():
return $default(_that.server,_that.login,_that.keys,_that.groups,_that.hasHostKey,_that.jumpServers,_that.reachedThrough);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Server? server,  ServerLogin? login,  List<SshKey> keys,  List<String> groups,  bool hasHostKey,  List<Server> jumpServers,  int reachedThrough)?  $default,) {final _that = this;
switch (_that) {
case _ServerFormData() when $default != null:
return $default(_that.server,_that.login,_that.keys,_that.groups,_that.hasHostKey,_that.jumpServers,_that.reachedThrough);case _:
  return null;

}
}

}

/// @nodoc


class _ServerFormData implements ServerFormData {
  const _ServerFormData({required this.server, required this.login, required  List<SshKey> keys, required  List<String> groups, required this.hasHostKey, required  List<Server> jumpServers, required this.reachedThrough}): _keys = keys,_groups = groups,_jumpServers = jumpServers;
  

/// `null` bei einem neuen Server.
@override final  Server? server;
@override final  ServerLogin? login;
 final  List<SshKey> _keys;
@override List<SshKey> get keys {
  if (_keys is EqualUnmodifiableListView) return _keys;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_keys);
}

 final  List<String> _groups;
@override List<String> get groups {
  if (_groups is EqualUnmodifiableListView) return _groups;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_groups);
}

@override final  bool hasHostKey;
/// Als Sprungserver möglich, ohne dass ein Kreis entsteht.
 final  List<Server> _jumpServers;
/// Als Sprungserver möglich, ohne dass ein Kreis entsteht.
@override List<Server> get jumpServers {
  if (_jumpServers is EqualUnmodifiableListView) return _jumpServers;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_jumpServers);
}

/// So viele Server werden über diesen erreicht.
@override final  int reachedThrough;

/// Create a copy of ServerFormData
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ServerFormDataCopyWith<_ServerFormData> get copyWith => __$ServerFormDataCopyWithImpl<_ServerFormData>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ServerFormData&&(identical(other.server, server) || other.server == server)&&(identical(other.login, login) || other.login == login)&&const DeepCollectionEquality().equals(other.keys, _keys)&&const DeepCollectionEquality().equals(other.groups, _groups)&&(identical(other.hasHostKey, hasHostKey) || other.hasHostKey == hasHostKey)&&const DeepCollectionEquality().equals(other.jumpServers, _jumpServers)&&(identical(other.reachedThrough, reachedThrough) || other.reachedThrough == reachedThrough));
}


@override
int get hashCode {
    return Object.hash(runtimeType,server,login,const DeepCollectionEquality().hash(_keys),const DeepCollectionEquality().hash(_groups),hasHostKey,const DeepCollectionEquality().hash(_jumpServers),reachedThrough);
}

@override
String toString() {
    return 'ServerFormData(server: $server, login: $login, keys: $keys, groups: $groups, hasHostKey: $hasHostKey, jumpServers: $jumpServers, reachedThrough: $reachedThrough)';
}


}

/// @nodoc
abstract mixin class _$ServerFormDataCopyWith<$Res> implements $ServerFormDataCopyWith<$Res> {
  factory _$ServerFormDataCopyWith(_ServerFormData value, $Res Function(_ServerFormData) _then) = __$ServerFormDataCopyWithImpl;
@override @useResult
$Res call({
 Server? server, ServerLogin? login, List<SshKey> keys, List<String> groups, bool hasHostKey, List<Server> jumpServers, int reachedThrough
});


@override $ServerCopyWith<$Res>? get server;@override $ServerLoginCopyWith<$Res>? get login;

}
/// @nodoc
class __$ServerFormDataCopyWithImpl<$Res>
    implements _$ServerFormDataCopyWith<$Res> {
  __$ServerFormDataCopyWithImpl(this._self, this._then);

  final _ServerFormData _self;
  final $Res Function(_ServerFormData) _then;

/// Create a copy of ServerFormData
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? server = freezed,Object? login = freezed,Object? keys = null,Object? groups = null,Object? hasHostKey = null,Object? jumpServers = null,Object? reachedThrough = null,}) {
  return _then(_ServerFormData(
server: freezed == server ? _self.server : server // ignore: cast_nullable_to_non_nullable
as Server?,login: freezed == login ? _self.login : login // ignore: cast_nullable_to_non_nullable
as ServerLogin?,keys: null == keys ? _self._keys : keys // ignore: cast_nullable_to_non_nullable
as List<SshKey>,groups: null == groups ? _self._groups : groups // ignore: cast_nullable_to_non_nullable
as List<String>,hasHostKey: null == hasHostKey ? _self.hasHostKey : hasHostKey // ignore: cast_nullable_to_non_nullable
as bool,jumpServers: null == jumpServers ? _self._jumpServers : jumpServers // ignore: cast_nullable_to_non_nullable
as List<Server>,reachedThrough: null == reachedThrough ? _self.reachedThrough : reachedThrough // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

/// Create a copy of ServerFormData
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ServerCopyWith<$Res>? get server {
    if (_self.server == null) {
    return null;
  }

  return $ServerCopyWith<$Res>(_self.server!, (value) {
    return _then(_self.copyWith(server: value));
  });
}/// Create a copy of ServerFormData
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ServerLoginCopyWith<$Res>? get login {
    if (_self.login == null) {
    return null;
  }

  return $ServerLoginCopyWith<$Res>(_self.login!, (value) {
    return _then(_self.copyWith(login: value));
  });
}
}

// dart format on
