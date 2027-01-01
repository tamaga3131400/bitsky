// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'import_view_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ImportState {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ImportState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'ImportState()';
}


}

/// @nodoc
class $ImportStateCopyWith<$Res>  {
$ImportStateCopyWith(ImportState _, $Res Function(ImportState) __);
}


/// Adds pattern-matching-related methods to [ImportState].
extension ImportStatePatterns on ImportState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( ImportChoosing value)?  choosing,TResult Function( ImportReading value)?  reading,TResult Function( ImportPreview value)?  preview,required TResult orElse(),}){
final _that = this;
switch (_that) {
case ImportChoosing() when choosing != null:
return choosing(_that);case ImportReading() when reading != null:
return reading(_that);case ImportPreview() when preview != null:
return preview(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( ImportChoosing value)  choosing,required TResult Function( ImportReading value)  reading,required TResult Function( ImportPreview value)  preview,}){
final _that = this;
switch (_that) {
case ImportChoosing():
return choosing(_that);case ImportReading():
return reading(_that);case ImportPreview():
return preview(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( ImportChoosing value)?  choosing,TResult? Function( ImportReading value)?  reading,TResult? Function( ImportPreview value)?  preview,}){
final _that = this;
switch (_that) {
case ImportChoosing() when choosing != null:
return choosing(_that);case ImportReading() when reading != null:
return reading(_that);case ImportPreview() when preview != null:
return preview(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( bool failed)?  choosing,TResult Function()?  reading,TResult Function( ImportResult result,  Set<int> selected,  Set<int> existing,  Set<int> replacing,  bool withLooseKeys)?  preview,required TResult orElse(),}) {final _that = this;
switch (_that) {
case ImportChoosing() when choosing != null:
return choosing(_that.failed);case ImportReading() when reading != null:
return reading();case ImportPreview() when preview != null:
return preview(_that.result,_that.selected,_that.existing,_that.replacing,_that.withLooseKeys);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( bool failed)  choosing,required TResult Function()  reading,required TResult Function( ImportResult result,  Set<int> selected,  Set<int> existing,  Set<int> replacing,  bool withLooseKeys)  preview,}) {final _that = this;
switch (_that) {
case ImportChoosing():
return choosing(_that.failed);case ImportReading():
return reading();case ImportPreview():
return preview(_that.result,_that.selected,_that.existing,_that.replacing,_that.withLooseKeys);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( bool failed)?  choosing,TResult? Function()?  reading,TResult? Function( ImportResult result,  Set<int> selected,  Set<int> existing,  Set<int> replacing,  bool withLooseKeys)?  preview,}) {final _that = this;
switch (_that) {
case ImportChoosing() when choosing != null:
return choosing(_that.failed);case ImportReading() when reading != null:
return reading();case ImportPreview() when preview != null:
return preview(_that.result,_that.selected,_that.existing,_that.replacing,_that.withLooseKeys);case _:
  return null;

}
}

}

/// @nodoc


class ImportChoosing implements ImportState {
  const ImportChoosing({this.failed = false});
  

@JsonKey() final  bool failed;

/// Create a copy of ImportState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ImportChoosingCopyWith<ImportChoosing> get copyWith => _$ImportChoosingCopyWithImpl<ImportChoosing>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ImportChoosing&&(identical(other.failed, failed) || other.failed == failed));
}


@override
int get hashCode {
    return Object.hash(runtimeType,failed);
}

@override
String toString() {
    return 'ImportState.choosing(failed: $failed)';
}


}

/// @nodoc
abstract mixin class $ImportChoosingCopyWith<$Res> implements $ImportStateCopyWith<$Res> {
  factory $ImportChoosingCopyWith(ImportChoosing value, $Res Function(ImportChoosing) _then) = _$ImportChoosingCopyWithImpl;
@useResult
$Res call({
 bool failed
});




}
/// @nodoc
class _$ImportChoosingCopyWithImpl<$Res>
    implements $ImportChoosingCopyWith<$Res> {
  _$ImportChoosingCopyWithImpl(this._self, this._then);

  final ImportChoosing _self;
  final $Res Function(ImportChoosing) _then;

/// Create a copy of ImportState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? failed = null,}) {
  return _then(ImportChoosing(
failed: null == failed ? _self.failed : failed // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc


class ImportReading implements ImportState {
  const ImportReading();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ImportReading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'ImportState.reading()';
}


}




/// @nodoc


class ImportPreview implements ImportState {
  const ImportPreview({required this.result, required  Set<int> selected, required  Set<int> existing, required  Set<int> replacing, this.withLooseKeys = true}): _selected = selected,_existing = existing,_replacing = replacing;
  

 final  ImportResult result;
/// Positionen in [ImportResult.servers].
 final  Set<int> _selected;
/// Positionen in [ImportResult.servers].
 Set<int> get selected {
  if (_selected is EqualUnmodifiableSetView) return _selected;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(_selected);
}

/// Diese Server gibt es in der App schon. Sie werden nie doppelt angelegt,
/// bekommen aber auf Wunsch, was ihnen fehlt.
 final  Set<int> _existing;
/// Diese Server gibt es in der App schon. Sie werden nie doppelt angelegt,
/// bekommen aber auf Wunsch, was ihnen fehlt.
 Set<int> get existing {
  if (_existing is EqualUnmodifiableSetView) return _existing;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(_existing);
}

/// Der Teil davon, dem nichts fehlt. Wer ihn anhakt, ersetzt die
/// Anmeldung.
 final  Set<int> _replacing;
/// Der Teil davon, dem nichts fehlt. Wer ihn anhakt, ersetzt die
/// Anmeldung.
 Set<int> get replacing {
  if (_replacing is EqualUnmodifiableSetView) return _replacing;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(_replacing);
}

/// Ob auch die Schlüssel ohne Server übernommen werden.
@JsonKey() final  bool withLooseKeys;

/// Create a copy of ImportState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ImportPreviewCopyWith<ImportPreview> get copyWith => _$ImportPreviewCopyWithImpl<ImportPreview>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ImportPreview&&(identical(other.result, result) || other.result == result)&&const DeepCollectionEquality().equals(other.selected, _selected)&&const DeepCollectionEquality().equals(other.existing, _existing)&&const DeepCollectionEquality().equals(other.replacing, _replacing)&&(identical(other.withLooseKeys, withLooseKeys) || other.withLooseKeys == withLooseKeys));
}


@override
int get hashCode {
    return Object.hash(runtimeType,result,const DeepCollectionEquality().hash(_selected),const DeepCollectionEquality().hash(_existing),const DeepCollectionEquality().hash(_replacing),withLooseKeys);
}

@override
String toString() {
    return 'ImportState.preview(result: $result, selected: $selected, existing: $existing, replacing: $replacing, withLooseKeys: $withLooseKeys)';
}


}

/// @nodoc
abstract mixin class $ImportPreviewCopyWith<$Res> implements $ImportStateCopyWith<$Res> {
  factory $ImportPreviewCopyWith(ImportPreview value, $Res Function(ImportPreview) _then) = _$ImportPreviewCopyWithImpl;
@useResult
$Res call({
 ImportResult result, Set<int> selected, Set<int> existing, Set<int> replacing, bool withLooseKeys
});


$ImportResultCopyWith<$Res> get result;

}
/// @nodoc
class _$ImportPreviewCopyWithImpl<$Res>
    implements $ImportPreviewCopyWith<$Res> {
  _$ImportPreviewCopyWithImpl(this._self, this._then);

  final ImportPreview _self;
  final $Res Function(ImportPreview) _then;

/// Create a copy of ImportState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? result = null,Object? selected = null,Object? existing = null,Object? replacing = null,Object? withLooseKeys = null,}) {
  return _then(ImportPreview(
result: null == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as ImportResult,selected: null == selected ? _self._selected : selected // ignore: cast_nullable_to_non_nullable
as Set<int>,existing: null == existing ? _self._existing : existing // ignore: cast_nullable_to_non_nullable
as Set<int>,replacing: null == replacing ? _self._replacing : replacing // ignore: cast_nullable_to_non_nullable
as Set<int>,withLooseKeys: null == withLooseKeys ? _self.withLooseKeys : withLooseKeys // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

/// Create a copy of ImportState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ImportResultCopyWith<$Res> get result {
  
  return $ImportResultCopyWith<$Res>(_self.result, (value) {
    return _then(_self.copyWith(result: value));
  });
}
}

// dart format on
