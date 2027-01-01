// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'sync_view_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$PlaceStatus {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is PlaceStatus);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'PlaceStatus()';
}


}

/// @nodoc
class $PlaceStatusCopyWith<$Res>  {
$PlaceStatusCopyWith(PlaceStatus _, $Res Function(PlaceStatus) __);
}


/// Adds pattern-matching-related methods to [PlaceStatus].
extension PlaceStatusPatterns on PlaceStatus {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( PlaceWaiting value)?  waiting,TResult Function( PlaceRunning value)?  running,TResult Function( PlaceDone value)?  done,TResult Function( PlaceFailed value)?  failed,required TResult orElse(),}){
final _that = this;
switch (_that) {
case PlaceWaiting() when waiting != null:
return waiting(_that);case PlaceRunning() when running != null:
return running(_that);case PlaceDone() when done != null:
return done(_that);case PlaceFailed() when failed != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( PlaceWaiting value)  waiting,required TResult Function( PlaceRunning value)  running,required TResult Function( PlaceDone value)  done,required TResult Function( PlaceFailed value)  failed,}){
final _that = this;
switch (_that) {
case PlaceWaiting():
return waiting(_that);case PlaceRunning():
return running(_that);case PlaceDone():
return done(_that);case PlaceFailed():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( PlaceWaiting value)?  waiting,TResult? Function( PlaceRunning value)?  running,TResult? Function( PlaceDone value)?  done,TResult? Function( PlaceFailed value)?  failed,}){
final _that = this;
switch (_that) {
case PlaceWaiting() when waiting != null:
return waiting(_that);case PlaceRunning() when running != null:
return running(_that);case PlaceDone() when done != null:
return done(_that);case PlaceFailed() when failed != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  waiting,TResult Function()?  running,TResult Function( DateTime at)?  done,TResult Function( SyncProblem problem,  String detail,  HostKey? hostKey)?  failed,required TResult orElse(),}) {final _that = this;
switch (_that) {
case PlaceWaiting() when waiting != null:
return waiting();case PlaceRunning() when running != null:
return running();case PlaceDone() when done != null:
return done(_that.at);case PlaceFailed() when failed != null:
return failed(_that.problem,_that.detail,_that.hostKey);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  waiting,required TResult Function()  running,required TResult Function( DateTime at)  done,required TResult Function( SyncProblem problem,  String detail,  HostKey? hostKey)  failed,}) {final _that = this;
switch (_that) {
case PlaceWaiting():
return waiting();case PlaceRunning():
return running();case PlaceDone():
return done(_that.at);case PlaceFailed():
return failed(_that.problem,_that.detail,_that.hostKey);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  waiting,TResult? Function()?  running,TResult? Function( DateTime at)?  done,TResult? Function( SyncProblem problem,  String detail,  HostKey? hostKey)?  failed,}) {final _that = this;
switch (_that) {
case PlaceWaiting() when waiting != null:
return waiting();case PlaceRunning() when running != null:
return running();case PlaceDone() when done != null:
return done(_that.at);case PlaceFailed() when failed != null:
return failed(_that.problem,_that.detail,_that.hostKey);case _:
  return null;

}
}

}

/// @nodoc


class PlaceWaiting implements PlaceStatus {
  const PlaceWaiting();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is PlaceWaiting);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'PlaceStatus.waiting()';
}


}




/// @nodoc


class PlaceRunning implements PlaceStatus {
  const PlaceRunning();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is PlaceRunning);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'PlaceStatus.running()';
}


}




/// @nodoc


class PlaceDone implements PlaceStatus {
  const PlaceDone(this.at);
  

 final  DateTime at;

/// Create a copy of PlaceStatus
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PlaceDoneCopyWith<PlaceDone> get copyWith => _$PlaceDoneCopyWithImpl<PlaceDone>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is PlaceDone&&(identical(other.at, at) || other.at == at));
}


@override
int get hashCode {
    return Object.hash(runtimeType,at);
}

@override
String toString() {
    return 'PlaceStatus.done(at: $at)';
}


}

/// @nodoc
abstract mixin class $PlaceDoneCopyWith<$Res> implements $PlaceStatusCopyWith<$Res> {
  factory $PlaceDoneCopyWith(PlaceDone value, $Res Function(PlaceDone) _then) = _$PlaceDoneCopyWithImpl;
@useResult
$Res call({
 DateTime at
});




}
/// @nodoc
class _$PlaceDoneCopyWithImpl<$Res>
    implements $PlaceDoneCopyWith<$Res> {
  _$PlaceDoneCopyWithImpl(this._self, this._then);

  final PlaceDone _self;
  final $Res Function(PlaceDone) _then;

/// Create a copy of PlaceStatus
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? at = null,}) {
  return _then(PlaceDone(
null == at ? _self.at : at // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}

/// @nodoc


class PlaceFailed implements PlaceStatus {
  const PlaceFailed(this.problem, {this.detail = '', this.hostKey});
  

 final  SyncProblem problem;
@JsonKey() final  String detail;
/// Nur bei [SyncProblem.hostKeyUnknown].
 final  HostKey? hostKey;

/// Create a copy of PlaceStatus
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PlaceFailedCopyWith<PlaceFailed> get copyWith => _$PlaceFailedCopyWithImpl<PlaceFailed>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is PlaceFailed&&(identical(other.problem, problem) || other.problem == problem)&&(identical(other.detail, detail) || other.detail == detail)&&(identical(other.hostKey, hostKey) || other.hostKey == hostKey));
}


@override
int get hashCode {
    return Object.hash(runtimeType,problem,detail,hostKey);
}

@override
String toString() {
    return 'PlaceStatus.failed(problem: $problem, detail: $detail, hostKey: $hostKey)';
}


}

/// @nodoc
abstract mixin class $PlaceFailedCopyWith<$Res> implements $PlaceStatusCopyWith<$Res> {
  factory $PlaceFailedCopyWith(PlaceFailed value, $Res Function(PlaceFailed) _then) = _$PlaceFailedCopyWithImpl;
@useResult
$Res call({
 SyncProblem problem, String detail, HostKey? hostKey
});


$HostKeyCopyWith<$Res>? get hostKey;

}
/// @nodoc
class _$PlaceFailedCopyWithImpl<$Res>
    implements $PlaceFailedCopyWith<$Res> {
  _$PlaceFailedCopyWithImpl(this._self, this._then);

  final PlaceFailed _self;
  final $Res Function(PlaceFailed) _then;

/// Create a copy of PlaceStatus
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? problem = null,Object? detail = null,Object? hostKey = freezed,}) {
  return _then(PlaceFailed(
null == problem ? _self.problem : problem // ignore: cast_nullable_to_non_nullable
as SyncProblem,detail: null == detail ? _self.detail : detail // ignore: cast_nullable_to_non_nullable
as String,hostKey: freezed == hostKey ? _self.hostKey : hostKey // ignore: cast_nullable_to_non_nullable
as HostKey?,
  ));
}

/// Create a copy of PlaceStatus
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$HostKeyCopyWith<$Res>? get hostKey {
    if (_self.hostKey == null) {
    return null;
  }

  return $HostKeyCopyWith<$Res>(_self.hostKey!, (value) {
    return _then(_self.copyWith(hostKey: value));
  });
}
}

// dart format on
