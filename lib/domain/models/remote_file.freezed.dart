// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'remote_file.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$RemoteFile {

 String get path;/// Auch bei einer Verknüpfung, die zu einem Ordner führt.
 bool get isFolder; bool get isLink; int get size; DateTime? get modified;/// Rechte wie `0644`, ohne die Art der Datei.
 int? get mode;
/// Create a copy of RemoteFile
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RemoteFileCopyWith<RemoteFile> get copyWith => _$RemoteFileCopyWithImpl<RemoteFile>(this as RemoteFile, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as RemoteFile;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RemoteFile&&(identical(other.path, _this.path) || other.path == _this.path)&&(identical(other.isFolder, _this.isFolder) || other.isFolder == _this.isFolder)&&(identical(other.isLink, _this.isLink) || other.isLink == _this.isLink)&&(identical(other.size, _this.size) || other.size == _this.size)&&(identical(other.modified, _this.modified) || other.modified == _this.modified)&&(identical(other.mode, _this.mode) || other.mode == _this.mode));
}


@override
int get hashCode {
  final _this = this as RemoteFile;
  return Object.hash(runtimeType,_this.path,_this.isFolder,_this.isLink,_this.size,_this.modified,_this.mode);
}

@override
String toString() {
  final _this = this as RemoteFile;
  return 'RemoteFile(path: ${_this.path}, isFolder: ${_this.isFolder}, isLink: ${_this.isLink}, size: ${_this.size}, modified: ${_this.modified}, mode: ${_this.mode})';
}


}

/// @nodoc
abstract mixin class $RemoteFileCopyWith<$Res>  {
  factory $RemoteFileCopyWith(RemoteFile value, $Res Function(RemoteFile) _then) = _$RemoteFileCopyWithImpl;
@useResult
$Res call({
 String path, bool isFolder, bool isLink, int size, DateTime? modified, int? mode
});




}
/// @nodoc
class _$RemoteFileCopyWithImpl<$Res>
    implements $RemoteFileCopyWith<$Res> {
  _$RemoteFileCopyWithImpl(this._self, this._then);

  final RemoteFile _self;
  final $Res Function(RemoteFile) _then;

/// Create a copy of RemoteFile
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? path = null,Object? isFolder = null,Object? isLink = null,Object? size = null,Object? modified = freezed,Object? mode = freezed,}) {
  return _then(RemoteFile(
path: null == path ? _self.path : path // ignore: cast_nullable_to_non_nullable
as String,isFolder: null == isFolder ? _self.isFolder : isFolder // ignore: cast_nullable_to_non_nullable
as bool,isLink: null == isLink ? _self.isLink : isLink // ignore: cast_nullable_to_non_nullable
as bool,size: null == size ? _self.size : size // ignore: cast_nullable_to_non_nullable
as int,modified: freezed == modified ? _self.modified : modified // ignore: cast_nullable_to_non_nullable
as DateTime?,mode: freezed == mode ? _self.mode : mode // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [RemoteFile].
extension RemoteFilePatterns on RemoteFile {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RemoteFile value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RemoteFile() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RemoteFile value)  $default,){
final _that = this;
switch (_that) {
case _RemoteFile():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RemoteFile value)?  $default,){
final _that = this;
switch (_that) {
case _RemoteFile() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String path,  bool isFolder,  bool isLink,  int size,  DateTime? modified,  int? mode)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RemoteFile() when $default != null:
return $default(_that.path,_that.isFolder,_that.isLink,_that.size,_that.modified,_that.mode);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String path,  bool isFolder,  bool isLink,  int size,  DateTime? modified,  int? mode)  $default,) {final _that = this;
switch (_that) {
case _RemoteFile():
return $default(_that.path,_that.isFolder,_that.isLink,_that.size,_that.modified,_that.mode);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String path,  bool isFolder,  bool isLink,  int size,  DateTime? modified,  int? mode)?  $default,) {final _that = this;
switch (_that) {
case _RemoteFile() when $default != null:
return $default(_that.path,_that.isFolder,_that.isLink,_that.size,_that.modified,_that.mode);case _:
  return null;

}
}

}

/// @nodoc


class _RemoteFile extends RemoteFile {
  const _RemoteFile({required this.path, required this.isFolder, this.isLink = false, this.size = 0, this.modified, this.mode}): super._();
  

@override final  String path;
/// Auch bei einer Verknüpfung, die zu einem Ordner führt.
@override final  bool isFolder;
@override@JsonKey() final  bool isLink;
@override@JsonKey() final  int size;
@override final  DateTime? modified;
/// Rechte wie `0644`, ohne die Art der Datei.
@override final  int? mode;

/// Create a copy of RemoteFile
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RemoteFileCopyWith<_RemoteFile> get copyWith => __$RemoteFileCopyWithImpl<_RemoteFile>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _RemoteFile&&(identical(other.path, path) || other.path == path)&&(identical(other.isFolder, isFolder) || other.isFolder == isFolder)&&(identical(other.isLink, isLink) || other.isLink == isLink)&&(identical(other.size, size) || other.size == size)&&(identical(other.modified, modified) || other.modified == modified)&&(identical(other.mode, mode) || other.mode == mode));
}


@override
int get hashCode {
    return Object.hash(runtimeType,path,isFolder,isLink,size,modified,mode);
}

@override
String toString() {
    return 'RemoteFile(path: $path, isFolder: $isFolder, isLink: $isLink, size: $size, modified: $modified, mode: $mode)';
}


}

/// @nodoc
abstract mixin class _$RemoteFileCopyWith<$Res> implements $RemoteFileCopyWith<$Res> {
  factory _$RemoteFileCopyWith(_RemoteFile value, $Res Function(_RemoteFile) _then) = __$RemoteFileCopyWithImpl;
@override @useResult
$Res call({
 String path, bool isFolder, bool isLink, int size, DateTime? modified, int? mode
});




}
/// @nodoc
class __$RemoteFileCopyWithImpl<$Res>
    implements _$RemoteFileCopyWith<$Res> {
  __$RemoteFileCopyWithImpl(this._self, this._then);

  final _RemoteFile _self;
  final $Res Function(_RemoteFile) _then;

/// Create a copy of RemoteFile
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? path = null,Object? isFolder = null,Object? isLink = null,Object? size = null,Object? modified = freezed,Object? mode = freezed,}) {
  return _then(_RemoteFile(
path: null == path ? _self.path : path // ignore: cast_nullable_to_non_nullable
as String,isFolder: null == isFolder ? _self.isFolder : isFolder // ignore: cast_nullable_to_non_nullable
as bool,isLink: null == isLink ? _self.isLink : isLink // ignore: cast_nullable_to_non_nullable
as bool,size: null == size ? _self.size : size // ignore: cast_nullable_to_non_nullable
as int,modified: freezed == modified ? _self.modified : modified // ignore: cast_nullable_to_non_nullable
as DateTime?,mode: freezed == mode ? _self.mode : mode // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}

// dart format on
