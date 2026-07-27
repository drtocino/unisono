// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'chord_chart_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ChordChartEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ChordChartEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ChordChartEvent()';
}


}

/// @nodoc
class $ChordChartEventCopyWith<$Res>  {
$ChordChartEventCopyWith(ChordChartEvent _, $Res Function(ChordChartEvent) __);
}


/// Adds pattern-matching-related methods to [ChordChartEvent].
extension ChordChartEventPatterns on ChordChartEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _LoadChart value)?  loadChart,TResult Function( _TextChanged value)?  textChanged,TResult Function( _Transpose value)?  transpose,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LoadChart() when loadChart != null:
return loadChart(_that);case _TextChanged() when textChanged != null:
return textChanged(_that);case _Transpose() when transpose != null:
return transpose(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _LoadChart value)  loadChart,required TResult Function( _TextChanged value)  textChanged,required TResult Function( _Transpose value)  transpose,}){
final _that = this;
switch (_that) {
case _LoadChart():
return loadChart(_that);case _TextChanged():
return textChanged(_that);case _Transpose():
return transpose(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _LoadChart value)?  loadChart,TResult? Function( _TextChanged value)?  textChanged,TResult? Function( _Transpose value)?  transpose,}){
final _that = this;
switch (_that) {
case _LoadChart() when loadChart != null:
return loadChart(_that);case _TextChanged() when textChanged != null:
return textChanged(_that);case _Transpose() when transpose != null:
return transpose(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( String songId,  String rawText)?  loadChart,TResult Function( String text)?  textChanged,TResult Function( int steps)?  transpose,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LoadChart() when loadChart != null:
return loadChart(_that.songId,_that.rawText);case _TextChanged() when textChanged != null:
return textChanged(_that.text);case _Transpose() when transpose != null:
return transpose(_that.steps);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( String songId,  String rawText)  loadChart,required TResult Function( String text)  textChanged,required TResult Function( int steps)  transpose,}) {final _that = this;
switch (_that) {
case _LoadChart():
return loadChart(_that.songId,_that.rawText);case _TextChanged():
return textChanged(_that.text);case _Transpose():
return transpose(_that.steps);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( String songId,  String rawText)?  loadChart,TResult? Function( String text)?  textChanged,TResult? Function( int steps)?  transpose,}) {final _that = this;
switch (_that) {
case _LoadChart() when loadChart != null:
return loadChart(_that.songId,_that.rawText);case _TextChanged() when textChanged != null:
return textChanged(_that.text);case _Transpose() when transpose != null:
return transpose(_that.steps);case _:
  return null;

}
}

}

/// @nodoc


class _LoadChart implements ChordChartEvent {
  const _LoadChart(this.songId, this.rawText);
  

 final  String songId;
 final  String rawText;

/// Create a copy of ChordChartEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LoadChartCopyWith<_LoadChart> get copyWith => __$LoadChartCopyWithImpl<_LoadChart>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _LoadChart&&(identical(other.songId, songId) || other.songId == songId)&&(identical(other.rawText, rawText) || other.rawText == rawText));
}


@override
int get hashCode => Object.hash(runtimeType,songId,rawText);

@override
String toString() {
  return 'ChordChartEvent.loadChart(songId: $songId, rawText: $rawText)';
}


}

/// @nodoc
abstract mixin class _$LoadChartCopyWith<$Res> implements $ChordChartEventCopyWith<$Res> {
  factory _$LoadChartCopyWith(_LoadChart value, $Res Function(_LoadChart) _then) = __$LoadChartCopyWithImpl;
@useResult
$Res call({
 String songId, String rawText
});




}
/// @nodoc
class __$LoadChartCopyWithImpl<$Res>
    implements _$LoadChartCopyWith<$Res> {
  __$LoadChartCopyWithImpl(this._self, this._then);

  final _LoadChart _self;
  final $Res Function(_LoadChart) _then;

/// Create a copy of ChordChartEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? songId = null,Object? rawText = null,}) {
  return _then(_LoadChart(
null == songId ? _self.songId : songId // ignore: cast_nullable_to_non_nullable
as String,null == rawText ? _self.rawText : rawText // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _TextChanged implements ChordChartEvent {
  const _TextChanged(this.text);
  

 final  String text;

/// Create a copy of ChordChartEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TextChangedCopyWith<_TextChanged> get copyWith => __$TextChangedCopyWithImpl<_TextChanged>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _TextChanged&&(identical(other.text, text) || other.text == text));
}


@override
int get hashCode => Object.hash(runtimeType,text);

@override
String toString() {
  return 'ChordChartEvent.textChanged(text: $text)';
}


}

/// @nodoc
abstract mixin class _$TextChangedCopyWith<$Res> implements $ChordChartEventCopyWith<$Res> {
  factory _$TextChangedCopyWith(_TextChanged value, $Res Function(_TextChanged) _then) = __$TextChangedCopyWithImpl;
@useResult
$Res call({
 String text
});




}
/// @nodoc
class __$TextChangedCopyWithImpl<$Res>
    implements _$TextChangedCopyWith<$Res> {
  __$TextChangedCopyWithImpl(this._self, this._then);

  final _TextChanged _self;
  final $Res Function(_TextChanged) _then;

/// Create a copy of ChordChartEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? text = null,}) {
  return _then(_TextChanged(
null == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _Transpose implements ChordChartEvent {
  const _Transpose(this.steps);
  

 final  int steps;

/// Create a copy of ChordChartEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TransposeCopyWith<_Transpose> get copyWith => __$TransposeCopyWithImpl<_Transpose>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Transpose&&(identical(other.steps, steps) || other.steps == steps));
}


@override
int get hashCode => Object.hash(runtimeType,steps);

@override
String toString() {
  return 'ChordChartEvent.transpose(steps: $steps)';
}


}

/// @nodoc
abstract mixin class _$TransposeCopyWith<$Res> implements $ChordChartEventCopyWith<$Res> {
  factory _$TransposeCopyWith(_Transpose value, $Res Function(_Transpose) _then) = __$TransposeCopyWithImpl;
@useResult
$Res call({
 int steps
});




}
/// @nodoc
class __$TransposeCopyWithImpl<$Res>
    implements _$TransposeCopyWith<$Res> {
  __$TransposeCopyWithImpl(this._self, this._then);

  final _Transpose _self;
  final $Res Function(_Transpose) _then;

/// Create a copy of ChordChartEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? steps = null,}) {
  return _then(_Transpose(
null == steps ? _self.steps : steps // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc
mixin _$ChordChartState {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ChordChartState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ChordChartState()';
}


}

/// @nodoc
class $ChordChartStateCopyWith<$Res>  {
$ChordChartStateCopyWith(ChordChartState _, $Res Function(ChordChartState) __);
}


/// Adds pattern-matching-related methods to [ChordChartState].
extension ChordChartStatePatterns on ChordChartState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _Initial value)?  initial,TResult Function( _Editing value)?  editing,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial(_that);case _Editing() when editing != null:
return editing(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _Initial value)  initial,required TResult Function( _Editing value)  editing,}){
final _that = this;
switch (_that) {
case _Initial():
return initial(_that);case _Editing():
return editing(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _Initial value)?  initial,TResult? Function( _Editing value)?  editing,}){
final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial(_that);case _Editing() when editing != null:
return editing(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  initial,TResult Function( String songId,  String rawText,  ChordChart parsedChart,  int transpositionSteps)?  editing,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial();case _Editing() when editing != null:
return editing(_that.songId,_that.rawText,_that.parsedChart,_that.transpositionSteps);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  initial,required TResult Function( String songId,  String rawText,  ChordChart parsedChart,  int transpositionSteps)  editing,}) {final _that = this;
switch (_that) {
case _Initial():
return initial();case _Editing():
return editing(_that.songId,_that.rawText,_that.parsedChart,_that.transpositionSteps);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  initial,TResult? Function( String songId,  String rawText,  ChordChart parsedChart,  int transpositionSteps)?  editing,}) {final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial();case _Editing() when editing != null:
return editing(_that.songId,_that.rawText,_that.parsedChart,_that.transpositionSteps);case _:
  return null;

}
}

}

/// @nodoc


class _Initial implements ChordChartState {
  const _Initial();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Initial);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ChordChartState.initial()';
}


}




/// @nodoc


class _Editing implements ChordChartState {
  const _Editing({required this.songId, required this.rawText, required this.parsedChart, required this.transpositionSteps});
  

 final  String songId;
 final  String rawText;
 final  ChordChart parsedChart;
 final  int transpositionSteps;

/// Create a copy of ChordChartState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$EditingCopyWith<_Editing> get copyWith => __$EditingCopyWithImpl<_Editing>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Editing&&(identical(other.songId, songId) || other.songId == songId)&&(identical(other.rawText, rawText) || other.rawText == rawText)&&(identical(other.parsedChart, parsedChart) || other.parsedChart == parsedChart)&&(identical(other.transpositionSteps, transpositionSteps) || other.transpositionSteps == transpositionSteps));
}


@override
int get hashCode => Object.hash(runtimeType,songId,rawText,parsedChart,transpositionSteps);

@override
String toString() {
  return 'ChordChartState.editing(songId: $songId, rawText: $rawText, parsedChart: $parsedChart, transpositionSteps: $transpositionSteps)';
}


}

/// @nodoc
abstract mixin class _$EditingCopyWith<$Res> implements $ChordChartStateCopyWith<$Res> {
  factory _$EditingCopyWith(_Editing value, $Res Function(_Editing) _then) = __$EditingCopyWithImpl;
@useResult
$Res call({
 String songId, String rawText, ChordChart parsedChart, int transpositionSteps
});


$ChordChartCopyWith<$Res> get parsedChart;

}
/// @nodoc
class __$EditingCopyWithImpl<$Res>
    implements _$EditingCopyWith<$Res> {
  __$EditingCopyWithImpl(this._self, this._then);

  final _Editing _self;
  final $Res Function(_Editing) _then;

/// Create a copy of ChordChartState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? songId = null,Object? rawText = null,Object? parsedChart = null,Object? transpositionSteps = null,}) {
  return _then(_Editing(
songId: null == songId ? _self.songId : songId // ignore: cast_nullable_to_non_nullable
as String,rawText: null == rawText ? _self.rawText : rawText // ignore: cast_nullable_to_non_nullable
as String,parsedChart: null == parsedChart ? _self.parsedChart : parsedChart // ignore: cast_nullable_to_non_nullable
as ChordChart,transpositionSteps: null == transpositionSteps ? _self.transpositionSteps : transpositionSteps // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

/// Create a copy of ChordChartState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ChordChartCopyWith<$Res> get parsedChart {
  
  return $ChordChartCopyWith<$Res>(_self.parsedChart, (value) {
    return _then(_self.copyWith(parsedChart: value));
  });
}
}

// dart format on
