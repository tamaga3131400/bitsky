// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'import_result.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ImportedServer {

 Server get server; String? get password; SshKey? get key;/// Schlüsseldatei, die bei der Auswahl nicht dabei war.
 String? get missingKeyFile;
/// Create a copy of ImportedServer
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ImportedServerCopyWith<ImportedServer> get copyWith => _$ImportedServerCopyWithImpl<ImportedServer>(this as ImportedServer, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ImportedServer;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ImportedServer&&(identical(other.server, _this.server) || other.server == _this.server)&&(identical(other.password, _this.password) || other.password == _this.password)&&(identical(other.key, _this.key) || other.key == _this.key)&&(identical(other.missingKeyFile, _this.missingKeyFile) || other.missingKeyFile == _this.missingKeyFile));
}


@override
int get hashCode {
  final _this = this as ImportedServer;
  return Object.hash(runtimeType,_this.server,_this.password,_this.key,_this.missingKeyFile);
}



}

/// @nodoc
abstract mixin class $ImportedServerCopyWith<$Res>  {
  factory $ImportedServerCopyWith(ImportedServer value, $Res Function(ImportedServer) _then) = _$ImportedServerCopyWithImpl;
@useResult
$Res call({
 Server server, String? password, SshKey? key, String? missingKeyFile
});


$ServerCopyWith<$Res> get server;$SshKeyCopyWith<$Res>? get key;

}
/// @nodoc
class _$ImportedServerCopyWithImpl<$Res>
    implements $ImportedServerCopyWith<$Res> {
  _$ImportedServerCopyWithImpl(this._self, this._then);

  final ImportedServer _self;
  final $Res Function(ImportedServer) _then;

/// Create a copy of ImportedServer
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? server = null,Object? password = freezed,Object? key = freezed,Object? missingKeyFile = freezed,}) {
  return _then(ImportedServer(
server: null == server ? _self.server : server // ignore: cast_nullable_to_non_nullable
as Server,password: freezed == password ? _self.password : password // ignore: cast_nullable_to_non_nullable
as String?,key: freezed == key ? _self.key : key // ignore: cast_nullable_to_non_nullable
as SshKey?,missingKeyFile: freezed == missingKeyFile ? _self.missingKeyFile : missingKeyFile // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}
/// Create a copy of ImportedServer
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ServerCopyWith<$Res> get server {
  
  return $ServerCopyWith<$Res>(_self.server, (value) {
    return _then(_self.copyWith(server: value));
  });
}/// Create a copy of ImportedServer
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SshKeyCopyWith<$Res>? get key {
    if (_self.key == null) {
    return null;
  }

  return $SshKeyCopyWith<$Res>(_self.key!, (value) {
    return _then(_self.copyWith(key: value));
  });
}
}


/// Adds pattern-matching-related methods to [ImportedServer].
extension ImportedServerPatterns on ImportedServer {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ImportedServer value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ImportedServer() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ImportedServer value)  $default,){
final _that = this;
switch (_that) {
case _ImportedServer():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ImportedServer value)?  $default,){
final _that = this;
switch (_that) {
case _ImportedServer() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Server server,  String? password,  SshKey? key,  String? missingKeyFile)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ImportedServer() when $default != null:
return $default(_that.server,_that.password,_that.key,_that.missingKeyFile);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Server server,  String? password,  SshKey? key,  String? missingKeyFile)  $default,) {final _that = this;
switch (_that) {
case _ImportedServer():
return $default(_that.server,_that.password,_that.key,_that.missingKeyFile);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Server server,  String? password,  SshKey? key,  String? missingKeyFile)?  $default,) {final _that = this;
switch (_that) {
case _ImportedServer() when $default != null:
return $default(_that.server,_that.password,_that.key,_that.missingKeyFile);case _:
  return null;

}
}

}

/// @nodoc


class _ImportedServer extends ImportedServer {
  const _ImportedServer({required this.server, this.password, this.key, this.missingKeyFile}): super._();
  

@override final  Server server;
@override final  String? password;
@override final  SshKey? key;
/// Schlüsseldatei, die bei der Auswahl nicht dabei war.
@override final  String? missingKeyFile;

/// Create a copy of ImportedServer
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ImportedServerCopyWith<_ImportedServer> get copyWith => __$ImportedServerCopyWithImpl<_ImportedServer>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ImportedServer&&(identical(other.server, server) || other.server == server)&&(identical(other.password, password) || other.password == password)&&(identical(other.key, key) || other.key == key)&&(identical(other.missingKeyFile, missingKeyFile) || other.missingKeyFile == missingKeyFile));
}


@override
int get hashCode {
    return Object.hash(runtimeType,server,password,key,missingKeyFile);
}



}

/// @nodoc
abstract mixin class _$ImportedServerCopyWith<$Res> implements $ImportedServerCopyWith<$Res> {
  factory _$ImportedServerCopyWith(_ImportedServer value, $Res Function(_ImportedServer) _then) = __$ImportedServerCopyWithImpl;
@override @useResult
$Res call({
 Server server, String? password, SshKey? key, String? missingKeyFile
});


@override $ServerCopyWith<$Res> get server;@override $SshKeyCopyWith<$Res>? get key;

}
/// @nodoc
class __$ImportedServerCopyWithImpl<$Res>
    implements _$ImportedServerCopyWith<$Res> {
  __$ImportedServerCopyWithImpl(this._self, this._then);

  final _ImportedServer _self;
  final $Res Function(_ImportedServer) _then;

/// Create a copy of ImportedServer
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? server = null,Object? password = freezed,Object? key = freezed,Object? missingKeyFile = freezed,}) {
  return _then(_ImportedServer(
server: null == server ? _self.server : server // ignore: cast_nullable_to_non_nullable
as Server,password: freezed == password ? _self.password : password // ignore: cast_nullable_to_non_nullable
as String?,key: freezed == key ? _self.key : key // ignore: cast_nullable_to_non_nullable
as SshKey?,missingKeyFile: freezed == missingKeyFile ? _self.missingKeyFile : missingKeyFile // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

/// Create a copy of ImportedServer
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ServerCopyWith<$Res> get server {
  
  return $ServerCopyWith<$Res>(_self.server, (value) {
    return _then(_self.copyWith(server: value));
  });
}/// Create a copy of ImportedServer
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SshKeyCopyWith<$Res>? get key {
    if (_self.key == null) {
    return null;
  }

  return $SshKeyCopyWith<$Res>(_self.key!, (value) {
    return _then(_self.copyWith(key: value));
  });
}
}

/// @nodoc
mixin _$ImportNote {

 ImportNoteKind get kind; String get subject;
/// Create a copy of ImportNote
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ImportNoteCopyWith<ImportNote> get copyWith => _$ImportNoteCopyWithImpl<ImportNote>(this as ImportNote, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ImportNote;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ImportNote&&(identical(other.kind, _this.kind) || other.kind == _this.kind)&&(identical(other.subject, _this.subject) || other.subject == _this.subject));
}


@override
int get hashCode {
  final _this = this as ImportNote;
  return Object.hash(runtimeType,_this.kind,_this.subject);
}

@override
String toString() {
  final _this = this as ImportNote;
  return 'ImportNote(kind: ${_this.kind}, subject: ${_this.subject})';
}


}

/// @nodoc
abstract mixin class $ImportNoteCopyWith<$Res>  {
  factory $ImportNoteCopyWith(ImportNote value, $Res Function(ImportNote) _then) = _$ImportNoteCopyWithImpl;
@useResult
$Res call({
 ImportNoteKind kind, String subject
});




}
/// @nodoc
class _$ImportNoteCopyWithImpl<$Res>
    implements $ImportNoteCopyWith<$Res> {
  _$ImportNoteCopyWithImpl(this._self, this._then);

  final ImportNote _self;
  final $Res Function(ImportNote) _then;

/// Create a copy of ImportNote
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? kind = null,Object? subject = null,}) {
  return _then(ImportNote(
null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as ImportNoteKind,null == subject ? _self.subject : subject // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [ImportNote].
extension ImportNotePatterns on ImportNote {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ImportNote value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ImportNote() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ImportNote value)  $default,){
final _that = this;
switch (_that) {
case _ImportNote():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ImportNote value)?  $default,){
final _that = this;
switch (_that) {
case _ImportNote() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( ImportNoteKind kind,  String subject)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ImportNote() when $default != null:
return $default(_that.kind,_that.subject);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( ImportNoteKind kind,  String subject)  $default,) {final _that = this;
switch (_that) {
case _ImportNote():
return $default(_that.kind,_that.subject);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( ImportNoteKind kind,  String subject)?  $default,) {final _that = this;
switch (_that) {
case _ImportNote() when $default != null:
return $default(_that.kind,_that.subject);case _:
  return null;

}
}

}

/// @nodoc


class _ImportNote implements ImportNote {
  const _ImportNote(this.kind, this.subject);
  

@override final  ImportNoteKind kind;
@override final  String subject;

/// Create a copy of ImportNote
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ImportNoteCopyWith<_ImportNote> get copyWith => __$ImportNoteCopyWithImpl<_ImportNote>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ImportNote&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.subject, subject) || other.subject == subject));
}


@override
int get hashCode {
    return Object.hash(runtimeType,kind,subject);
}

@override
String toString() {
    return 'ImportNote(kind: $kind, subject: $subject)';
}


}

/// @nodoc
abstract mixin class _$ImportNoteCopyWith<$Res> implements $ImportNoteCopyWith<$Res> {
  factory _$ImportNoteCopyWith(_ImportNote value, $Res Function(_ImportNote) _then) = __$ImportNoteCopyWithImpl;
@override @useResult
$Res call({
 ImportNoteKind kind, String subject
});




}
/// @nodoc
class __$ImportNoteCopyWithImpl<$Res>
    implements _$ImportNoteCopyWith<$Res> {
  __$ImportNoteCopyWithImpl(this._self, this._then);

  final _ImportNote _self;
  final $Res Function(_ImportNote) _then;

/// Create a copy of ImportNote
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? kind = null,Object? subject = null,}) {
  return _then(_ImportNote(
null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as ImportNoteKind,null == subject ? _self.subject : subject // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc
mixin _$CsvTable {

/// Die erste Zeile. Gibt es keine Überschriften, ist es der erste Server.
 List<String> get titles; Map<CsvField, int> get columns;
/// Create a copy of CsvTable
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CsvTableCopyWith<CsvTable> get copyWith => _$CsvTableCopyWithImpl<CsvTable>(this as CsvTable, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as CsvTable;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CsvTable&&const DeepCollectionEquality().equals(other.titles, _this.titles)&&const DeepCollectionEquality().equals(other.columns, _this.columns));
}


@override
int get hashCode {
  final _this = this as CsvTable;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.titles),const DeepCollectionEquality().hash(_this.columns));
}

@override
String toString() {
  final _this = this as CsvTable;
  return 'CsvTable(titles: ${_this.titles}, columns: ${_this.columns})';
}


}

/// @nodoc
abstract mixin class $CsvTableCopyWith<$Res>  {
  factory $CsvTableCopyWith(CsvTable value, $Res Function(CsvTable) _then) = _$CsvTableCopyWithImpl;
@useResult
$Res call({
 List<String> titles, Map<CsvField, int> columns
});




}
/// @nodoc
class _$CsvTableCopyWithImpl<$Res>
    implements $CsvTableCopyWith<$Res> {
  _$CsvTableCopyWithImpl(this._self, this._then);

  final CsvTable _self;
  final $Res Function(CsvTable) _then;

/// Create a copy of CsvTable
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? titles = null,Object? columns = null,}) {
  return _then(CsvTable(
titles: null == titles ? _self.titles : titles // ignore: cast_nullable_to_non_nullable
as List<String>,columns: null == columns ? _self.columns : columns // ignore: cast_nullable_to_non_nullable
as Map<CsvField, int>,
  ));
}

}


/// Adds pattern-matching-related methods to [CsvTable].
extension CsvTablePatterns on CsvTable {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CsvTable value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CsvTable() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CsvTable value)  $default,){
final _that = this;
switch (_that) {
case _CsvTable():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CsvTable value)?  $default,){
final _that = this;
switch (_that) {
case _CsvTable() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<String> titles,  Map<CsvField, int> columns)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CsvTable() when $default != null:
return $default(_that.titles,_that.columns);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<String> titles,  Map<CsvField, int> columns)  $default,) {final _that = this;
switch (_that) {
case _CsvTable():
return $default(_that.titles,_that.columns);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<String> titles,  Map<CsvField, int> columns)?  $default,) {final _that = this;
switch (_that) {
case _CsvTable() when $default != null:
return $default(_that.titles,_that.columns);case _:
  return null;

}
}

}

/// @nodoc


class _CsvTable implements CsvTable {
  const _CsvTable({required  List<String> titles, required  Map<CsvField, int> columns}): _titles = titles,_columns = columns;
  

/// Die erste Zeile. Gibt es keine Überschriften, ist es der erste Server.
 final  List<String> _titles;
/// Die erste Zeile. Gibt es keine Überschriften, ist es der erste Server.
@override List<String> get titles {
  if (_titles is EqualUnmodifiableListView) return _titles;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_titles);
}

 final  Map<CsvField, int> _columns;
@override Map<CsvField, int> get columns {
  if (_columns is EqualUnmodifiableMapView) return _columns;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_columns);
}


/// Create a copy of CsvTable
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CsvTableCopyWith<_CsvTable> get copyWith => __$CsvTableCopyWithImpl<_CsvTable>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CsvTable&&const DeepCollectionEquality().equals(other.titles, _titles)&&const DeepCollectionEquality().equals(other.columns, _columns));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_titles),const DeepCollectionEquality().hash(_columns));
}

@override
String toString() {
    return 'CsvTable(titles: $titles, columns: $columns)';
}


}

/// @nodoc
abstract mixin class _$CsvTableCopyWith<$Res> implements $CsvTableCopyWith<$Res> {
  factory _$CsvTableCopyWith(_CsvTable value, $Res Function(_CsvTable) _then) = __$CsvTableCopyWithImpl;
@override @useResult
$Res call({
 List<String> titles, Map<CsvField, int> columns
});




}
/// @nodoc
class __$CsvTableCopyWithImpl<$Res>
    implements _$CsvTableCopyWith<$Res> {
  __$CsvTableCopyWithImpl(this._self, this._then);

  final _CsvTable _self;
  final $Res Function(_CsvTable) _then;

/// Create a copy of CsvTable
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? titles = null,Object? columns = null,}) {
  return _then(_CsvTable(
titles: null == titles ? _self._titles : titles // ignore: cast_nullable_to_non_nullable
as List<String>,columns: null == columns ? _self._columns : columns // ignore: cast_nullable_to_non_nullable
as Map<CsvField, int>,
  ));
}


}

/// @nodoc
mixin _$ImportResult {

 List<ImportedServer> get servers; List<HostKey> get hostKeys;/// Schlüssel, die zu keinem Server gehören.
 List<SshKey> get looseKeys; List<ImportNote> get notes;/// Es gibt einen verschlüsselten Tresor mit Passwörtern, noch ungeöffnet.
 bool get vaultLocked;/// Nur bei Tabellen.
 CsvTable? get table;
/// Create a copy of ImportResult
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ImportResultCopyWith<ImportResult> get copyWith => _$ImportResultCopyWithImpl<ImportResult>(this as ImportResult, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ImportResult;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ImportResult&&const DeepCollectionEquality().equals(other.servers, _this.servers)&&const DeepCollectionEquality().equals(other.hostKeys, _this.hostKeys)&&const DeepCollectionEquality().equals(other.looseKeys, _this.looseKeys)&&const DeepCollectionEquality().equals(other.notes, _this.notes)&&(identical(other.vaultLocked, _this.vaultLocked) || other.vaultLocked == _this.vaultLocked)&&(identical(other.table, _this.table) || other.table == _this.table));
}


@override
int get hashCode {
  final _this = this as ImportResult;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.servers),const DeepCollectionEquality().hash(_this.hostKeys),const DeepCollectionEquality().hash(_this.looseKeys),const DeepCollectionEquality().hash(_this.notes),_this.vaultLocked,_this.table);
}

@override
String toString() {
  final _this = this as ImportResult;
  return 'ImportResult(servers: ${_this.servers}, hostKeys: ${_this.hostKeys}, looseKeys: ${_this.looseKeys}, notes: ${_this.notes}, vaultLocked: ${_this.vaultLocked}, table: ${_this.table})';
}


}

/// @nodoc
abstract mixin class $ImportResultCopyWith<$Res>  {
  factory $ImportResultCopyWith(ImportResult value, $Res Function(ImportResult) _then) = _$ImportResultCopyWithImpl;
@useResult
$Res call({
 List<ImportedServer> servers, List<HostKey> hostKeys, List<SshKey> looseKeys, List<ImportNote> notes, bool vaultLocked, CsvTable? table
});


$CsvTableCopyWith<$Res>? get table;

}
/// @nodoc
class _$ImportResultCopyWithImpl<$Res>
    implements $ImportResultCopyWith<$Res> {
  _$ImportResultCopyWithImpl(this._self, this._then);

  final ImportResult _self;
  final $Res Function(ImportResult) _then;

/// Create a copy of ImportResult
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? servers = null,Object? hostKeys = null,Object? looseKeys = null,Object? notes = null,Object? vaultLocked = null,Object? table = freezed,}) {
  return _then(ImportResult(
servers: null == servers ? _self.servers : servers // ignore: cast_nullable_to_non_nullable
as List<ImportedServer>,hostKeys: null == hostKeys ? _self.hostKeys : hostKeys // ignore: cast_nullable_to_non_nullable
as List<HostKey>,looseKeys: null == looseKeys ? _self.looseKeys : looseKeys // ignore: cast_nullable_to_non_nullable
as List<SshKey>,notes: null == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as List<ImportNote>,vaultLocked: null == vaultLocked ? _self.vaultLocked : vaultLocked // ignore: cast_nullable_to_non_nullable
as bool,table: freezed == table ? _self.table : table // ignore: cast_nullable_to_non_nullable
as CsvTable?,
  ));
}
/// Create a copy of ImportResult
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CsvTableCopyWith<$Res>? get table {
    if (_self.table == null) {
    return null;
  }

  return $CsvTableCopyWith<$Res>(_self.table!, (value) {
    return _then(_self.copyWith(table: value));
  });
}
}


/// Adds pattern-matching-related methods to [ImportResult].
extension ImportResultPatterns on ImportResult {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ImportResult value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ImportResult() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ImportResult value)  $default,){
final _that = this;
switch (_that) {
case _ImportResult():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ImportResult value)?  $default,){
final _that = this;
switch (_that) {
case _ImportResult() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<ImportedServer> servers,  List<HostKey> hostKeys,  List<SshKey> looseKeys,  List<ImportNote> notes,  bool vaultLocked,  CsvTable? table)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ImportResult() when $default != null:
return $default(_that.servers,_that.hostKeys,_that.looseKeys,_that.notes,_that.vaultLocked,_that.table);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<ImportedServer> servers,  List<HostKey> hostKeys,  List<SshKey> looseKeys,  List<ImportNote> notes,  bool vaultLocked,  CsvTable? table)  $default,) {final _that = this;
switch (_that) {
case _ImportResult():
return $default(_that.servers,_that.hostKeys,_that.looseKeys,_that.notes,_that.vaultLocked,_that.table);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<ImportedServer> servers,  List<HostKey> hostKeys,  List<SshKey> looseKeys,  List<ImportNote> notes,  bool vaultLocked,  CsvTable? table)?  $default,) {final _that = this;
switch (_that) {
case _ImportResult() when $default != null:
return $default(_that.servers,_that.hostKeys,_that.looseKeys,_that.notes,_that.vaultLocked,_that.table);case _:
  return null;

}
}

}

/// @nodoc


class _ImportResult implements ImportResult {
  const _ImportResult({ List<ImportedServer> servers = const [],  List<HostKey> hostKeys = const [],  List<SshKey> looseKeys = const [],  List<ImportNote> notes = const [], this.vaultLocked = false, this.table}): _servers = servers,_hostKeys = hostKeys,_looseKeys = looseKeys,_notes = notes;
  

 final  List<ImportedServer> _servers;
@override@JsonKey() List<ImportedServer> get servers {
  if (_servers is EqualUnmodifiableListView) return _servers;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_servers);
}

 final  List<HostKey> _hostKeys;
@override@JsonKey() List<HostKey> get hostKeys {
  if (_hostKeys is EqualUnmodifiableListView) return _hostKeys;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_hostKeys);
}

/// Schlüssel, die zu keinem Server gehören.
 final  List<SshKey> _looseKeys;
/// Schlüssel, die zu keinem Server gehören.
@override@JsonKey() List<SshKey> get looseKeys {
  if (_looseKeys is EqualUnmodifiableListView) return _looseKeys;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_looseKeys);
}

 final  List<ImportNote> _notes;
@override@JsonKey() List<ImportNote> get notes {
  if (_notes is EqualUnmodifiableListView) return _notes;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_notes);
}

/// Es gibt einen verschlüsselten Tresor mit Passwörtern, noch ungeöffnet.
@override@JsonKey() final  bool vaultLocked;
/// Nur bei Tabellen.
@override final  CsvTable? table;

/// Create a copy of ImportResult
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ImportResultCopyWith<_ImportResult> get copyWith => __$ImportResultCopyWithImpl<_ImportResult>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ImportResult&&const DeepCollectionEquality().equals(other.servers, _servers)&&const DeepCollectionEquality().equals(other.hostKeys, _hostKeys)&&const DeepCollectionEquality().equals(other.looseKeys, _looseKeys)&&const DeepCollectionEquality().equals(other.notes, _notes)&&(identical(other.vaultLocked, vaultLocked) || other.vaultLocked == vaultLocked)&&(identical(other.table, table) || other.table == table));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_servers),const DeepCollectionEquality().hash(_hostKeys),const DeepCollectionEquality().hash(_looseKeys),const DeepCollectionEquality().hash(_notes),vaultLocked,table);
}

@override
String toString() {
    return 'ImportResult(servers: $servers, hostKeys: $hostKeys, looseKeys: $looseKeys, notes: $notes, vaultLocked: $vaultLocked, table: $table)';
}


}

/// @nodoc
abstract mixin class _$ImportResultCopyWith<$Res> implements $ImportResultCopyWith<$Res> {
  factory _$ImportResultCopyWith(_ImportResult value, $Res Function(_ImportResult) _then) = __$ImportResultCopyWithImpl;
@override @useResult
$Res call({
 List<ImportedServer> servers, List<HostKey> hostKeys, List<SshKey> looseKeys, List<ImportNote> notes, bool vaultLocked, CsvTable? table
});


@override $CsvTableCopyWith<$Res>? get table;

}
/// @nodoc
class __$ImportResultCopyWithImpl<$Res>
    implements _$ImportResultCopyWith<$Res> {
  __$ImportResultCopyWithImpl(this._self, this._then);

  final _ImportResult _self;
  final $Res Function(_ImportResult) _then;

/// Create a copy of ImportResult
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? servers = null,Object? hostKeys = null,Object? looseKeys = null,Object? notes = null,Object? vaultLocked = null,Object? table = freezed,}) {
  return _then(_ImportResult(
servers: null == servers ? _self._servers : servers // ignore: cast_nullable_to_non_nullable
as List<ImportedServer>,hostKeys: null == hostKeys ? _self._hostKeys : hostKeys // ignore: cast_nullable_to_non_nullable
as List<HostKey>,looseKeys: null == looseKeys ? _self._looseKeys : looseKeys // ignore: cast_nullable_to_non_nullable
as List<SshKey>,notes: null == notes ? _self._notes : notes // ignore: cast_nullable_to_non_nullable
as List<ImportNote>,vaultLocked: null == vaultLocked ? _self.vaultLocked : vaultLocked // ignore: cast_nullable_to_non_nullable
as bool,table: freezed == table ? _self.table : table // ignore: cast_nullable_to_non_nullable
as CsvTable?,
  ));
}

/// Create a copy of ImportResult
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CsvTableCopyWith<$Res>? get table {
    if (_self.table == null) {
    return null;
  }

  return $CsvTableCopyWith<$Res>(_self.table!, (value) {
    return _then(_self.copyWith(table: value));
  });
}
}

// dart format on
