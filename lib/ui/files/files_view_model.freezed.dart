// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'files_view_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$Transfer {

 int get id; String get name; bool get isUpload; int get done;/// `null`, solange die Größe noch nicht feststeht.
 int? get total; FileFailure? get failure;
/// Create a copy of Transfer
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TransferCopyWith<Transfer> get copyWith => _$TransferCopyWithImpl<Transfer>(this as Transfer, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as Transfer;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Transfer&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.isUpload, _this.isUpload) || other.isUpload == _this.isUpload)&&(identical(other.done, _this.done) || other.done == _this.done)&&(identical(other.total, _this.total) || other.total == _this.total)&&(identical(other.failure, _this.failure) || other.failure == _this.failure));
}


@override
int get hashCode {
  final _this = this as Transfer;
  return Object.hash(runtimeType,_this.id,_this.name,_this.isUpload,_this.done,_this.total,_this.failure);
}

@override
String toString() {
  final _this = this as Transfer;
  return 'Transfer(id: ${_this.id}, name: ${_this.name}, isUpload: ${_this.isUpload}, done: ${_this.done}, total: ${_this.total}, failure: ${_this.failure})';
}


}

/// @nodoc
abstract mixin class $TransferCopyWith<$Res>  {
  factory $TransferCopyWith(Transfer value, $Res Function(Transfer) _then) = _$TransferCopyWithImpl;
@useResult
$Res call({
 int id, String name, bool isUpload, int done, int? total, FileFailure? failure
});




}
/// @nodoc
class _$TransferCopyWithImpl<$Res>
    implements $TransferCopyWith<$Res> {
  _$TransferCopyWithImpl(this._self, this._then);

  final Transfer _self;
  final $Res Function(Transfer) _then;

/// Create a copy of Transfer
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? isUpload = null,Object? done = null,Object? total = freezed,Object? failure = freezed,}) {
  return _then(Transfer(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,isUpload: null == isUpload ? _self.isUpload : isUpload // ignore: cast_nullable_to_non_nullable
as bool,done: null == done ? _self.done : done // ignore: cast_nullable_to_non_nullable
as int,total: freezed == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as int?,failure: freezed == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as FileFailure?,
  ));
}

}


/// Adds pattern-matching-related methods to [Transfer].
extension TransferPatterns on Transfer {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Transfer value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Transfer() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Transfer value)  $default,){
final _that = this;
switch (_that) {
case _Transfer():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Transfer value)?  $default,){
final _that = this;
switch (_that) {
case _Transfer() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String name,  bool isUpload,  int done,  int? total,  FileFailure? failure)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Transfer() when $default != null:
return $default(_that.id,_that.name,_that.isUpload,_that.done,_that.total,_that.failure);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String name,  bool isUpload,  int done,  int? total,  FileFailure? failure)  $default,) {final _that = this;
switch (_that) {
case _Transfer():
return $default(_that.id,_that.name,_that.isUpload,_that.done,_that.total,_that.failure);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String name,  bool isUpload,  int done,  int? total,  FileFailure? failure)?  $default,) {final _that = this;
switch (_that) {
case _Transfer() when $default != null:
return $default(_that.id,_that.name,_that.isUpload,_that.done,_that.total,_that.failure);case _:
  return null;

}
}

}

/// @nodoc


class _Transfer extends Transfer {
  const _Transfer({required this.id, required this.name, required this.isUpload, this.done = 0, this.total, this.failure}): super._();
  

@override final  int id;
@override final  String name;
@override final  bool isUpload;
@override@JsonKey() final  int done;
/// `null`, solange die Größe noch nicht feststeht.
@override final  int? total;
@override final  FileFailure? failure;

/// Create a copy of Transfer
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TransferCopyWith<_Transfer> get copyWith => __$TransferCopyWithImpl<_Transfer>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Transfer&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.isUpload, isUpload) || other.isUpload == isUpload)&&(identical(other.done, done) || other.done == done)&&(identical(other.total, total) || other.total == total)&&(identical(other.failure, failure) || other.failure == failure));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,name,isUpload,done,total,failure);
}

@override
String toString() {
    return 'Transfer(id: $id, name: $name, isUpload: $isUpload, done: $done, total: $total, failure: $failure)';
}


}

/// @nodoc
abstract mixin class _$TransferCopyWith<$Res> implements $TransferCopyWith<$Res> {
  factory _$TransferCopyWith(_Transfer value, $Res Function(_Transfer) _then) = __$TransferCopyWithImpl;
@override @useResult
$Res call({
 int id, String name, bool isUpload, int done, int? total, FileFailure? failure
});




}
/// @nodoc
class __$TransferCopyWithImpl<$Res>
    implements _$TransferCopyWith<$Res> {
  __$TransferCopyWithImpl(this._self, this._then);

  final _Transfer _self;
  final $Res Function(_Transfer) _then;

/// Create a copy of Transfer
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? isUpload = null,Object? done = null,Object? total = freezed,Object? failure = freezed,}) {
  return _then(_Transfer(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,isUpload: null == isUpload ? _self.isUpload : isUpload // ignore: cast_nullable_to_non_nullable
as bool,done: null == done ? _self.done : done // ignore: cast_nullable_to_non_nullable
as int,total: freezed == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as int?,failure: freezed == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as FileFailure?,
  ));
}


}

/// @nodoc
mixin _$FilesState {

/// Der gezeigte Ordner, `null` vor dem ersten Laden.
 String? get folder; List<RemoteFile> get entries; bool get loading;/// Warum sich noch kein Ordner zeigen ließ.
 FileFailure? get failure; List<Transfer> get transfers;
/// Create a copy of FilesState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FilesStateCopyWith<FilesState> get copyWith => _$FilesStateCopyWithImpl<FilesState>(this as FilesState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as FilesState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FilesState&&(identical(other.folder, _this.folder) || other.folder == _this.folder)&&const DeepCollectionEquality().equals(other.entries, _this.entries)&&(identical(other.loading, _this.loading) || other.loading == _this.loading)&&(identical(other.failure, _this.failure) || other.failure == _this.failure)&&const DeepCollectionEquality().equals(other.transfers, _this.transfers));
}


@override
int get hashCode {
  final _this = this as FilesState;
  return Object.hash(runtimeType,_this.folder,const DeepCollectionEquality().hash(_this.entries),_this.loading,_this.failure,const DeepCollectionEquality().hash(_this.transfers));
}

@override
String toString() {
  final _this = this as FilesState;
  return 'FilesState(folder: ${_this.folder}, entries: ${_this.entries}, loading: ${_this.loading}, failure: ${_this.failure}, transfers: ${_this.transfers})';
}


}

/// @nodoc
abstract mixin class $FilesStateCopyWith<$Res>  {
  factory $FilesStateCopyWith(FilesState value, $Res Function(FilesState) _then) = _$FilesStateCopyWithImpl;
@useResult
$Res call({
 String? folder, List<RemoteFile> entries, bool loading, FileFailure? failure, List<Transfer> transfers
});




}
/// @nodoc
class _$FilesStateCopyWithImpl<$Res>
    implements $FilesStateCopyWith<$Res> {
  _$FilesStateCopyWithImpl(this._self, this._then);

  final FilesState _self;
  final $Res Function(FilesState) _then;

/// Create a copy of FilesState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? folder = freezed,Object? entries = null,Object? loading = null,Object? failure = freezed,Object? transfers = null,}) {
  return _then(FilesState(
folder: freezed == folder ? _self.folder : folder // ignore: cast_nullable_to_non_nullable
as String?,entries: null == entries ? _self.entries : entries // ignore: cast_nullable_to_non_nullable
as List<RemoteFile>,loading: null == loading ? _self.loading : loading // ignore: cast_nullable_to_non_nullable
as bool,failure: freezed == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as FileFailure?,transfers: null == transfers ? _self.transfers : transfers // ignore: cast_nullable_to_non_nullable
as List<Transfer>,
  ));
}

}


/// Adds pattern-matching-related methods to [FilesState].
extension FilesStatePatterns on FilesState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _FilesState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FilesState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _FilesState value)  $default,){
final _that = this;
switch (_that) {
case _FilesState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _FilesState value)?  $default,){
final _that = this;
switch (_that) {
case _FilesState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? folder,  List<RemoteFile> entries,  bool loading,  FileFailure? failure,  List<Transfer> transfers)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FilesState() when $default != null:
return $default(_that.folder,_that.entries,_that.loading,_that.failure,_that.transfers);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? folder,  List<RemoteFile> entries,  bool loading,  FileFailure? failure,  List<Transfer> transfers)  $default,) {final _that = this;
switch (_that) {
case _FilesState():
return $default(_that.folder,_that.entries,_that.loading,_that.failure,_that.transfers);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? folder,  List<RemoteFile> entries,  bool loading,  FileFailure? failure,  List<Transfer> transfers)?  $default,) {final _that = this;
switch (_that) {
case _FilesState() when $default != null:
return $default(_that.folder,_that.entries,_that.loading,_that.failure,_that.transfers);case _:
  return null;

}
}

}

/// @nodoc


class _FilesState implements FilesState {
  const _FilesState({this.folder,  List<RemoteFile> entries = const [], this.loading = true, this.failure,  List<Transfer> transfers = const []}): _entries = entries,_transfers = transfers;
  

/// Der gezeigte Ordner, `null` vor dem ersten Laden.
@override final  String? folder;
 final  List<RemoteFile> _entries;
@override@JsonKey() List<RemoteFile> get entries {
  if (_entries is EqualUnmodifiableListView) return _entries;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_entries);
}

@override@JsonKey() final  bool loading;
/// Warum sich noch kein Ordner zeigen ließ.
@override final  FileFailure? failure;
 final  List<Transfer> _transfers;
@override@JsonKey() List<Transfer> get transfers {
  if (_transfers is EqualUnmodifiableListView) return _transfers;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_transfers);
}


/// Create a copy of FilesState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FilesStateCopyWith<_FilesState> get copyWith => __$FilesStateCopyWithImpl<_FilesState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _FilesState&&(identical(other.folder, folder) || other.folder == folder)&&const DeepCollectionEquality().equals(other.entries, _entries)&&(identical(other.loading, loading) || other.loading == loading)&&(identical(other.failure, failure) || other.failure == failure)&&const DeepCollectionEquality().equals(other.transfers, _transfers));
}


@override
int get hashCode {
    return Object.hash(runtimeType,folder,const DeepCollectionEquality().hash(_entries),loading,failure,const DeepCollectionEquality().hash(_transfers));
}

@override
String toString() {
    return 'FilesState(folder: $folder, entries: $entries, loading: $loading, failure: $failure, transfers: $transfers)';
}


}

/// @nodoc
abstract mixin class _$FilesStateCopyWith<$Res> implements $FilesStateCopyWith<$Res> {
  factory _$FilesStateCopyWith(_FilesState value, $Res Function(_FilesState) _then) = __$FilesStateCopyWithImpl;
@override @useResult
$Res call({
 String? folder, List<RemoteFile> entries, bool loading, FileFailure? failure, List<Transfer> transfers
});




}
/// @nodoc
class __$FilesStateCopyWithImpl<$Res>
    implements _$FilesStateCopyWith<$Res> {
  __$FilesStateCopyWithImpl(this._self, this._then);

  final _FilesState _self;
  final $Res Function(_FilesState) _then;

/// Create a copy of FilesState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? folder = freezed,Object? entries = null,Object? loading = null,Object? failure = freezed,Object? transfers = null,}) {
  return _then(_FilesState(
folder: freezed == folder ? _self.folder : folder // ignore: cast_nullable_to_non_nullable
as String?,entries: null == entries ? _self._entries : entries // ignore: cast_nullable_to_non_nullable
as List<RemoteFile>,loading: null == loading ? _self.loading : loading // ignore: cast_nullable_to_non_nullable
as bool,failure: freezed == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as FileFailure?,transfers: null == transfers ? _self._transfers : transfers // ignore: cast_nullable_to_non_nullable
as List<Transfer>,
  ));
}


}

// dart format on
