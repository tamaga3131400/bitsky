// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'server.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Server {

 String get id; String get name; String get host; String get user; int get port; String get group; ServerIcon get icon;/// Die Sitzung läuft auf dem Server in `tmux` weiter, wenn die Verbindung
/// abreißt.
 bool get tmux;/// Server, über den dieser erreicht wird, wie `ssh -J`.
 String? get jumpId; List<PortRule> get ports;
/// Create a copy of Server
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ServerCopyWith<Server> get copyWith => _$ServerCopyWithImpl<Server>(this as Server, _$identity);

  /// Serializes this Server to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as Server;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Server&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.host, _this.host) || other.host == _this.host)&&(identical(other.user, _this.user) || other.user == _this.user)&&(identical(other.port, _this.port) || other.port == _this.port)&&(identical(other.group, _this.group) || other.group == _this.group)&&(identical(other.icon, _this.icon) || other.icon == _this.icon)&&(identical(other.tmux, _this.tmux) || other.tmux == _this.tmux)&&(identical(other.jumpId, _this.jumpId) || other.jumpId == _this.jumpId)&&const DeepCollectionEquality().equals(other.ports, _this.ports));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as Server;
  return Object.hash(runtimeType,_this.id,_this.name,_this.host,_this.user,_this.port,_this.group,_this.icon,_this.tmux,_this.jumpId,const DeepCollectionEquality().hash(_this.ports));
}

@override
String toString() {
  final _this = this as Server;
  return 'Server(id: ${_this.id}, name: ${_this.name}, host: ${_this.host}, user: ${_this.user}, port: ${_this.port}, group: ${_this.group}, icon: ${_this.icon}, tmux: ${_this.tmux}, jumpId: ${_this.jumpId}, ports: ${_this.ports})';
}


}

/// @nodoc
abstract mixin class $ServerCopyWith<$Res>  {
  factory $ServerCopyWith(Server value, $Res Function(Server) _then) = _$ServerCopyWithImpl;
@useResult
$Res call({
 String id, String name, String host, String user, int port, String group, ServerIcon icon, bool tmux, String? jumpId, List<PortRule> ports
});




}
/// @nodoc
class _$ServerCopyWithImpl<$Res>
    implements $ServerCopyWith<$Res> {
  _$ServerCopyWithImpl(this._self, this._then);

  final Server _self;
  final $Res Function(Server) _then;

/// Create a copy of Server
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? host = null,Object? user = null,Object? port = null,Object? group = null,Object? icon = null,Object? tmux = null,Object? jumpId = freezed,Object? ports = null,}) {
  return _then(Server(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,host: null == host ? _self.host : host // ignore: cast_nullable_to_non_nullable
as String,user: null == user ? _self.user : user // ignore: cast_nullable_to_non_nullable
as String,port: null == port ? _self.port : port // ignore: cast_nullable_to_non_nullable
as int,group: null == group ? _self.group : group // ignore: cast_nullable_to_non_nullable
as String,icon: null == icon ? _self.icon : icon // ignore: cast_nullable_to_non_nullable
as ServerIcon,tmux: null == tmux ? _self.tmux : tmux // ignore: cast_nullable_to_non_nullable
as bool,jumpId: freezed == jumpId ? _self.jumpId : jumpId // ignore: cast_nullable_to_non_nullable
as String?,ports: null == ports ? _self.ports : ports // ignore: cast_nullable_to_non_nullable
as List<PortRule>,
  ));
}

}


/// Adds pattern-matching-related methods to [Server].
extension ServerPatterns on Server {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Server value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Server() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Server value)  $default,){
final _that = this;
switch (_that) {
case _Server():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Server value)?  $default,){
final _that = this;
switch (_that) {
case _Server() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  String host,  String user,  int port,  String group,  ServerIcon icon,  bool tmux,  String? jumpId,  List<PortRule> ports)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Server() when $default != null:
return $default(_that.id,_that.name,_that.host,_that.user,_that.port,_that.group,_that.icon,_that.tmux,_that.jumpId,_that.ports);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  String host,  String user,  int port,  String group,  ServerIcon icon,  bool tmux,  String? jumpId,  List<PortRule> ports)  $default,) {final _that = this;
switch (_that) {
case _Server():
return $default(_that.id,_that.name,_that.host,_that.user,_that.port,_that.group,_that.icon,_that.tmux,_that.jumpId,_that.ports);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  String host,  String user,  int port,  String group,  ServerIcon icon,  bool tmux,  String? jumpId,  List<PortRule> ports)?  $default,) {final _that = this;
switch (_that) {
case _Server() when $default != null:
return $default(_that.id,_that.name,_that.host,_that.user,_that.port,_that.group,_that.icon,_that.tmux,_that.jumpId,_that.ports);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Server extends Server {
  const _Server({required this.id, required this.name, required this.host, required this.user, this.port = 22, this.group = '', this.icon = ServerIcon.server, this.tmux = false, this.jumpId,  List<PortRule> ports = const []}): _ports = ports,super._();
  factory _Server.fromJson(Map<String, dynamic> json) => _$ServerFromJson(json);

@override final  String id;
@override final  String name;
@override final  String host;
@override final  String user;
@override@JsonKey() final  int port;
@override@JsonKey() final  String group;
@override@JsonKey() final  ServerIcon icon;
/// Die Sitzung läuft auf dem Server in `tmux` weiter, wenn die Verbindung
/// abreißt.
@override@JsonKey() final  bool tmux;
/// Server, über den dieser erreicht wird, wie `ssh -J`.
@override final  String? jumpId;
 final  List<PortRule> _ports;
@override@JsonKey() List<PortRule> get ports {
  if (_ports is EqualUnmodifiableListView) return _ports;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_ports);
}


/// Create a copy of Server
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ServerCopyWith<_Server> get copyWith => __$ServerCopyWithImpl<_Server>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ServerToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Server&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.host, host) || other.host == host)&&(identical(other.user, user) || other.user == user)&&(identical(other.port, port) || other.port == port)&&(identical(other.group, group) || other.group == group)&&(identical(other.icon, icon) || other.icon == icon)&&(identical(other.tmux, tmux) || other.tmux == tmux)&&(identical(other.jumpId, jumpId) || other.jumpId == jumpId)&&const DeepCollectionEquality().equals(other.ports, _ports));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name,host,user,port,group,icon,tmux,jumpId,const DeepCollectionEquality().hash(_ports));
}

@override
String toString() {
    return 'Server(id: $id, name: $name, host: $host, user: $user, port: $port, group: $group, icon: $icon, tmux: $tmux, jumpId: $jumpId, ports: $ports)';
}


}

/// @nodoc
abstract mixin class _$ServerCopyWith<$Res> implements $ServerCopyWith<$Res> {
  factory _$ServerCopyWith(_Server value, $Res Function(_Server) _then) = __$ServerCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, String host, String user, int port, String group, ServerIcon icon, bool tmux, String? jumpId, List<PortRule> ports
});




}
/// @nodoc
class __$ServerCopyWithImpl<$Res>
    implements _$ServerCopyWith<$Res> {
  __$ServerCopyWithImpl(this._self, this._then);

  final _Server _self;
  final $Res Function(_Server) _then;

/// Create a copy of Server
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? host = null,Object? user = null,Object? port = null,Object? group = null,Object? icon = null,Object? tmux = null,Object? jumpId = freezed,Object? ports = null,}) {
  return _then(_Server(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,host: null == host ? _self.host : host // ignore: cast_nullable_to_non_nullable
as String,user: null == user ? _self.user : user // ignore: cast_nullable_to_non_nullable
as String,port: null == port ? _self.port : port // ignore: cast_nullable_to_non_nullable
as int,group: null == group ? _self.group : group // ignore: cast_nullable_to_non_nullable
as String,icon: null == icon ? _self.icon : icon // ignore: cast_nullable_to_non_nullable
as ServerIcon,tmux: null == tmux ? _self.tmux : tmux // ignore: cast_nullable_to_non_nullable
as bool,jumpId: freezed == jumpId ? _self.jumpId : jumpId // ignore: cast_nullable_to_non_nullable
as String?,ports: null == ports ? _self._ports : ports // ignore: cast_nullable_to_non_nullable
as List<PortRule>,
  ));
}


}

// dart format on
