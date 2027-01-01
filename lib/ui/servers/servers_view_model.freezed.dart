// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'servers_view_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ServerCardData {

 Server get server; List<SessionTab> get tabs;
/// Create a copy of ServerCardData
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ServerCardDataCopyWith<ServerCardData> get copyWith => _$ServerCardDataCopyWithImpl<ServerCardData>(this as ServerCardData, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ServerCardData;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ServerCardData&&(identical(other.server, _this.server) || other.server == _this.server)&&const DeepCollectionEquality().equals(other.tabs, _this.tabs));
}


@override
int get hashCode {
  final _this = this as ServerCardData;
  return Object.hash(runtimeType,_this.server,const DeepCollectionEquality().hash(_this.tabs));
}

@override
String toString() {
  final _this = this as ServerCardData;
  return 'ServerCardData(server: ${_this.server}, tabs: ${_this.tabs})';
}


}

/// @nodoc
abstract mixin class $ServerCardDataCopyWith<$Res>  {
  factory $ServerCardDataCopyWith(ServerCardData value, $Res Function(ServerCardData) _then) = _$ServerCardDataCopyWithImpl;
@useResult
$Res call({
 Server server, List<SessionTab> tabs
});


$ServerCopyWith<$Res> get server;

}
/// @nodoc
class _$ServerCardDataCopyWithImpl<$Res>
    implements $ServerCardDataCopyWith<$Res> {
  _$ServerCardDataCopyWithImpl(this._self, this._then);

  final ServerCardData _self;
  final $Res Function(ServerCardData) _then;

/// Create a copy of ServerCardData
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? server = null,Object? tabs = null,}) {
  return _then(ServerCardData(
server: null == server ? _self.server : server // ignore: cast_nullable_to_non_nullable
as Server,tabs: null == tabs ? _self.tabs : tabs // ignore: cast_nullable_to_non_nullable
as List<SessionTab>,
  ));
}
/// Create a copy of ServerCardData
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ServerCopyWith<$Res> get server {
  
  return $ServerCopyWith<$Res>(_self.server, (value) {
    return _then(_self.copyWith(server: value));
  });
}
}


/// Adds pattern-matching-related methods to [ServerCardData].
extension ServerCardDataPatterns on ServerCardData {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ServerCardData value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ServerCardData() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ServerCardData value)  $default,){
final _that = this;
switch (_that) {
case _ServerCardData():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ServerCardData value)?  $default,){
final _that = this;
switch (_that) {
case _ServerCardData() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Server server,  List<SessionTab> tabs)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ServerCardData() when $default != null:
return $default(_that.server,_that.tabs);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Server server,  List<SessionTab> tabs)  $default,) {final _that = this;
switch (_that) {
case _ServerCardData():
return $default(_that.server,_that.tabs);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Server server,  List<SessionTab> tabs)?  $default,) {final _that = this;
switch (_that) {
case _ServerCardData() when $default != null:
return $default(_that.server,_that.tabs);case _:
  return null;

}
}

}

/// @nodoc


class _ServerCardData extends ServerCardData {
  const _ServerCardData({required this.server,  List<SessionTab> tabs = const []}): _tabs = tabs,super._();
  

@override final  Server server;
 final  List<SessionTab> _tabs;
@override@JsonKey() List<SessionTab> get tabs {
  if (_tabs is EqualUnmodifiableListView) return _tabs;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_tabs);
}


/// Create a copy of ServerCardData
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ServerCardDataCopyWith<_ServerCardData> get copyWith => __$ServerCardDataCopyWithImpl<_ServerCardData>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ServerCardData&&(identical(other.server, server) || other.server == server)&&const DeepCollectionEquality().equals(other.tabs, _tabs));
}


@override
int get hashCode {
    return Object.hash(runtimeType,server,const DeepCollectionEquality().hash(_tabs));
}

@override
String toString() {
    return 'ServerCardData(server: $server, tabs: $tabs)';
}


}

/// @nodoc
abstract mixin class _$ServerCardDataCopyWith<$Res> implements $ServerCardDataCopyWith<$Res> {
  factory _$ServerCardDataCopyWith(_ServerCardData value, $Res Function(_ServerCardData) _then) = __$ServerCardDataCopyWithImpl;
@override @useResult
$Res call({
 Server server, List<SessionTab> tabs
});


@override $ServerCopyWith<$Res> get server;

}
/// @nodoc
class __$ServerCardDataCopyWithImpl<$Res>
    implements _$ServerCardDataCopyWith<$Res> {
  __$ServerCardDataCopyWithImpl(this._self, this._then);

  final _ServerCardData _self;
  final $Res Function(_ServerCardData) _then;

/// Create a copy of ServerCardData
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? server = null,Object? tabs = null,}) {
  return _then(_ServerCardData(
server: null == server ? _self.server : server // ignore: cast_nullable_to_non_nullable
as Server,tabs: null == tabs ? _self._tabs : tabs // ignore: cast_nullable_to_non_nullable
as List<SessionTab>,
  ));
}

/// Create a copy of ServerCardData
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ServerCopyWith<$Res> get server {
  
  return $ServerCopyWith<$Res>(_self.server, (value) {
    return _then(_self.copyWith(server: value));
  });
}
}

/// @nodoc
mixin _$ServerSection {

 String? get group; List<ServerCardData> get cards;
/// Create a copy of ServerSection
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ServerSectionCopyWith<ServerSection> get copyWith => _$ServerSectionCopyWithImpl<ServerSection>(this as ServerSection, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ServerSection;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ServerSection&&(identical(other.group, _this.group) || other.group == _this.group)&&const DeepCollectionEquality().equals(other.cards, _this.cards));
}


@override
int get hashCode {
  final _this = this as ServerSection;
  return Object.hash(runtimeType,_this.group,const DeepCollectionEquality().hash(_this.cards));
}

@override
String toString() {
  final _this = this as ServerSection;
  return 'ServerSection(group: ${_this.group}, cards: ${_this.cards})';
}


}

/// @nodoc
abstract mixin class $ServerSectionCopyWith<$Res>  {
  factory $ServerSectionCopyWith(ServerSection value, $Res Function(ServerSection) _then) = _$ServerSectionCopyWithImpl;
@useResult
$Res call({
 String? group, List<ServerCardData> cards
});




}
/// @nodoc
class _$ServerSectionCopyWithImpl<$Res>
    implements $ServerSectionCopyWith<$Res> {
  _$ServerSectionCopyWithImpl(this._self, this._then);

  final ServerSection _self;
  final $Res Function(ServerSection) _then;

/// Create a copy of ServerSection
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? group = freezed,Object? cards = null,}) {
  return _then(ServerSection(
group: freezed == group ? _self.group : group // ignore: cast_nullable_to_non_nullable
as String?,cards: null == cards ? _self.cards : cards // ignore: cast_nullable_to_non_nullable
as List<ServerCardData>,
  ));
}

}


/// Adds pattern-matching-related methods to [ServerSection].
extension ServerSectionPatterns on ServerSection {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ServerSection value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ServerSection() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ServerSection value)  $default,){
final _that = this;
switch (_that) {
case _ServerSection():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ServerSection value)?  $default,){
final _that = this;
switch (_that) {
case _ServerSection() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? group,  List<ServerCardData> cards)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ServerSection() when $default != null:
return $default(_that.group,_that.cards);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? group,  List<ServerCardData> cards)  $default,) {final _that = this;
switch (_that) {
case _ServerSection():
return $default(_that.group,_that.cards);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? group,  List<ServerCardData> cards)?  $default,) {final _that = this;
switch (_that) {
case _ServerSection() when $default != null:
return $default(_that.group,_that.cards);case _:
  return null;

}
}

}

/// @nodoc


class _ServerSection implements ServerSection {
  const _ServerSection({required this.group, required  List<ServerCardData> cards}): _cards = cards;
  

@override final  String? group;
 final  List<ServerCardData> _cards;
@override List<ServerCardData> get cards {
  if (_cards is EqualUnmodifiableListView) return _cards;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_cards);
}


/// Create a copy of ServerSection
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ServerSectionCopyWith<_ServerSection> get copyWith => __$ServerSectionCopyWithImpl<_ServerSection>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ServerSection&&(identical(other.group, group) || other.group == group)&&const DeepCollectionEquality().equals(other.cards, _cards));
}


@override
int get hashCode {
    return Object.hash(runtimeType,group,const DeepCollectionEquality().hash(_cards));
}

@override
String toString() {
    return 'ServerSection(group: $group, cards: $cards)';
}


}

/// @nodoc
abstract mixin class _$ServerSectionCopyWith<$Res> implements $ServerSectionCopyWith<$Res> {
  factory _$ServerSectionCopyWith(_ServerSection value, $Res Function(_ServerSection) _then) = __$ServerSectionCopyWithImpl;
@override @useResult
$Res call({
 String? group, List<ServerCardData> cards
});




}
/// @nodoc
class __$ServerSectionCopyWithImpl<$Res>
    implements _$ServerSectionCopyWith<$Res> {
  __$ServerSectionCopyWithImpl(this._self, this._then);

  final _ServerSection _self;
  final $Res Function(_ServerSection) _then;

/// Create a copy of ServerSection
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? group = freezed,Object? cards = null,}) {
  return _then(_ServerSection(
group: freezed == group ? _self.group : group // ignore: cast_nullable_to_non_nullable
as String?,cards: null == cards ? _self._cards : cards // ignore: cast_nullable_to_non_nullable
as List<ServerCardData>,
  ));
}


}

// dart format on
