// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'command.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Command {

 String get id; String get title;/// Darf Platzhalter wie `{{container}}` enthalten.
 String get text; String get hint;/// Ändert oder löscht etwas, die App fragt vor dem Ausführen nach.
 bool get changes;/// Gehört ins Terminal des Macs, nicht auf den Server.
 bool get forMac;
/// Create a copy of Command
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CommandCopyWith<Command> get copyWith => _$CommandCopyWithImpl<Command>(this as Command, _$identity);

  /// Serializes this Command to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as Command;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Command&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.text, _this.text) || other.text == _this.text)&&(identical(other.hint, _this.hint) || other.hint == _this.hint)&&(identical(other.changes, _this.changes) || other.changes == _this.changes)&&(identical(other.forMac, _this.forMac) || other.forMac == _this.forMac));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as Command;
  return Object.hash(runtimeType,_this.id,_this.title,_this.text,_this.hint,_this.changes,_this.forMac);
}

@override
String toString() {
  final _this = this as Command;
  return 'Command(id: ${_this.id}, title: ${_this.title}, text: ${_this.text}, hint: ${_this.hint}, changes: ${_this.changes}, forMac: ${_this.forMac})';
}


}

/// @nodoc
abstract mixin class $CommandCopyWith<$Res>  {
  factory $CommandCopyWith(Command value, $Res Function(Command) _then) = _$CommandCopyWithImpl;
@useResult
$Res call({
 String id, String title, String text, String hint, bool changes, bool forMac
});




}
/// @nodoc
class _$CommandCopyWithImpl<$Res>
    implements $CommandCopyWith<$Res> {
  _$CommandCopyWithImpl(this._self, this._then);

  final Command _self;
  final $Res Function(Command) _then;

/// Create a copy of Command
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? title = null,Object? text = null,Object? hint = null,Object? changes = null,Object? forMac = null,}) {
  return _then(Command(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,text: null == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as String,hint: null == hint ? _self.hint : hint // ignore: cast_nullable_to_non_nullable
as String,changes: null == changes ? _self.changes : changes // ignore: cast_nullable_to_non_nullable
as bool,forMac: null == forMac ? _self.forMac : forMac // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [Command].
extension CommandPatterns on Command {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Command value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Command() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Command value)  $default,){
final _that = this;
switch (_that) {
case _Command():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Command value)?  $default,){
final _that = this;
switch (_that) {
case _Command() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String title,  String text,  String hint,  bool changes,  bool forMac)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Command() when $default != null:
return $default(_that.id,_that.title,_that.text,_that.hint,_that.changes,_that.forMac);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String title,  String text,  String hint,  bool changes,  bool forMac)  $default,) {final _that = this;
switch (_that) {
case _Command():
return $default(_that.id,_that.title,_that.text,_that.hint,_that.changes,_that.forMac);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String title,  String text,  String hint,  bool changes,  bool forMac)?  $default,) {final _that = this;
switch (_that) {
case _Command() when $default != null:
return $default(_that.id,_that.title,_that.text,_that.hint,_that.changes,_that.forMac);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Command implements Command {
  const _Command({required this.id, required this.title, required this.text, this.hint = '', this.changes = false, this.forMac = false});
  factory _Command.fromJson(Map<String, dynamic> json) => _$CommandFromJson(json);

@override final  String id;
@override final  String title;
/// Darf Platzhalter wie `{{container}}` enthalten.
@override final  String text;
@override@JsonKey() final  String hint;
/// Ändert oder löscht etwas, die App fragt vor dem Ausführen nach.
@override@JsonKey() final  bool changes;
/// Gehört ins Terminal des Macs, nicht auf den Server.
@override@JsonKey() final  bool forMac;

/// Create a copy of Command
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CommandCopyWith<_Command> get copyWith => __$CommandCopyWithImpl<_Command>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CommandToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Command&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.text, text) || other.text == text)&&(identical(other.hint, hint) || other.hint == hint)&&(identical(other.changes, changes) || other.changes == changes)&&(identical(other.forMac, forMac) || other.forMac == forMac));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,title,text,hint,changes,forMac);
}

@override
String toString() {
    return 'Command(id: $id, title: $title, text: $text, hint: $hint, changes: $changes, forMac: $forMac)';
}


}

/// @nodoc
abstract mixin class _$CommandCopyWith<$Res> implements $CommandCopyWith<$Res> {
  factory _$CommandCopyWith(_Command value, $Res Function(_Command) _then) = __$CommandCopyWithImpl;
@override @useResult
$Res call({
 String id, String title, String text, String hint, bool changes, bool forMac
});




}
/// @nodoc
class __$CommandCopyWithImpl<$Res>
    implements _$CommandCopyWith<$Res> {
  __$CommandCopyWithImpl(this._self, this._then);

  final _Command _self;
  final $Res Function(_Command) _then;

/// Create a copy of Command
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? title = null,Object? text = null,Object? hint = null,Object? changes = null,Object? forMac = null,}) {
  return _then(_Command(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,text: null == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as String,hint: null == hint ? _self.hint : hint // ignore: cast_nullable_to_non_nullable
as String,changes: null == changes ? _self.changes : changes // ignore: cast_nullable_to_non_nullable
as bool,forMac: null == forMac ? _self.forMac : forMac // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc
mixin _$CommandPack {

 String get id; String get title; List<Command> get commands;
/// Create a copy of CommandPack
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CommandPackCopyWith<CommandPack> get copyWith => _$CommandPackCopyWithImpl<CommandPack>(this as CommandPack, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as CommandPack;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CommandPack&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.title, _this.title) || other.title == _this.title)&&const DeepCollectionEquality().equals(other.commands, _this.commands));
}


@override
int get hashCode {
  final _this = this as CommandPack;
  return Object.hash(runtimeType,_this.id,_this.title,const DeepCollectionEquality().hash(_this.commands));
}

@override
String toString() {
  final _this = this as CommandPack;
  return 'CommandPack(id: ${_this.id}, title: ${_this.title}, commands: ${_this.commands})';
}


}

/// @nodoc
abstract mixin class $CommandPackCopyWith<$Res>  {
  factory $CommandPackCopyWith(CommandPack value, $Res Function(CommandPack) _then) = _$CommandPackCopyWithImpl;
@useResult
$Res call({
 String id, String title, List<Command> commands
});




}
/// @nodoc
class _$CommandPackCopyWithImpl<$Res>
    implements $CommandPackCopyWith<$Res> {
  _$CommandPackCopyWithImpl(this._self, this._then);

  final CommandPack _self;
  final $Res Function(CommandPack) _then;

/// Create a copy of CommandPack
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? title = null,Object? commands = null,}) {
  return _then(CommandPack(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,commands: null == commands ? _self.commands : commands // ignore: cast_nullable_to_non_nullable
as List<Command>,
  ));
}

}


/// Adds pattern-matching-related methods to [CommandPack].
extension CommandPackPatterns on CommandPack {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CommandPack value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CommandPack() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CommandPack value)  $default,){
final _that = this;
switch (_that) {
case _CommandPack():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CommandPack value)?  $default,){
final _that = this;
switch (_that) {
case _CommandPack() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String title,  List<Command> commands)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CommandPack() when $default != null:
return $default(_that.id,_that.title,_that.commands);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String title,  List<Command> commands)  $default,) {final _that = this;
switch (_that) {
case _CommandPack():
return $default(_that.id,_that.title,_that.commands);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String title,  List<Command> commands)?  $default,) {final _that = this;
switch (_that) {
case _CommandPack() when $default != null:
return $default(_that.id,_that.title,_that.commands);case _:
  return null;

}
}

}

/// @nodoc


class _CommandPack implements CommandPack {
  const _CommandPack({required this.id, required this.title, required  List<Command> commands}): _commands = commands;
  

@override final  String id;
@override final  String title;
 final  List<Command> _commands;
@override List<Command> get commands {
  if (_commands is EqualUnmodifiableListView) return _commands;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_commands);
}


/// Create a copy of CommandPack
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CommandPackCopyWith<_CommandPack> get copyWith => __$CommandPackCopyWithImpl<_CommandPack>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CommandPack&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&const DeepCollectionEquality().equals(other.commands, _commands));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,title,const DeepCollectionEquality().hash(_commands));
}

@override
String toString() {
    return 'CommandPack(id: $id, title: $title, commands: $commands)';
}


}

/// @nodoc
abstract mixin class _$CommandPackCopyWith<$Res> implements $CommandPackCopyWith<$Res> {
  factory _$CommandPackCopyWith(_CommandPack value, $Res Function(_CommandPack) _then) = __$CommandPackCopyWithImpl;
@override @useResult
$Res call({
 String id, String title, List<Command> commands
});




}
/// @nodoc
class __$CommandPackCopyWithImpl<$Res>
    implements _$CommandPackCopyWith<$Res> {
  __$CommandPackCopyWithImpl(this._self, this._then);

  final _CommandPack _self;
  final $Res Function(_CommandPack) _then;

/// Create a copy of CommandPack
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? title = null,Object? commands = null,}) {
  return _then(_CommandPack(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,commands: null == commands ? _self._commands : commands // ignore: cast_nullable_to_non_nullable
as List<Command>,
  ));
}


}

// dart format on
