// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'vault_data.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$VaultData {

 int get version; List<Server> get servers; List<SshKey> get keys;/// Anmeldung je Server-ID. Fehlt sie, fragt die App beim Verbinden.
 Map<String, ServerLogin> get logins; List<HostKey> get hostKeys; AppSettings get settings;/// Selbst angelegte Befehle.
 List<Command> get commands;/// IDs der Server, auf denen die Datei für den Abgleich liegt.
 List<String> get syncPlaces;/// Wann sich ein Eintrag zuletzt geändert hat. Steht hier etwas, das es
/// nicht mehr gibt, wurde es gelöscht.
 Map<String, int> get changes;/// Zuerst der gültige Schlüssel, dahinter die früheren. Ein Speicherort,
/// der beim Wechsel des Hauptpassworts aus war, braucht noch den alten.
 List<SyncKey> get syncKeys;/// Wann die letzte Sicherungsdatei entstanden ist, in Millisekunden.
 int? get lastBackup;
/// Create a copy of VaultData
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$VaultDataCopyWith<VaultData> get copyWith => _$VaultDataCopyWithImpl<VaultData>(this as VaultData, _$identity);

  /// Serializes this VaultData to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as VaultData;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is VaultData&&(identical(other.version, _this.version) || other.version == _this.version)&&const DeepCollectionEquality().equals(other.servers, _this.servers)&&const DeepCollectionEquality().equals(other.keys, _this.keys)&&const DeepCollectionEquality().equals(other.logins, _this.logins)&&const DeepCollectionEquality().equals(other.hostKeys, _this.hostKeys)&&(identical(other.settings, _this.settings) || other.settings == _this.settings)&&const DeepCollectionEquality().equals(other.commands, _this.commands)&&const DeepCollectionEquality().equals(other.syncPlaces, _this.syncPlaces)&&const DeepCollectionEquality().equals(other.changes, _this.changes)&&const DeepCollectionEquality().equals(other.syncKeys, _this.syncKeys)&&(identical(other.lastBackup, _this.lastBackup) || other.lastBackup == _this.lastBackup));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as VaultData;
  return Object.hash(runtimeType,_this.version,const DeepCollectionEquality().hash(_this.servers),const DeepCollectionEquality().hash(_this.keys),const DeepCollectionEquality().hash(_this.logins),const DeepCollectionEquality().hash(_this.hostKeys),_this.settings,const DeepCollectionEquality().hash(_this.commands),const DeepCollectionEquality().hash(_this.syncPlaces),const DeepCollectionEquality().hash(_this.changes),const DeepCollectionEquality().hash(_this.syncKeys),_this.lastBackup);
}



}

/// @nodoc
abstract mixin class $VaultDataCopyWith<$Res>  {
  factory $VaultDataCopyWith(VaultData value, $Res Function(VaultData) _then) = _$VaultDataCopyWithImpl;
@useResult
$Res call({
 int version, List<Server> servers, List<SshKey> keys, Map<String, ServerLogin> logins, List<HostKey> hostKeys, AppSettings settings, List<Command> commands, List<String> syncPlaces, Map<String, int> changes, List<SyncKey> syncKeys, int? lastBackup
});


$AppSettingsCopyWith<$Res> get settings;

}
/// @nodoc
class _$VaultDataCopyWithImpl<$Res>
    implements $VaultDataCopyWith<$Res> {
  _$VaultDataCopyWithImpl(this._self, this._then);

  final VaultData _self;
  final $Res Function(VaultData) _then;

/// Create a copy of VaultData
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? version = null,Object? servers = null,Object? keys = null,Object? logins = null,Object? hostKeys = null,Object? settings = null,Object? commands = null,Object? syncPlaces = null,Object? changes = null,Object? syncKeys = null,Object? lastBackup = freezed,}) {
  return _then(VaultData(
version: null == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as int,servers: null == servers ? _self.servers : servers // ignore: cast_nullable_to_non_nullable
as List<Server>,keys: null == keys ? _self.keys : keys // ignore: cast_nullable_to_non_nullable
as List<SshKey>,logins: null == logins ? _self.logins : logins // ignore: cast_nullable_to_non_nullable
as Map<String, ServerLogin>,hostKeys: null == hostKeys ? _self.hostKeys : hostKeys // ignore: cast_nullable_to_non_nullable
as List<HostKey>,settings: null == settings ? _self.settings : settings // ignore: cast_nullable_to_non_nullable
as AppSettings,commands: null == commands ? _self.commands : commands // ignore: cast_nullable_to_non_nullable
as List<Command>,syncPlaces: null == syncPlaces ? _self.syncPlaces : syncPlaces // ignore: cast_nullable_to_non_nullable
as List<String>,changes: null == changes ? _self.changes : changes // ignore: cast_nullable_to_non_nullable
as Map<String, int>,syncKeys: null == syncKeys ? _self.syncKeys : syncKeys // ignore: cast_nullable_to_non_nullable
as List<SyncKey>,lastBackup: freezed == lastBackup ? _self.lastBackup : lastBackup // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}
/// Create a copy of VaultData
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AppSettingsCopyWith<$Res> get settings {
  
  return $AppSettingsCopyWith<$Res>(_self.settings, (value) {
    return _then(_self.copyWith(settings: value));
  });
}
}


/// Adds pattern-matching-related methods to [VaultData].
extension VaultDataPatterns on VaultData {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _VaultData value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _VaultData() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _VaultData value)  $default,){
final _that = this;
switch (_that) {
case _VaultData():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _VaultData value)?  $default,){
final _that = this;
switch (_that) {
case _VaultData() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int version,  List<Server> servers,  List<SshKey> keys,  Map<String, ServerLogin> logins,  List<HostKey> hostKeys,  AppSettings settings,  List<Command> commands,  List<String> syncPlaces,  Map<String, int> changes,  List<SyncKey> syncKeys,  int? lastBackup)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _VaultData() when $default != null:
return $default(_that.version,_that.servers,_that.keys,_that.logins,_that.hostKeys,_that.settings,_that.commands,_that.syncPlaces,_that.changes,_that.syncKeys,_that.lastBackup);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int version,  List<Server> servers,  List<SshKey> keys,  Map<String, ServerLogin> logins,  List<HostKey> hostKeys,  AppSettings settings,  List<Command> commands,  List<String> syncPlaces,  Map<String, int> changes,  List<SyncKey> syncKeys,  int? lastBackup)  $default,) {final _that = this;
switch (_that) {
case _VaultData():
return $default(_that.version,_that.servers,_that.keys,_that.logins,_that.hostKeys,_that.settings,_that.commands,_that.syncPlaces,_that.changes,_that.syncKeys,_that.lastBackup);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int version,  List<Server> servers,  List<SshKey> keys,  Map<String, ServerLogin> logins,  List<HostKey> hostKeys,  AppSettings settings,  List<Command> commands,  List<String> syncPlaces,  Map<String, int> changes,  List<SyncKey> syncKeys,  int? lastBackup)?  $default,) {final _that = this;
switch (_that) {
case _VaultData() when $default != null:
return $default(_that.version,_that.servers,_that.keys,_that.logins,_that.hostKeys,_that.settings,_that.commands,_that.syncPlaces,_that.changes,_that.syncKeys,_that.lastBackup);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _VaultData extends VaultData {
  const _VaultData({this.version = VaultData.currentVersion,  List<Server> servers = const [],  List<SshKey> keys = const [],  Map<String, ServerLogin> logins = const {},  List<HostKey> hostKeys = const [], this.settings = const AppSettings(),  List<Command> commands = const [],  List<String> syncPlaces = const [],  Map<String, int> changes = const {},  List<SyncKey> syncKeys = const [], this.lastBackup}): _servers = servers,_keys = keys,_logins = logins,_hostKeys = hostKeys,_commands = commands,_syncPlaces = syncPlaces,_changes = changes,_syncKeys = syncKeys,super._();
  factory _VaultData.fromJson(Map<String, dynamic> json) => _$VaultDataFromJson(json);

@override@JsonKey() final  int version;
 final  List<Server> _servers;
@override@JsonKey() List<Server> get servers {
  if (_servers is EqualUnmodifiableListView) return _servers;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_servers);
}

 final  List<SshKey> _keys;
@override@JsonKey() List<SshKey> get keys {
  if (_keys is EqualUnmodifiableListView) return _keys;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_keys);
}

/// Anmeldung je Server-ID. Fehlt sie, fragt die App beim Verbinden.
 final  Map<String, ServerLogin> _logins;
/// Anmeldung je Server-ID. Fehlt sie, fragt die App beim Verbinden.
@override@JsonKey() Map<String, ServerLogin> get logins {
  if (_logins is EqualUnmodifiableMapView) return _logins;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_logins);
}

 final  List<HostKey> _hostKeys;
@override@JsonKey() List<HostKey> get hostKeys {
  if (_hostKeys is EqualUnmodifiableListView) return _hostKeys;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_hostKeys);
}

@override@JsonKey() final  AppSettings settings;
/// Selbst angelegte Befehle.
 final  List<Command> _commands;
/// Selbst angelegte Befehle.
@override@JsonKey() List<Command> get commands {
  if (_commands is EqualUnmodifiableListView) return _commands;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_commands);
}

/// IDs der Server, auf denen die Datei für den Abgleich liegt.
 final  List<String> _syncPlaces;
/// IDs der Server, auf denen die Datei für den Abgleich liegt.
@override@JsonKey() List<String> get syncPlaces {
  if (_syncPlaces is EqualUnmodifiableListView) return _syncPlaces;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_syncPlaces);
}

/// Wann sich ein Eintrag zuletzt geändert hat. Steht hier etwas, das es
/// nicht mehr gibt, wurde es gelöscht.
 final  Map<String, int> _changes;
/// Wann sich ein Eintrag zuletzt geändert hat. Steht hier etwas, das es
/// nicht mehr gibt, wurde es gelöscht.
@override@JsonKey() Map<String, int> get changes {
  if (_changes is EqualUnmodifiableMapView) return _changes;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_changes);
}

/// Zuerst der gültige Schlüssel, dahinter die früheren. Ein Speicherort,
/// der beim Wechsel des Hauptpassworts aus war, braucht noch den alten.
 final  List<SyncKey> _syncKeys;
/// Zuerst der gültige Schlüssel, dahinter die früheren. Ein Speicherort,
/// der beim Wechsel des Hauptpassworts aus war, braucht noch den alten.
@override@JsonKey() List<SyncKey> get syncKeys {
  if (_syncKeys is EqualUnmodifiableListView) return _syncKeys;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_syncKeys);
}

/// Wann die letzte Sicherungsdatei entstanden ist, in Millisekunden.
@override final  int? lastBackup;

/// Create a copy of VaultData
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$VaultDataCopyWith<_VaultData> get copyWith => __$VaultDataCopyWithImpl<_VaultData>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$VaultDataToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _VaultData&&(identical(other.version, version) || other.version == version)&&const DeepCollectionEquality().equals(other.servers, _servers)&&const DeepCollectionEquality().equals(other.keys, _keys)&&const DeepCollectionEquality().equals(other.logins, _logins)&&const DeepCollectionEquality().equals(other.hostKeys, _hostKeys)&&(identical(other.settings, settings) || other.settings == settings)&&const DeepCollectionEquality().equals(other.commands, _commands)&&const DeepCollectionEquality().equals(other.syncPlaces, _syncPlaces)&&const DeepCollectionEquality().equals(other.changes, _changes)&&const DeepCollectionEquality().equals(other.syncKeys, _syncKeys)&&(identical(other.lastBackup, lastBackup) || other.lastBackup == lastBackup));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,version,const DeepCollectionEquality().hash(_servers),const DeepCollectionEquality().hash(_keys),const DeepCollectionEquality().hash(_logins),const DeepCollectionEquality().hash(_hostKeys),settings,const DeepCollectionEquality().hash(_commands),const DeepCollectionEquality().hash(_syncPlaces),const DeepCollectionEquality().hash(_changes),const DeepCollectionEquality().hash(_syncKeys),lastBackup);
}



}

/// @nodoc
abstract mixin class _$VaultDataCopyWith<$Res> implements $VaultDataCopyWith<$Res> {
  factory _$VaultDataCopyWith(_VaultData value, $Res Function(_VaultData) _then) = __$VaultDataCopyWithImpl;
@override @useResult
$Res call({
 int version, List<Server> servers, List<SshKey> keys, Map<String, ServerLogin> logins, List<HostKey> hostKeys, AppSettings settings, List<Command> commands, List<String> syncPlaces, Map<String, int> changes, List<SyncKey> syncKeys, int? lastBackup
});


@override $AppSettingsCopyWith<$Res> get settings;

}
/// @nodoc
class __$VaultDataCopyWithImpl<$Res>
    implements _$VaultDataCopyWith<$Res> {
  __$VaultDataCopyWithImpl(this._self, this._then);

  final _VaultData _self;
  final $Res Function(_VaultData) _then;

/// Create a copy of VaultData
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? version = null,Object? servers = null,Object? keys = null,Object? logins = null,Object? hostKeys = null,Object? settings = null,Object? commands = null,Object? syncPlaces = null,Object? changes = null,Object? syncKeys = null,Object? lastBackup = freezed,}) {
  return _then(_VaultData(
version: null == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as int,servers: null == servers ? _self._servers : servers // ignore: cast_nullable_to_non_nullable
as List<Server>,keys: null == keys ? _self._keys : keys // ignore: cast_nullable_to_non_nullable
as List<SshKey>,logins: null == logins ? _self._logins : logins // ignore: cast_nullable_to_non_nullable
as Map<String, ServerLogin>,hostKeys: null == hostKeys ? _self._hostKeys : hostKeys // ignore: cast_nullable_to_non_nullable
as List<HostKey>,settings: null == settings ? _self.settings : settings // ignore: cast_nullable_to_non_nullable
as AppSettings,commands: null == commands ? _self._commands : commands // ignore: cast_nullable_to_non_nullable
as List<Command>,syncPlaces: null == syncPlaces ? _self._syncPlaces : syncPlaces // ignore: cast_nullable_to_non_nullable
as List<String>,changes: null == changes ? _self._changes : changes // ignore: cast_nullable_to_non_nullable
as Map<String, int>,syncKeys: null == syncKeys ? _self._syncKeys : syncKeys // ignore: cast_nullable_to_non_nullable
as List<SyncKey>,lastBackup: freezed == lastBackup ? _self.lastBackup : lastBackup // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

/// Create a copy of VaultData
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AppSettingsCopyWith<$Res> get settings {
  
  return $AppSettingsCopyWith<$Res>(_self.settings, (value) {
    return _then(_self.copyWith(settings: value));
  });
}
}

// dart format on
