// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'sessions_view_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$TabStatus {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is TabStatus);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'TabStatus()';
}


}

/// @nodoc
class $TabStatusCopyWith<$Res>  {
$TabStatusCopyWith(TabStatus _, $Res Function(TabStatus) __);
}


/// Adds pattern-matching-related methods to [TabStatus].
extension TabStatusPatterns on TabStatus {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( TabReady value)?  ready,TResult Function( TabConnecting value)?  connecting,TResult Function( TabAskHostKey value)?  askHostKey,TResult Function( TabHostKeyChanged value)?  hostKeyChanged,TResult Function( TabAskPassword value)?  askPassword,TResult Function( TabAskPassphrase value)?  askPassphrase,TResult Function( TabConnected value)?  connected,TResult Function( TabReconnecting value)?  reconnecting,TResult Function( TabClosed value)?  closed,TResult Function( TabFailed value)?  failed,required TResult orElse(),}){
final _that = this;
switch (_that) {
case TabReady() when ready != null:
return ready(_that);case TabConnecting() when connecting != null:
return connecting(_that);case TabAskHostKey() when askHostKey != null:
return askHostKey(_that);case TabHostKeyChanged() when hostKeyChanged != null:
return hostKeyChanged(_that);case TabAskPassword() when askPassword != null:
return askPassword(_that);case TabAskPassphrase() when askPassphrase != null:
return askPassphrase(_that);case TabConnected() when connected != null:
return connected(_that);case TabReconnecting() when reconnecting != null:
return reconnecting(_that);case TabClosed() when closed != null:
return closed(_that);case TabFailed() when failed != null:
return failed(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( TabReady value)  ready,required TResult Function( TabConnecting value)  connecting,required TResult Function( TabAskHostKey value)  askHostKey,required TResult Function( TabHostKeyChanged value)  hostKeyChanged,required TResult Function( TabAskPassword value)  askPassword,required TResult Function( TabAskPassphrase value)  askPassphrase,required TResult Function( TabConnected value)  connected,required TResult Function( TabReconnecting value)  reconnecting,required TResult Function( TabClosed value)  closed,required TResult Function( TabFailed value)  failed,}){
final _that = this;
switch (_that) {
case TabReady():
return ready(_that);case TabConnecting():
return connecting(_that);case TabAskHostKey():
return askHostKey(_that);case TabHostKeyChanged():
return hostKeyChanged(_that);case TabAskPassword():
return askPassword(_that);case TabAskPassphrase():
return askPassphrase(_that);case TabConnected():
return connected(_that);case TabReconnecting():
return reconnecting(_that);case TabClosed():
return closed(_that);case TabFailed():
return failed(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( TabReady value)?  ready,TResult? Function( TabConnecting value)?  connecting,TResult? Function( TabAskHostKey value)?  askHostKey,TResult? Function( TabHostKeyChanged value)?  hostKeyChanged,TResult? Function( TabAskPassword value)?  askPassword,TResult? Function( TabAskPassphrase value)?  askPassphrase,TResult? Function( TabConnected value)?  connected,TResult? Function( TabReconnecting value)?  reconnecting,TResult? Function( TabClosed value)?  closed,TResult? Function( TabFailed value)?  failed,}){
final _that = this;
switch (_that) {
case TabReady() when ready != null:
return ready(_that);case TabConnecting() when connecting != null:
return connecting(_that);case TabAskHostKey() when askHostKey != null:
return askHostKey(_that);case TabHostKeyChanged() when hostKeyChanged != null:
return hostKeyChanged(_that);case TabAskPassword() when askPassword != null:
return askPassword(_that);case TabAskPassphrase() when askPassphrase != null:
return askPassphrase(_that);case TabConnected() when connected != null:
return connected(_that);case TabReconnecting() when reconnecting != null:
return reconnecting(_that);case TabClosed() when closed != null:
return closed(_that);case TabFailed() when failed != null:
return failed(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  ready,TResult Function()?  connecting,TResult Function( HostKey key)?  askHostKey,TResult Function( HostKey key)?  hostKeyChanged,TResult Function( Server server,  bool retry)?  askPassword,TResult Function( Server server,  String keyName,  bool retry)?  askPassphrase,TResult Function()?  connected,TResult Function()?  reconnecting,TResult Function()?  closed,TResult Function( SshFailure failure,  Server server,  String detail)?  failed,required TResult orElse(),}) {final _that = this;
switch (_that) {
case TabReady() when ready != null:
return ready();case TabConnecting() when connecting != null:
return connecting();case TabAskHostKey() when askHostKey != null:
return askHostKey(_that.key);case TabHostKeyChanged() when hostKeyChanged != null:
return hostKeyChanged(_that.key);case TabAskPassword() when askPassword != null:
return askPassword(_that.server,_that.retry);case TabAskPassphrase() when askPassphrase != null:
return askPassphrase(_that.server,_that.keyName,_that.retry);case TabConnected() when connected != null:
return connected();case TabReconnecting() when reconnecting != null:
return reconnecting();case TabClosed() when closed != null:
return closed();case TabFailed() when failed != null:
return failed(_that.failure,_that.server,_that.detail);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  ready,required TResult Function()  connecting,required TResult Function( HostKey key)  askHostKey,required TResult Function( HostKey key)  hostKeyChanged,required TResult Function( Server server,  bool retry)  askPassword,required TResult Function( Server server,  String keyName,  bool retry)  askPassphrase,required TResult Function()  connected,required TResult Function()  reconnecting,required TResult Function()  closed,required TResult Function( SshFailure failure,  Server server,  String detail)  failed,}) {final _that = this;
switch (_that) {
case TabReady():
return ready();case TabConnecting():
return connecting();case TabAskHostKey():
return askHostKey(_that.key);case TabHostKeyChanged():
return hostKeyChanged(_that.key);case TabAskPassword():
return askPassword(_that.server,_that.retry);case TabAskPassphrase():
return askPassphrase(_that.server,_that.keyName,_that.retry);case TabConnected():
return connected();case TabReconnecting():
return reconnecting();case TabClosed():
return closed();case TabFailed():
return failed(_that.failure,_that.server,_that.detail);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  ready,TResult? Function()?  connecting,TResult? Function( HostKey key)?  askHostKey,TResult? Function( HostKey key)?  hostKeyChanged,TResult? Function( Server server,  bool retry)?  askPassword,TResult? Function( Server server,  String keyName,  bool retry)?  askPassphrase,TResult? Function()?  connected,TResult? Function()?  reconnecting,TResult? Function()?  closed,TResult? Function( SshFailure failure,  Server server,  String detail)?  failed,}) {final _that = this;
switch (_that) {
case TabReady() when ready != null:
return ready();case TabConnecting() when connecting != null:
return connecting();case TabAskHostKey() when askHostKey != null:
return askHostKey(_that.key);case TabHostKeyChanged() when hostKeyChanged != null:
return hostKeyChanged(_that.key);case TabAskPassword() when askPassword != null:
return askPassword(_that.server,_that.retry);case TabAskPassphrase() when askPassphrase != null:
return askPassphrase(_that.server,_that.keyName,_that.retry);case TabConnected() when connected != null:
return connected();case TabReconnecting() when reconnecting != null:
return reconnecting();case TabClosed() when closed != null:
return closed();case TabFailed() when failed != null:
return failed(_that.failure,_that.server,_that.detail);case _:
  return null;

}
}

}

/// @nodoc


class TabReady implements TabStatus {
  const TabReady();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is TabReady);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'TabStatus.ready()';
}


}




/// @nodoc


class TabConnecting implements TabStatus {
  const TabConnecting();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is TabConnecting);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'TabStatus.connecting()';
}


}




/// @nodoc


class TabAskHostKey implements TabStatus {
  const TabAskHostKey(this.key);
  

 final  HostKey key;

/// Create a copy of TabStatus
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TabAskHostKeyCopyWith<TabAskHostKey> get copyWith => _$TabAskHostKeyCopyWithImpl<TabAskHostKey>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is TabAskHostKey&&(identical(other.key, key) || other.key == key));
}


@override
int get hashCode {
    return Object.hash(runtimeType,key);
}

@override
String toString() {
    return 'TabStatus.askHostKey(key: $key)';
}


}

/// @nodoc
abstract mixin class $TabAskHostKeyCopyWith<$Res> implements $TabStatusCopyWith<$Res> {
  factory $TabAskHostKeyCopyWith(TabAskHostKey value, $Res Function(TabAskHostKey) _then) = _$TabAskHostKeyCopyWithImpl;
@useResult
$Res call({
 HostKey key
});


$HostKeyCopyWith<$Res> get key;

}
/// @nodoc
class _$TabAskHostKeyCopyWithImpl<$Res>
    implements $TabAskHostKeyCopyWith<$Res> {
  _$TabAskHostKeyCopyWithImpl(this._self, this._then);

  final TabAskHostKey _self;
  final $Res Function(TabAskHostKey) _then;

/// Create a copy of TabStatus
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? key = null,}) {
  return _then(TabAskHostKey(
null == key ? _self.key : key // ignore: cast_nullable_to_non_nullable
as HostKey,
  ));
}

/// Create a copy of TabStatus
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$HostKeyCopyWith<$Res> get key {
  
  return $HostKeyCopyWith<$Res>(_self.key, (value) {
    return _then(_self.copyWith(key: value));
  });
}
}

/// @nodoc


class TabHostKeyChanged implements TabStatus {
  const TabHostKeyChanged(this.key);
  

 final  HostKey key;

/// Create a copy of TabStatus
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TabHostKeyChangedCopyWith<TabHostKeyChanged> get copyWith => _$TabHostKeyChangedCopyWithImpl<TabHostKeyChanged>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is TabHostKeyChanged&&(identical(other.key, key) || other.key == key));
}


@override
int get hashCode {
    return Object.hash(runtimeType,key);
}

@override
String toString() {
    return 'TabStatus.hostKeyChanged(key: $key)';
}


}

/// @nodoc
abstract mixin class $TabHostKeyChangedCopyWith<$Res> implements $TabStatusCopyWith<$Res> {
  factory $TabHostKeyChangedCopyWith(TabHostKeyChanged value, $Res Function(TabHostKeyChanged) _then) = _$TabHostKeyChangedCopyWithImpl;
@useResult
$Res call({
 HostKey key
});


$HostKeyCopyWith<$Res> get key;

}
/// @nodoc
class _$TabHostKeyChangedCopyWithImpl<$Res>
    implements $TabHostKeyChangedCopyWith<$Res> {
  _$TabHostKeyChangedCopyWithImpl(this._self, this._then);

  final TabHostKeyChanged _self;
  final $Res Function(TabHostKeyChanged) _then;

/// Create a copy of TabStatus
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? key = null,}) {
  return _then(TabHostKeyChanged(
null == key ? _self.key : key // ignore: cast_nullable_to_non_nullable
as HostKey,
  ));
}

/// Create a copy of TabStatus
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$HostKeyCopyWith<$Res> get key {
  
  return $HostKeyCopyWith<$Res>(_self.key, (value) {
    return _then(_self.copyWith(key: value));
  });
}
}

/// @nodoc


class TabAskPassword implements TabStatus {
  const TabAskPassword({required this.server, required this.retry});
  

 final  Server server;
 final  bool retry;

/// Create a copy of TabStatus
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TabAskPasswordCopyWith<TabAskPassword> get copyWith => _$TabAskPasswordCopyWithImpl<TabAskPassword>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is TabAskPassword&&(identical(other.server, server) || other.server == server)&&(identical(other.retry, retry) || other.retry == retry));
}


@override
int get hashCode {
    return Object.hash(runtimeType,server,retry);
}

@override
String toString() {
    return 'TabStatus.askPassword(server: $server, retry: $retry)';
}


}

/// @nodoc
abstract mixin class $TabAskPasswordCopyWith<$Res> implements $TabStatusCopyWith<$Res> {
  factory $TabAskPasswordCopyWith(TabAskPassword value, $Res Function(TabAskPassword) _then) = _$TabAskPasswordCopyWithImpl;
@useResult
$Res call({
 Server server, bool retry
});


$ServerCopyWith<$Res> get server;

}
/// @nodoc
class _$TabAskPasswordCopyWithImpl<$Res>
    implements $TabAskPasswordCopyWith<$Res> {
  _$TabAskPasswordCopyWithImpl(this._self, this._then);

  final TabAskPassword _self;
  final $Res Function(TabAskPassword) _then;

/// Create a copy of TabStatus
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? server = null,Object? retry = null,}) {
  return _then(TabAskPassword(
server: null == server ? _self.server : server // ignore: cast_nullable_to_non_nullable
as Server,retry: null == retry ? _self.retry : retry // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

/// Create a copy of TabStatus
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ServerCopyWith<$Res> get server {
  
  return $ServerCopyWith<$Res>(_self.server, (value) {
    return _then(_self.copyWith(server: value));
  });
}
}

/// @nodoc


class TabAskPassphrase implements TabStatus {
  const TabAskPassphrase({required this.server, required this.keyName, required this.retry});
  

 final  Server server;
 final  String keyName;
 final  bool retry;

/// Create a copy of TabStatus
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TabAskPassphraseCopyWith<TabAskPassphrase> get copyWith => _$TabAskPassphraseCopyWithImpl<TabAskPassphrase>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is TabAskPassphrase&&(identical(other.server, server) || other.server == server)&&(identical(other.keyName, keyName) || other.keyName == keyName)&&(identical(other.retry, retry) || other.retry == retry));
}


@override
int get hashCode {
    return Object.hash(runtimeType,server,keyName,retry);
}

@override
String toString() {
    return 'TabStatus.askPassphrase(server: $server, keyName: $keyName, retry: $retry)';
}


}

/// @nodoc
abstract mixin class $TabAskPassphraseCopyWith<$Res> implements $TabStatusCopyWith<$Res> {
  factory $TabAskPassphraseCopyWith(TabAskPassphrase value, $Res Function(TabAskPassphrase) _then) = _$TabAskPassphraseCopyWithImpl;
@useResult
$Res call({
 Server server, String keyName, bool retry
});


$ServerCopyWith<$Res> get server;

}
/// @nodoc
class _$TabAskPassphraseCopyWithImpl<$Res>
    implements $TabAskPassphraseCopyWith<$Res> {
  _$TabAskPassphraseCopyWithImpl(this._self, this._then);

  final TabAskPassphrase _self;
  final $Res Function(TabAskPassphrase) _then;

/// Create a copy of TabStatus
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? server = null,Object? keyName = null,Object? retry = null,}) {
  return _then(TabAskPassphrase(
server: null == server ? _self.server : server // ignore: cast_nullable_to_non_nullable
as Server,keyName: null == keyName ? _self.keyName : keyName // ignore: cast_nullable_to_non_nullable
as String,retry: null == retry ? _self.retry : retry // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

/// Create a copy of TabStatus
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ServerCopyWith<$Res> get server {
  
  return $ServerCopyWith<$Res>(_self.server, (value) {
    return _then(_self.copyWith(server: value));
  });
}
}

/// @nodoc


class TabConnected implements TabStatus {
  const TabConnected();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is TabConnected);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'TabStatus.connected()';
}


}




/// @nodoc


class TabReconnecting implements TabStatus {
  const TabReconnecting();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is TabReconnecting);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'TabStatus.reconnecting()';
}


}




/// @nodoc


class TabClosed implements TabStatus {
  const TabClosed();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is TabClosed);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'TabStatus.closed()';
}


}




/// @nodoc


class TabFailed implements TabStatus {
  const TabFailed(this.failure, {required this.server, this.detail = ''});
  

 final  SshFailure failure;
 final  Server server;
@JsonKey() final  String detail;

/// Create a copy of TabStatus
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TabFailedCopyWith<TabFailed> get copyWith => _$TabFailedCopyWithImpl<TabFailed>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is TabFailed&&(identical(other.failure, failure) || other.failure == failure)&&(identical(other.server, server) || other.server == server)&&(identical(other.detail, detail) || other.detail == detail));
}


@override
int get hashCode {
    return Object.hash(runtimeType,failure,server,detail);
}

@override
String toString() {
    return 'TabStatus.failed(failure: $failure, server: $server, detail: $detail)';
}


}

/// @nodoc
abstract mixin class $TabFailedCopyWith<$Res> implements $TabStatusCopyWith<$Res> {
  factory $TabFailedCopyWith(TabFailed value, $Res Function(TabFailed) _then) = _$TabFailedCopyWithImpl;
@useResult
$Res call({
 SshFailure failure, Server server, String detail
});


$ServerCopyWith<$Res> get server;

}
/// @nodoc
class _$TabFailedCopyWithImpl<$Res>
    implements $TabFailedCopyWith<$Res> {
  _$TabFailedCopyWithImpl(this._self, this._then);

  final TabFailed _self;
  final $Res Function(TabFailed) _then;

/// Create a copy of TabStatus
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? failure = null,Object? server = null,Object? detail = null,}) {
  return _then(TabFailed(
null == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as SshFailure,server: null == server ? _self.server : server // ignore: cast_nullable_to_non_nullable
as Server,detail: null == detail ? _self.detail : detail // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

/// Create a copy of TabStatus
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ServerCopyWith<$Res> get server {
  
  return $ServerCopyWith<$Res>(_self.server, (value) {
    return _then(_self.copyWith(server: value));
  });
}
}

/// @nodoc
mixin _$SessionTab {

 int get id; Server get server; TabStatus get status; SessionPane get pane;/// Seit wann [status] gilt.
 DateTime? get since;
/// Create a copy of SessionTab
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SessionTabCopyWith<SessionTab> get copyWith => _$SessionTabCopyWithImpl<SessionTab>(this as SessionTab, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as SessionTab;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SessionTab&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.server, _this.server) || other.server == _this.server)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.pane, _this.pane) || other.pane == _this.pane)&&(identical(other.since, _this.since) || other.since == _this.since));
}


@override
int get hashCode {
  final _this = this as SessionTab;
  return Object.hash(runtimeType,_this.id,_this.server,_this.status,_this.pane,_this.since);
}

@override
String toString() {
  final _this = this as SessionTab;
  return 'SessionTab(id: ${_this.id}, server: ${_this.server}, status: ${_this.status}, pane: ${_this.pane}, since: ${_this.since})';
}


}

/// @nodoc
abstract mixin class $SessionTabCopyWith<$Res>  {
  factory $SessionTabCopyWith(SessionTab value, $Res Function(SessionTab) _then) = _$SessionTabCopyWithImpl;
@useResult
$Res call({
 int id, Server server, TabStatus status, SessionPane pane, DateTime? since
});


$ServerCopyWith<$Res> get server;$TabStatusCopyWith<$Res> get status;

}
/// @nodoc
class _$SessionTabCopyWithImpl<$Res>
    implements $SessionTabCopyWith<$Res> {
  _$SessionTabCopyWithImpl(this._self, this._then);

  final SessionTab _self;
  final $Res Function(SessionTab) _then;

/// Create a copy of SessionTab
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? server = null,Object? status = null,Object? pane = null,Object? since = freezed,}) {
  return _then(SessionTab(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,server: null == server ? _self.server : server // ignore: cast_nullable_to_non_nullable
as Server,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as TabStatus,pane: null == pane ? _self.pane : pane // ignore: cast_nullable_to_non_nullable
as SessionPane,since: freezed == since ? _self.since : since // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}
/// Create a copy of SessionTab
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ServerCopyWith<$Res> get server {
  
  return $ServerCopyWith<$Res>(_self.server, (value) {
    return _then(_self.copyWith(server: value));
  });
}/// Create a copy of SessionTab
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TabStatusCopyWith<$Res> get status {
  
  return $TabStatusCopyWith<$Res>(_self.status, (value) {
    return _then(_self.copyWith(status: value));
  });
}
}


/// Adds pattern-matching-related methods to [SessionTab].
extension SessionTabPatterns on SessionTab {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SessionTab value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SessionTab() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SessionTab value)  $default,){
final _that = this;
switch (_that) {
case _SessionTab():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SessionTab value)?  $default,){
final _that = this;
switch (_that) {
case _SessionTab() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  Server server,  TabStatus status,  SessionPane pane,  DateTime? since)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SessionTab() when $default != null:
return $default(_that.id,_that.server,_that.status,_that.pane,_that.since);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  Server server,  TabStatus status,  SessionPane pane,  DateTime? since)  $default,) {final _that = this;
switch (_that) {
case _SessionTab():
return $default(_that.id,_that.server,_that.status,_that.pane,_that.since);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  Server server,  TabStatus status,  SessionPane pane,  DateTime? since)?  $default,) {final _that = this;
switch (_that) {
case _SessionTab() when $default != null:
return $default(_that.id,_that.server,_that.status,_that.pane,_that.since);case _:
  return null;

}
}

}

/// @nodoc


class _SessionTab extends SessionTab {
  const _SessionTab({required this.id, required this.server, this.status = const TabStatus.connecting(), this.pane = SessionPane.terminal, this.since}): super._();
  

@override final  int id;
@override final  Server server;
@override@JsonKey() final  TabStatus status;
@override@JsonKey() final  SessionPane pane;
/// Seit wann [status] gilt.
@override final  DateTime? since;

/// Create a copy of SessionTab
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SessionTabCopyWith<_SessionTab> get copyWith => __$SessionTabCopyWithImpl<_SessionTab>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SessionTab&&(identical(other.id, id) || other.id == id)&&(identical(other.server, server) || other.server == server)&&(identical(other.status, status) || other.status == status)&&(identical(other.pane, pane) || other.pane == pane)&&(identical(other.since, since) || other.since == since));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,server,status,pane,since);
}

@override
String toString() {
    return 'SessionTab(id: $id, server: $server, status: $status, pane: $pane, since: $since)';
}


}

/// @nodoc
abstract mixin class _$SessionTabCopyWith<$Res> implements $SessionTabCopyWith<$Res> {
  factory _$SessionTabCopyWith(_SessionTab value, $Res Function(_SessionTab) _then) = __$SessionTabCopyWithImpl;
@override @useResult
$Res call({
 int id, Server server, TabStatus status, SessionPane pane, DateTime? since
});


@override $ServerCopyWith<$Res> get server;@override $TabStatusCopyWith<$Res> get status;

}
/// @nodoc
class __$SessionTabCopyWithImpl<$Res>
    implements _$SessionTabCopyWith<$Res> {
  __$SessionTabCopyWithImpl(this._self, this._then);

  final _SessionTab _self;
  final $Res Function(_SessionTab) _then;

/// Create a copy of SessionTab
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? server = null,Object? status = null,Object? pane = null,Object? since = freezed,}) {
  return _then(_SessionTab(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,server: null == server ? _self.server : server // ignore: cast_nullable_to_non_nullable
as Server,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as TabStatus,pane: null == pane ? _self.pane : pane // ignore: cast_nullable_to_non_nullable
as SessionPane,since: freezed == since ? _self.since : since // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

/// Create a copy of SessionTab
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ServerCopyWith<$Res> get server {
  
  return $ServerCopyWith<$Res>(_self.server, (value) {
    return _then(_self.copyWith(server: value));
  });
}/// Create a copy of SessionTab
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TabStatusCopyWith<$Res> get status {
  
  return $TabStatusCopyWith<$Res>(_self.status, (value) {
    return _then(_self.copyWith(status: value));
  });
}
}

/// @nodoc
mixin _$SessionsState {

 List<SessionTab> get tabs; int? get activeId;
/// Create a copy of SessionsState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SessionsStateCopyWith<SessionsState> get copyWith => _$SessionsStateCopyWithImpl<SessionsState>(this as SessionsState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as SessionsState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SessionsState&&const DeepCollectionEquality().equals(other.tabs, _this.tabs)&&(identical(other.activeId, _this.activeId) || other.activeId == _this.activeId));
}


@override
int get hashCode {
  final _this = this as SessionsState;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.tabs),_this.activeId);
}

@override
String toString() {
  final _this = this as SessionsState;
  return 'SessionsState(tabs: ${_this.tabs}, activeId: ${_this.activeId})';
}


}

/// @nodoc
abstract mixin class $SessionsStateCopyWith<$Res>  {
  factory $SessionsStateCopyWith(SessionsState value, $Res Function(SessionsState) _then) = _$SessionsStateCopyWithImpl;
@useResult
$Res call({
 List<SessionTab> tabs, int? activeId
});




}
/// @nodoc
class _$SessionsStateCopyWithImpl<$Res>
    implements $SessionsStateCopyWith<$Res> {
  _$SessionsStateCopyWithImpl(this._self, this._then);

  final SessionsState _self;
  final $Res Function(SessionsState) _then;

/// Create a copy of SessionsState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? tabs = null,Object? activeId = freezed,}) {
  return _then(SessionsState(
tabs: null == tabs ? _self.tabs : tabs // ignore: cast_nullable_to_non_nullable
as List<SessionTab>,activeId: freezed == activeId ? _self.activeId : activeId // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [SessionsState].
extension SessionsStatePatterns on SessionsState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SessionsState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SessionsState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SessionsState value)  $default,){
final _that = this;
switch (_that) {
case _SessionsState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SessionsState value)?  $default,){
final _that = this;
switch (_that) {
case _SessionsState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<SessionTab> tabs,  int? activeId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SessionsState() when $default != null:
return $default(_that.tabs,_that.activeId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<SessionTab> tabs,  int? activeId)  $default,) {final _that = this;
switch (_that) {
case _SessionsState():
return $default(_that.tabs,_that.activeId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<SessionTab> tabs,  int? activeId)?  $default,) {final _that = this;
switch (_that) {
case _SessionsState() when $default != null:
return $default(_that.tabs,_that.activeId);case _:
  return null;

}
}

}

/// @nodoc


class _SessionsState extends SessionsState {
  const _SessionsState({ List<SessionTab> tabs = const [], this.activeId}): _tabs = tabs,super._();
  

 final  List<SessionTab> _tabs;
@override@JsonKey() List<SessionTab> get tabs {
  if (_tabs is EqualUnmodifiableListView) return _tabs;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_tabs);
}

@override final  int? activeId;

/// Create a copy of SessionsState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SessionsStateCopyWith<_SessionsState> get copyWith => __$SessionsStateCopyWithImpl<_SessionsState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SessionsState&&const DeepCollectionEquality().equals(other.tabs, _tabs)&&(identical(other.activeId, activeId) || other.activeId == activeId));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_tabs),activeId);
}

@override
String toString() {
    return 'SessionsState(tabs: $tabs, activeId: $activeId)';
}


}

/// @nodoc
abstract mixin class _$SessionsStateCopyWith<$Res> implements $SessionsStateCopyWith<$Res> {
  factory _$SessionsStateCopyWith(_SessionsState value, $Res Function(_SessionsState) _then) = __$SessionsStateCopyWithImpl;
@override @useResult
$Res call({
 List<SessionTab> tabs, int? activeId
});




}
/// @nodoc
class __$SessionsStateCopyWithImpl<$Res>
    implements _$SessionsStateCopyWith<$Res> {
  __$SessionsStateCopyWithImpl(this._self, this._then);

  final _SessionsState _self;
  final $Res Function(_SessionsState) _then;

/// Create a copy of SessionsState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? tabs = null,Object? activeId = freezed,}) {
  return _then(_SessionsState(
tabs: null == tabs ? _self._tabs : tabs // ignore: cast_nullable_to_non_nullable
as List<SessionTab>,activeId: freezed == activeId ? _self.activeId : activeId // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}

// dart format on
