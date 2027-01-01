// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'local_file.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$LocalFile {

 String get path; bool get isFolder; int get size; DateTime? get modified;
/// Create a copy of LocalFile
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LocalFileCopyWith<LocalFile> get copyWith => _$LocalFileCopyWithImpl<LocalFile>(this as LocalFile, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as LocalFile;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LocalFile&&(identical(other.path, _this.path) || other.path == _this.path)&&(identical(other.isFolder, _this.isFolder) || other.isFolder == _this.isFolder)&&(identical(other.size, _this.size) || other.size == _this.size)&&(identical(other.modified, _this.modified) || other.modified == _this.modified));
}


@override
int get hashCode {
  final _this = this as LocalFile;
  return Object.hash(runtimeType,_this.path,_this.isFolder,_this.size,_this.modified);
}

@override
String toString() {
  final _this = this as LocalFile;
  return 'LocalFile(path: ${_this.path}, isFolder: ${_this.isFolder}, size: ${_this.size}, modified: ${_this.modified})';
}


}

/// @nodoc
abstract mixin class $LocalFileCopyWith<$Res>  {
  factory $LocalFileCopyWith(LocalFile value, $Res Function(LocalFile) _then) = _$LocalFileCopyWithImpl;
@useResult
$Res call({
 String path, bool isFolder, int size, DateTime? modified
});




}
/// @nodoc
class _$LocalFileCopyWithImpl<$Res>
    implements $LocalFileCopyWith<$Res> {
  _$LocalFileCopyWithImpl(this._self, this._then);

  final LocalFile _self;
  final $Res Function(LocalFile) _then;

/// Create a copy of LocalFile
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? path = null,Object? isFolder = null,Object? size = null,Object? modified = freezed,}) {
  return _then(LocalFile(
path: null == path ? _self.path : path // ignore: cast_nullable_to_non_nullable
as String,isFolder: null == isFolder ? _self.isFolder : isFolder // ignore: cast_nullable_to_non_nullable
as bool,size: null == size ? _self.size : size // ignore: cast_nullable_to_non_nullable
as int,modified: freezed == modified ? _self.modified : modified // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [LocalFile].
extension LocalFilePatterns on LocalFile {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LocalFile value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LocalFile() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LocalFile value)  $default,){
final _that = this;
switch (_that) {
case _LocalFile():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LocalFile value)?  $default,){
final _that = this;
switch (_that) {
case _LocalFile() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String path,  bool isFolder,  int size,  DateTime? modified)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LocalFile() when $default != null:
return $default(_that.path,_that.isFolder,_that.size,_that.modified);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String path,  bool isFolder,  int size,  DateTime? modified)  $default,) {final _that = this;
switch (_that) {
case _LocalFile():
return $default(_that.path,_that.isFolder,_that.size,_that.modified);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String path,  bool isFolder,  int size,  DateTime? modified)?  $default,) {final _that = this;
switch (_that) {
case _LocalFile() when $default != null:
return $default(_that.path,_that.isFolder,_that.size,_that.modified);case _:
  return null;

}
}

}

/// @nodoc


class _LocalFile extends LocalFile {
  const _LocalFile({required this.path, required this.isFolder, this.size = 0, this.modified}): super._();
  

@override final  String path;
@override final  bool isFolder;
@override@JsonKey() final  int size;
@override final  DateTime? modified;

/// Create a copy of LocalFile
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LocalFileCopyWith<_LocalFile> get copyWith => __$LocalFileCopyWithImpl<_LocalFile>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _LocalFile&&(identical(other.path, path) || other.path == path)&&(identical(other.isFolder, isFolder) || other.isFolder == isFolder)&&(identical(other.size, size) || other.size == size)&&(identical(other.modified, modified) || other.modified == modified));
}


@override
int get hashCode {
    return Object.hash(runtimeType,path,isFolder,size,modified);
}

@override
String toString() {
    return 'LocalFile(path: $path, isFolder: $isFolder, size: $size, modified: $modified)';
}


}

/// @nodoc
abstract mixin class _$LocalFileCopyWith<$Res> implements $LocalFileCopyWith<$Res> {
  factory _$LocalFileCopyWith(_LocalFile value, $Res Function(_LocalFile) _then) = __$LocalFileCopyWithImpl;
@override @useResult
$Res call({
 String path, bool isFolder, int size, DateTime? modified
});




}
/// @nodoc
class __$LocalFileCopyWithImpl<$Res>
    implements _$LocalFileCopyWith<$Res> {
  __$LocalFileCopyWithImpl(this._self, this._then);

  final _LocalFile _self;
  final $Res Function(_LocalFile) _then;

/// Create a copy of LocalFile
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? path = null,Object? isFolder = null,Object? size = null,Object? modified = freezed,}) {
  return _then(_LocalFile(
path: null == path ? _self.path : path // ignore: cast_nullable_to_non_nullable
as String,isFolder: null == isFolder ? _self.isFolder : isFolder // ignore: cast_nullable_to_non_nullable
as bool,size: null == size ? _self.size : size // ignore: cast_nullable_to_non_nullable
as int,modified: freezed == modified ? _self.modified : modified // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}

// dart format on
