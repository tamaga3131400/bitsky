// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'app_settings.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AppSettings {

 AppThemeMode get themeMode; bool get terminalAlwaysDark; AppLock get lock;/// Eingeschaltete Befehlspakete, das Paket „System“ gilt immer.
 List<String> get packs;/// Verschobene Grenzen zwischen Bereichen: Anteil der linken Seite.
 Map<String, double> get splits;
/// Create a copy of AppSettings
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AppSettingsCopyWith<AppSettings> get copyWith => _$AppSettingsCopyWithImpl<AppSettings>(this as AppSettings, _$identity);

  /// Serializes this AppSettings to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AppSettings;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AppSettings&&(identical(other.themeMode, _this.themeMode) || other.themeMode == _this.themeMode)&&(identical(other.terminalAlwaysDark, _this.terminalAlwaysDark) || other.terminalAlwaysDark == _this.terminalAlwaysDark)&&(identical(other.lock, _this.lock) || other.lock == _this.lock)&&const DeepCollectionEquality().equals(other.packs, _this.packs)&&const DeepCollectionEquality().equals(other.splits, _this.splits));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AppSettings;
  return Object.hash(runtimeType,_this.themeMode,_this.terminalAlwaysDark,_this.lock,const DeepCollectionEquality().hash(_this.packs),const DeepCollectionEquality().hash(_this.splits));
}

@override
String toString() {
  final _this = this as AppSettings;
  return 'AppSettings(themeMode: ${_this.themeMode}, terminalAlwaysDark: ${_this.terminalAlwaysDark}, lock: ${_this.lock}, packs: ${_this.packs}, splits: ${_this.splits})';
}


}

/// @nodoc
abstract mixin class $AppSettingsCopyWith<$Res>  {
  factory $AppSettingsCopyWith(AppSettings value, $Res Function(AppSettings) _then) = _$AppSettingsCopyWithImpl;
@useResult
$Res call({
 AppThemeMode themeMode, bool terminalAlwaysDark, AppLock lock, List<String> packs, Map<String, double> splits
});




}
/// @nodoc
class _$AppSettingsCopyWithImpl<$Res>
    implements $AppSettingsCopyWith<$Res> {
  _$AppSettingsCopyWithImpl(this._self, this._then);

  final AppSettings _self;
  final $Res Function(AppSettings) _then;

/// Create a copy of AppSettings
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? themeMode = null,Object? terminalAlwaysDark = null,Object? lock = null,Object? packs = null,Object? splits = null,}) {
  return _then(AppSettings(
themeMode: null == themeMode ? _self.themeMode : themeMode // ignore: cast_nullable_to_non_nullable
as AppThemeMode,terminalAlwaysDark: null == terminalAlwaysDark ? _self.terminalAlwaysDark : terminalAlwaysDark // ignore: cast_nullable_to_non_nullable
as bool,lock: null == lock ? _self.lock : lock // ignore: cast_nullable_to_non_nullable
as AppLock,packs: null == packs ? _self.packs : packs // ignore: cast_nullable_to_non_nullable
as List<String>,splits: null == splits ? _self.splits : splits // ignore: cast_nullable_to_non_nullable
as Map<String, double>,
  ));
}

}


/// Adds pattern-matching-related methods to [AppSettings].
extension AppSettingsPatterns on AppSettings {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AppSettings value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AppSettings() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AppSettings value)  $default,){
final _that = this;
switch (_that) {
case _AppSettings():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AppSettings value)?  $default,){
final _that = this;
switch (_that) {
case _AppSettings() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( AppThemeMode themeMode,  bool terminalAlwaysDark,  AppLock lock,  List<String> packs,  Map<String, double> splits)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AppSettings() when $default != null:
return $default(_that.themeMode,_that.terminalAlwaysDark,_that.lock,_that.packs,_that.splits);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( AppThemeMode themeMode,  bool terminalAlwaysDark,  AppLock lock,  List<String> packs,  Map<String, double> splits)  $default,) {final _that = this;
switch (_that) {
case _AppSettings():
return $default(_that.themeMode,_that.terminalAlwaysDark,_that.lock,_that.packs,_that.splits);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( AppThemeMode themeMode,  bool terminalAlwaysDark,  AppLock lock,  List<String> packs,  Map<String, double> splits)?  $default,) {final _that = this;
switch (_that) {
case _AppSettings() when $default != null:
return $default(_that.themeMode,_that.terminalAlwaysDark,_that.lock,_that.packs,_that.splits);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AppSettings implements AppSettings {
  const _AppSettings({this.themeMode = AppThemeMode.system, this.terminalAlwaysDark = false, this.lock = AppLock.off,  List<String> packs = const ['copy'],  Map<String, double> splits = const {}}): _packs = packs,_splits = splits;
  factory _AppSettings.fromJson(Map<String, dynamic> json) => _$AppSettingsFromJson(json);

@override@JsonKey() final  AppThemeMode themeMode;
@override@JsonKey() final  bool terminalAlwaysDark;
@override@JsonKey() final  AppLock lock;
/// Eingeschaltete Befehlspakete, das Paket „System“ gilt immer.
 final  List<String> _packs;
/// Eingeschaltete Befehlspakete, das Paket „System“ gilt immer.
@override@JsonKey() List<String> get packs {
  if (_packs is EqualUnmodifiableListView) return _packs;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_packs);
}

/// Verschobene Grenzen zwischen Bereichen: Anteil der linken Seite.
 final  Map<String, double> _splits;
/// Verschobene Grenzen zwischen Bereichen: Anteil der linken Seite.
@override@JsonKey() Map<String, double> get splits {
  if (_splits is EqualUnmodifiableMapView) return _splits;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_splits);
}


/// Create a copy of AppSettings
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AppSettingsCopyWith<_AppSettings> get copyWith => __$AppSettingsCopyWithImpl<_AppSettings>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AppSettingsToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AppSettings&&(identical(other.themeMode, themeMode) || other.themeMode == themeMode)&&(identical(other.terminalAlwaysDark, terminalAlwaysDark) || other.terminalAlwaysDark == terminalAlwaysDark)&&(identical(other.lock, lock) || other.lock == lock)&&const DeepCollectionEquality().equals(other.packs, _packs)&&const DeepCollectionEquality().equals(other.splits, _splits));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,themeMode,terminalAlwaysDark,lock,const DeepCollectionEquality().hash(_packs),const DeepCollectionEquality().hash(_splits));
}

@override
String toString() {
    return 'AppSettings(themeMode: $themeMode, terminalAlwaysDark: $terminalAlwaysDark, lock: $lock, packs: $packs, splits: $splits)';
}


}

/// @nodoc
abstract mixin class _$AppSettingsCopyWith<$Res> implements $AppSettingsCopyWith<$Res> {
  factory _$AppSettingsCopyWith(_AppSettings value, $Res Function(_AppSettings) _then) = __$AppSettingsCopyWithImpl;
@override @useResult
$Res call({
 AppThemeMode themeMode, bool terminalAlwaysDark, AppLock lock, List<String> packs, Map<String, double> splits
});




}
/// @nodoc
class __$AppSettingsCopyWithImpl<$Res>
    implements _$AppSettingsCopyWith<$Res> {
  __$AppSettingsCopyWithImpl(this._self, this._then);

  final _AppSettings _self;
  final $Res Function(_AppSettings) _then;

/// Create a copy of AppSettings
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? themeMode = null,Object? terminalAlwaysDark = null,Object? lock = null,Object? packs = null,Object? splits = null,}) {
  return _then(_AppSettings(
themeMode: null == themeMode ? _self.themeMode : themeMode // ignore: cast_nullable_to_non_nullable
as AppThemeMode,terminalAlwaysDark: null == terminalAlwaysDark ? _self.terminalAlwaysDark : terminalAlwaysDark // ignore: cast_nullable_to_non_nullable
as bool,lock: null == lock ? _self.lock : lock // ignore: cast_nullable_to_non_nullable
as AppLock,packs: null == packs ? _self._packs : packs // ignore: cast_nullable_to_non_nullable
as List<String>,splits: null == splits ? _self._splits : splits // ignore: cast_nullable_to_non_nullable
as Map<String, double>,
  ));
}


}

// dart format on
