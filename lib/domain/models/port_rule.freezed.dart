// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'port_rule.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PortRule {

 String get id;/// Port auf diesem Gerät.
 int get localPort;/// Port des Dienstes.
 int get port;/// Adresse des Dienstes, vom Server aus gesehen.
 String get host; String get name;/// Startet, sobald der Server verbunden ist.
 bool get enabled;
/// Create a copy of PortRule
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PortRuleCopyWith<PortRule> get copyWith => _$PortRuleCopyWithImpl<PortRule>(this as PortRule, _$identity);

  /// Serializes this PortRule to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as PortRule;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PortRule&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.localPort, _this.localPort) || other.localPort == _this.localPort)&&(identical(other.port, _this.port) || other.port == _this.port)&&(identical(other.host, _this.host) || other.host == _this.host)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.enabled, _this.enabled) || other.enabled == _this.enabled));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as PortRule;
  return Object.hash(runtimeType,_this.id,_this.localPort,_this.port,_this.host,_this.name,_this.enabled);
}

@override
String toString() {
  final _this = this as PortRule;
  return 'PortRule(id: ${_this.id}, localPort: ${_this.localPort}, port: ${_this.port}, host: ${_this.host}, name: ${_this.name}, enabled: ${_this.enabled})';
}


}

/// @nodoc
abstract mixin class $PortRuleCopyWith<$Res>  {
  factory $PortRuleCopyWith(PortRule value, $Res Function(PortRule) _then) = _$PortRuleCopyWithImpl;
@useResult
$Res call({
 String id, int localPort, int port, String host, String name, bool enabled
});




}
/// @nodoc
class _$PortRuleCopyWithImpl<$Res>
    implements $PortRuleCopyWith<$Res> {
  _$PortRuleCopyWithImpl(this._self, this._then);

  final PortRule _self;
  final $Res Function(PortRule) _then;

/// Create a copy of PortRule
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? localPort = null,Object? port = null,Object? host = null,Object? name = null,Object? enabled = null,}) {
  return _then(PortRule(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,localPort: null == localPort ? _self.localPort : localPort // ignore: cast_nullable_to_non_nullable
as int,port: null == port ? _self.port : port // ignore: cast_nullable_to_non_nullable
as int,host: null == host ? _self.host : host // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,enabled: null == enabled ? _self.enabled : enabled // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [PortRule].
extension PortRulePatterns on PortRule {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PortRule value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PortRule() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PortRule value)  $default,){
final _that = this;
switch (_that) {
case _PortRule():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PortRule value)?  $default,){
final _that = this;
switch (_that) {
case _PortRule() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  int localPort,  int port,  String host,  String name,  bool enabled)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PortRule() when $default != null:
return $default(_that.id,_that.localPort,_that.port,_that.host,_that.name,_that.enabled);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  int localPort,  int port,  String host,  String name,  bool enabled)  $default,) {final _that = this;
switch (_that) {
case _PortRule():
return $default(_that.id,_that.localPort,_that.port,_that.host,_that.name,_that.enabled);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  int localPort,  int port,  String host,  String name,  bool enabled)?  $default,) {final _that = this;
switch (_that) {
case _PortRule() when $default != null:
return $default(_that.id,_that.localPort,_that.port,_that.host,_that.name,_that.enabled);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PortRule extends PortRule {
  const _PortRule({required this.id, required this.localPort, required this.port, this.host = 'localhost', this.name = '', this.enabled = true}): super._();
  factory _PortRule.fromJson(Map<String, dynamic> json) => _$PortRuleFromJson(json);

@override final  String id;
/// Port auf diesem Gerät.
@override final  int localPort;
/// Port des Dienstes.
@override final  int port;
/// Adresse des Dienstes, vom Server aus gesehen.
@override@JsonKey() final  String host;
@override@JsonKey() final  String name;
/// Startet, sobald der Server verbunden ist.
@override@JsonKey() final  bool enabled;

/// Create a copy of PortRule
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PortRuleCopyWith<_PortRule> get copyWith => __$PortRuleCopyWithImpl<_PortRule>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PortRuleToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PortRule&&(identical(other.id, id) || other.id == id)&&(identical(other.localPort, localPort) || other.localPort == localPort)&&(identical(other.port, port) || other.port == port)&&(identical(other.host, host) || other.host == host)&&(identical(other.name, name) || other.name == name)&&(identical(other.enabled, enabled) || other.enabled == enabled));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,localPort,port,host,name,enabled);
}

@override
String toString() {
    return 'PortRule(id: $id, localPort: $localPort, port: $port, host: $host, name: $name, enabled: $enabled)';
}


}

/// @nodoc
abstract mixin class _$PortRuleCopyWith<$Res> implements $PortRuleCopyWith<$Res> {
  factory _$PortRuleCopyWith(_PortRule value, $Res Function(_PortRule) _then) = __$PortRuleCopyWithImpl;
@override @useResult
$Res call({
 String id, int localPort, int port, String host, String name, bool enabled
});




}
/// @nodoc
class __$PortRuleCopyWithImpl<$Res>
    implements _$PortRuleCopyWith<$Res> {
  __$PortRuleCopyWithImpl(this._self, this._then);

  final _PortRule _self;
  final $Res Function(_PortRule) _then;

/// Create a copy of PortRule
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? localPort = null,Object? port = null,Object? host = null,Object? name = null,Object? enabled = null,}) {
  return _then(_PortRule(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,localPort: null == localPort ? _self.localPort : localPort // ignore: cast_nullable_to_non_nullable
as int,port: null == port ? _self.port : port // ignore: cast_nullable_to_non_nullable
as int,host: null == host ? _self.host : host // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,enabled: null == enabled ? _self.enabled : enabled // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
