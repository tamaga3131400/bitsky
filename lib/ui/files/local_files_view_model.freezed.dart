// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'local_files_view_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$LocalFilesState {

/// Der ausgewählte Ordner. Weiter nach oben darf die App nicht.
 String get root; String get folder; List<LocalFile> get entries;/// Der Ordner ließ sich nicht lesen.
 bool get failed;
/// Create a copy of LocalFilesState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LocalFilesStateCopyWith<LocalFilesState> get copyWith => _$LocalFilesStateCopyWithImpl<LocalFilesState>(this as LocalFilesState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as LocalFilesState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LocalFilesState&&(identical(other.root, _this.root) || other.root == _this.root)&&(identical(other.folder, _this.folder) || other.folder == _this.folder)&&const DeepCollectionEquality().equals(other.entries, _this.entries)&&(identical(other.failed, _this.failed) || other.failed == _this.failed));
}


@override
int get hashCode {
  final _this = this as LocalFilesState;
  return Object.hash(runtimeType,_this.root,_this.folder,const DeepCollectionEquality().hash(_this.entries),_this.failed);
}

@override
String toString() {
  final _this = this as LocalFilesState;
  return 'LocalFilesState(root: ${_this.root}, folder: ${_this.folder}, entries: ${_this.entries}, failed: ${_this.failed})';
}


}

/// @nodoc
abstract mixin class $LocalFilesStateCopyWith<$Res>  {
  factory $LocalFilesStateCopyWith(LocalFilesState value, $Res Function(LocalFilesState) _then) = _$LocalFilesStateCopyWithImpl;
@useResult
$Res call({
 String root, String folder, List<LocalFile> entries, bool failed
});




}
/// @nodoc
class _$LocalFilesStateCopyWithImpl<$Res>
    implements $LocalFilesStateCopyWith<$Res> {
  _$LocalFilesStateCopyWithImpl(this._self, this._then);

  final LocalFilesState _self;
  final $Res Function(LocalFilesState) _then;

/// Create a copy of LocalFilesState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? root = null,Object? folder = null,Object? entries = null,Object? failed = null,}) {
  return _then(LocalFilesState(
root: null == root ? _self.root : root // ignore: cast_nullable_to_non_nullable
as String,folder: null == folder ? _self.folder : folder // ignore: cast_nullable_to_non_nullable
as String,entries: null == entries ? _self.entries : entries // ignore: cast_nullable_to_non_nullable
as List<LocalFile>,failed: null == failed ? _self.failed : failed // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [LocalFilesState].
extension LocalFilesStatePatterns on LocalFilesState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LocalFilesState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LocalFilesState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LocalFilesState value)  $default,){
final _that = this;
switch (_that) {
case _LocalFilesState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LocalFilesState value)?  $default,){
final _that = this;
switch (_that) {
case _LocalFilesState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String root,  String folder,  List<LocalFile> entries,  bool failed)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LocalFilesState() when $default != null:
return $default(_that.root,_that.folder,_that.entries,_that.failed);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String root,  String folder,  List<LocalFile> entries,  bool failed)  $default,) {final _that = this;
switch (_that) {
case _LocalFilesState():
return $default(_that.root,_that.folder,_that.entries,_that.failed);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String root,  String folder,  List<LocalFile> entries,  bool failed)?  $default,) {final _that = this;
switch (_that) {
case _LocalFilesState() when $default != null:
return $default(_that.root,_that.folder,_that.entries,_that.failed);case _:
  return null;

}
}

}

/// @nodoc


class _LocalFilesState implements LocalFilesState {
  const _LocalFilesState({required this.root, required this.folder,  List<LocalFile> entries = const [], this.failed = false}): _entries = entries;
  

/// Der ausgewählte Ordner. Weiter nach oben darf die App nicht.
@override final  String root;
@override final  String folder;
 final  List<LocalFile> _entries;
@override@JsonKey() List<LocalFile> get entries {
  if (_entries is EqualUnmodifiableListView) return _entries;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_entries);
}

/// Der Ordner ließ sich nicht lesen.
@override@JsonKey() final  bool failed;

/// Create a copy of LocalFilesState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LocalFilesStateCopyWith<_LocalFilesState> get copyWith => __$LocalFilesStateCopyWithImpl<_LocalFilesState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _LocalFilesState&&(identical(other.root, root) || other.root == root)&&(identical(other.folder, folder) || other.folder == folder)&&const DeepCollectionEquality().equals(other.entries, _entries)&&(identical(other.failed, failed) || other.failed == failed));
}


@override
int get hashCode {
    return Object.hash(runtimeType,root,folder,const DeepCollectionEquality().hash(_entries),failed);
}

@override
String toString() {
    return 'LocalFilesState(root: $root, folder: $folder, entries: $entries, failed: $failed)';
}


}

/// @nodoc
abstract mixin class _$LocalFilesStateCopyWith<$Res> implements $LocalFilesStateCopyWith<$Res> {
  factory _$LocalFilesStateCopyWith(_LocalFilesState value, $Res Function(_LocalFilesState) _then) = __$LocalFilesStateCopyWithImpl;
@override @useResult
$Res call({
 String root, String folder, List<LocalFile> entries, bool failed
});




}
/// @nodoc
class __$LocalFilesStateCopyWithImpl<$Res>
    implements _$LocalFilesStateCopyWith<$Res> {
  __$LocalFilesStateCopyWithImpl(this._self, this._then);

  final _LocalFilesState _self;
  final $Res Function(_LocalFilesState) _then;

/// Create a copy of LocalFilesState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? root = null,Object? folder = null,Object? entries = null,Object? failed = null,}) {
  return _then(_LocalFilesState(
root: null == root ? _self.root : root // ignore: cast_nullable_to_non_nullable
as String,folder: null == folder ? _self.folder : folder // ignore: cast_nullable_to_non_nullable
as String,entries: null == entries ? _self._entries : entries // ignore: cast_nullable_to_non_nullable
as List<LocalFile>,failed: null == failed ? _self.failed : failed // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
