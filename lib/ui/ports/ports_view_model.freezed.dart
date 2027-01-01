// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'ports_view_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$PortStatus {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is PortStatus);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'PortStatus()';
}


}

/// @nodoc
class $PortStatusCopyWith<$Res>  {
$PortStatusCopyWith(PortStatus _, $Res Function(PortStatus) __);
}


/// Adds pattern-matching-related methods to [PortStatus].
extension PortStatusPatterns on PortStatus {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( PortIdle value)?  idle,TResult Function( PortOpen value)?  open,TResult Function( PortFailed value)?  failed,required TResult orElse(),}){
final _that = this;
switch (_that) {
case PortIdle() when idle != null:
return idle(_that);case PortOpen() when open != null:
return open(_that);case PortFailed() when failed != null:
return failed(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( PortIdle value)  idle,required TResult Function( PortOpen value)  open,required TResult Function( PortFailed value)  failed,}){
final _that = this;
switch (_that) {
case PortIdle():
return idle(_that);case PortOpen():
return open(_that);case PortFailed():
return failed(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( PortIdle value)?  idle,TResult? Function( PortOpen value)?  open,TResult? Function( PortFailed value)?  failed,}){
final _that = this;
switch (_that) {
case PortIdle() when idle != null:
return idle(_that);case PortOpen() when open != null:
return open(_that);case PortFailed() when failed != null:
return failed(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  idle,TResult Function( PortFailure? lastFailure)?  open,TResult Function( PortFailure failure)?  failed,required TResult orElse(),}) {final _that = this;
switch (_that) {
case PortIdle() when idle != null:
return idle();case PortOpen() when open != null:
return open(_that.lastFailure);case PortFailed() when failed != null:
return failed(_that.failure);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  idle,required TResult Function( PortFailure? lastFailure)  open,required TResult Function( PortFailure failure)  failed,}) {final _that = this;
switch (_that) {
case PortIdle():
return idle();case PortOpen():
return open(_that.lastFailure);case PortFailed():
return failed(_that.failure);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  idle,TResult? Function( PortFailure? lastFailure)?  open,TResult? Function( PortFailure failure)?  failed,}) {final _that = this;
switch (_that) {
case PortIdle() when idle != null:
return idle();case PortOpen() when open != null:
return open(_that.lastFailure);case PortFailed() when failed != null:
return failed(_that.failure);case _:
  return null;

}
}

}

/// @nodoc


class PortIdle implements PortStatus {
  const PortIdle();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is PortIdle);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'PortStatus.idle()';
}


}




/// @nodoc


class PortOpen implements PortStatus {
  const PortOpen({this.lastFailure});
  

 final  PortFailure? lastFailure;

/// Create a copy of PortStatus
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PortOpenCopyWith<PortOpen> get copyWith => _$PortOpenCopyWithImpl<PortOpen>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is PortOpen&&(identical(other.lastFailure, lastFailure) || other.lastFailure == lastFailure));
}


@override
int get hashCode {
    return Object.hash(runtimeType,lastFailure);
}

@override
String toString() {
    return 'PortStatus.open(lastFailure: $lastFailure)';
}


}

/// @nodoc
abstract mixin class $PortOpenCopyWith<$Res> implements $PortStatusCopyWith<$Res> {
  factory $PortOpenCopyWith(PortOpen value, $Res Function(PortOpen) _then) = _$PortOpenCopyWithImpl;
@useResult
$Res call({
 PortFailure? lastFailure
});




}
/// @nodoc
class _$PortOpenCopyWithImpl<$Res>
    implements $PortOpenCopyWith<$Res> {
  _$PortOpenCopyWithImpl(this._self, this._then);

  final PortOpen _self;
  final $Res Function(PortOpen) _then;

/// Create a copy of PortStatus
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? lastFailure = freezed,}) {
  return _then(PortOpen(
lastFailure: freezed == lastFailure ? _self.lastFailure : lastFailure // ignore: cast_nullable_to_non_nullable
as PortFailure?,
  ));
}


}

/// @nodoc


class PortFailed implements PortStatus {
  const PortFailed(this.failure);
  

 final  PortFailure failure;

/// Create a copy of PortStatus
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PortFailedCopyWith<PortFailed> get copyWith => _$PortFailedCopyWithImpl<PortFailed>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is PortFailed&&(identical(other.failure, failure) || other.failure == failure));
}


@override
int get hashCode {
    return Object.hash(runtimeType,failure);
}

@override
String toString() {
    return 'PortStatus.failed(failure: $failure)';
}


}

/// @nodoc
abstract mixin class $PortFailedCopyWith<$Res> implements $PortStatusCopyWith<$Res> {
  factory $PortFailedCopyWith(PortFailed value, $Res Function(PortFailed) _then) = _$PortFailedCopyWithImpl;
@useResult
$Res call({
 PortFailure failure
});




}
/// @nodoc
class _$PortFailedCopyWithImpl<$Res>
    implements $PortFailedCopyWith<$Res> {
  _$PortFailedCopyWithImpl(this._self, this._then);

  final PortFailed _self;
  final $Res Function(PortFailed) _then;

/// Create a copy of PortStatus
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? failure = null,}) {
  return _then(PortFailed(
null == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as PortFailure,
  ));
}


}

/// @nodoc
mixin _$PortEntry {

 PortRule get rule; PortStatus get status;
/// Create a copy of PortEntry
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PortEntryCopyWith<PortEntry> get copyWith => _$PortEntryCopyWithImpl<PortEntry>(this as PortEntry, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as PortEntry;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PortEntry&&(identical(other.rule, _this.rule) || other.rule == _this.rule)&&(identical(other.status, _this.status) || other.status == _this.status));
}


@override
int get hashCode {
  final _this = this as PortEntry;
  return Object.hash(runtimeType,_this.rule,_this.status);
}

@override
String toString() {
  final _this = this as PortEntry;
  return 'PortEntry(rule: ${_this.rule}, status: ${_this.status})';
}


}

/// @nodoc
abstract mixin class $PortEntryCopyWith<$Res>  {
  factory $PortEntryCopyWith(PortEntry value, $Res Function(PortEntry) _then) = _$PortEntryCopyWithImpl;
@useResult
$Res call({
 PortRule rule, PortStatus status
});


$PortRuleCopyWith<$Res> get rule;$PortStatusCopyWith<$Res> get status;

}
/// @nodoc
class _$PortEntryCopyWithImpl<$Res>
    implements $PortEntryCopyWith<$Res> {
  _$PortEntryCopyWithImpl(this._self, this._then);

  final PortEntry _self;
  final $Res Function(PortEntry) _then;

/// Create a copy of PortEntry
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? rule = null,Object? status = null,}) {
  return _then(PortEntry(
null == rule ? _self.rule : rule // ignore: cast_nullable_to_non_nullable
as PortRule,null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as PortStatus,
  ));
}
/// Create a copy of PortEntry
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PortRuleCopyWith<$Res> get rule {
  
  return $PortRuleCopyWith<$Res>(_self.rule, (value) {
    return _then(_self.copyWith(rule: value));
  });
}/// Create a copy of PortEntry
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PortStatusCopyWith<$Res> get status {
  
  return $PortStatusCopyWith<$Res>(_self.status, (value) {
    return _then(_self.copyWith(status: value));
  });
}
}


/// Adds pattern-matching-related methods to [PortEntry].
extension PortEntryPatterns on PortEntry {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PortEntry value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PortEntry() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PortEntry value)  $default,){
final _that = this;
switch (_that) {
case _PortEntry():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PortEntry value)?  $default,){
final _that = this;
switch (_that) {
case _PortEntry() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( PortRule rule,  PortStatus status)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PortEntry() when $default != null:
return $default(_that.rule,_that.status);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( PortRule rule,  PortStatus status)  $default,) {final _that = this;
switch (_that) {
case _PortEntry():
return $default(_that.rule,_that.status);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( PortRule rule,  PortStatus status)?  $default,) {final _that = this;
switch (_that) {
case _PortEntry() when $default != null:
return $default(_that.rule,_that.status);case _:
  return null;

}
}

}

/// @nodoc


class _PortEntry implements PortEntry {
  const _PortEntry(this.rule, this.status);
  

@override final  PortRule rule;
@override final  PortStatus status;

/// Create a copy of PortEntry
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PortEntryCopyWith<_PortEntry> get copyWith => __$PortEntryCopyWithImpl<_PortEntry>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PortEntry&&(identical(other.rule, rule) || other.rule == rule)&&(identical(other.status, status) || other.status == status));
}


@override
int get hashCode {
    return Object.hash(runtimeType,rule,status);
}

@override
String toString() {
    return 'PortEntry(rule: $rule, status: $status)';
}


}

/// @nodoc
abstract mixin class _$PortEntryCopyWith<$Res> implements $PortEntryCopyWith<$Res> {
  factory _$PortEntryCopyWith(_PortEntry value, $Res Function(_PortEntry) _then) = __$PortEntryCopyWithImpl;
@override @useResult
$Res call({
 PortRule rule, PortStatus status
});


@override $PortRuleCopyWith<$Res> get rule;@override $PortStatusCopyWith<$Res> get status;

}
/// @nodoc
class __$PortEntryCopyWithImpl<$Res>
    implements _$PortEntryCopyWith<$Res> {
  __$PortEntryCopyWithImpl(this._self, this._then);

  final _PortEntry _self;
  final $Res Function(_PortEntry) _then;

/// Create a copy of PortEntry
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? rule = null,Object? status = null,}) {
  return _then(_PortEntry(
null == rule ? _self.rule : rule // ignore: cast_nullable_to_non_nullable
as PortRule,null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as PortStatus,
  ));
}

/// Create a copy of PortEntry
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PortRuleCopyWith<$Res> get rule {
  
  return $PortRuleCopyWith<$Res>(_self.rule, (value) {
    return _then(_self.copyWith(rule: value));
  });
}/// Create a copy of PortEntry
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PortStatusCopyWith<$Res> get status {
  
  return $PortStatusCopyWith<$Res>(_self.status, (value) {
    return _then(_self.copyWith(status: value));
  });
}
}

// dart format on
