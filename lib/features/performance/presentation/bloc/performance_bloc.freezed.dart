// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'performance_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$PerformanceEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PerformanceEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'PerformanceEvent()';
}


}

/// @nodoc
class $PerformanceEventCopyWith<$Res>  {
$PerformanceEventCopyWith(PerformanceEvent _, $Res Function(PerformanceEvent) __);
}


/// Adds pattern-matching-related methods to [PerformanceEvent].
extension PerformanceEventPatterns on PerformanceEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _Start value)?  start,TResult Function( _NextSong value)?  nextSong,TResult Function( _PreviousSong value)?  previousSong,TResult Function( _ToggleScroll value)?  toggleScroll,TResult Function( _UpdateScrollSpeed value)?  updateScrollSpeed,TResult Function( _ExitMode value)?  exitMode,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Start() when start != null:
return start(_that);case _NextSong() when nextSong != null:
return nextSong(_that);case _PreviousSong() when previousSong != null:
return previousSong(_that);case _ToggleScroll() when toggleScroll != null:
return toggleScroll(_that);case _UpdateScrollSpeed() when updateScrollSpeed != null:
return updateScrollSpeed(_that);case _ExitMode() when exitMode != null:
return exitMode(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _Start value)  start,required TResult Function( _NextSong value)  nextSong,required TResult Function( _PreviousSong value)  previousSong,required TResult Function( _ToggleScroll value)  toggleScroll,required TResult Function( _UpdateScrollSpeed value)  updateScrollSpeed,required TResult Function( _ExitMode value)  exitMode,}){
final _that = this;
switch (_that) {
case _Start():
return start(_that);case _NextSong():
return nextSong(_that);case _PreviousSong():
return previousSong(_that);case _ToggleScroll():
return toggleScroll(_that);case _UpdateScrollSpeed():
return updateScrollSpeed(_that);case _ExitMode():
return exitMode(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _Start value)?  start,TResult? Function( _NextSong value)?  nextSong,TResult? Function( _PreviousSong value)?  previousSong,TResult? Function( _ToggleScroll value)?  toggleScroll,TResult? Function( _UpdateScrollSpeed value)?  updateScrollSpeed,TResult? Function( _ExitMode value)?  exitMode,}){
final _that = this;
switch (_that) {
case _Start() when start != null:
return start(_that);case _NextSong() when nextSong != null:
return nextSong(_that);case _PreviousSong() when previousSong != null:
return previousSong(_that);case _ToggleScroll() when toggleScroll != null:
return toggleScroll(_that);case _UpdateScrollSpeed() when updateScrollSpeed != null:
return updateScrollSpeed(_that);case _ExitMode() when exitMode != null:
return exitMode(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( List<Song> setlist)?  start,TResult Function()?  nextSong,TResult Function()?  previousSong,TResult Function()?  toggleScroll,TResult Function( double speed)?  updateScrollSpeed,TResult Function()?  exitMode,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Start() when start != null:
return start(_that.setlist);case _NextSong() when nextSong != null:
return nextSong();case _PreviousSong() when previousSong != null:
return previousSong();case _ToggleScroll() when toggleScroll != null:
return toggleScroll();case _UpdateScrollSpeed() when updateScrollSpeed != null:
return updateScrollSpeed(_that.speed);case _ExitMode() when exitMode != null:
return exitMode();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( List<Song> setlist)  start,required TResult Function()  nextSong,required TResult Function()  previousSong,required TResult Function()  toggleScroll,required TResult Function( double speed)  updateScrollSpeed,required TResult Function()  exitMode,}) {final _that = this;
switch (_that) {
case _Start():
return start(_that.setlist);case _NextSong():
return nextSong();case _PreviousSong():
return previousSong();case _ToggleScroll():
return toggleScroll();case _UpdateScrollSpeed():
return updateScrollSpeed(_that.speed);case _ExitMode():
return exitMode();case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( List<Song> setlist)?  start,TResult? Function()?  nextSong,TResult? Function()?  previousSong,TResult? Function()?  toggleScroll,TResult? Function( double speed)?  updateScrollSpeed,TResult? Function()?  exitMode,}) {final _that = this;
switch (_that) {
case _Start() when start != null:
return start(_that.setlist);case _NextSong() when nextSong != null:
return nextSong();case _PreviousSong() when previousSong != null:
return previousSong();case _ToggleScroll() when toggleScroll != null:
return toggleScroll();case _UpdateScrollSpeed() when updateScrollSpeed != null:
return updateScrollSpeed(_that.speed);case _ExitMode() when exitMode != null:
return exitMode();case _:
  return null;

}
}

}

/// @nodoc


class _Start implements PerformanceEvent {
  const _Start(final  List<Song> setlist): _setlist = setlist;
  

 final  List<Song> _setlist;
 List<Song> get setlist {
  if (_setlist is EqualUnmodifiableListView) return _setlist;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_setlist);
}


/// Create a copy of PerformanceEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StartCopyWith<_Start> get copyWith => __$StartCopyWithImpl<_Start>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Start&&const DeepCollectionEquality().equals(other._setlist, _setlist));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_setlist));

@override
String toString() {
  return 'PerformanceEvent.start(setlist: $setlist)';
}


}

/// @nodoc
abstract mixin class _$StartCopyWith<$Res> implements $PerformanceEventCopyWith<$Res> {
  factory _$StartCopyWith(_Start value, $Res Function(_Start) _then) = __$StartCopyWithImpl;
@useResult
$Res call({
 List<Song> setlist
});




}
/// @nodoc
class __$StartCopyWithImpl<$Res>
    implements _$StartCopyWith<$Res> {
  __$StartCopyWithImpl(this._self, this._then);

  final _Start _self;
  final $Res Function(_Start) _then;

/// Create a copy of PerformanceEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? setlist = null,}) {
  return _then(_Start(
null == setlist ? _self._setlist : setlist // ignore: cast_nullable_to_non_nullable
as List<Song>,
  ));
}


}

/// @nodoc


class _NextSong implements PerformanceEvent {
  const _NextSong();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _NextSong);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'PerformanceEvent.nextSong()';
}


}




/// @nodoc


class _PreviousSong implements PerformanceEvent {
  const _PreviousSong();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PreviousSong);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'PerformanceEvent.previousSong()';
}


}




/// @nodoc


class _ToggleScroll implements PerformanceEvent {
  const _ToggleScroll();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ToggleScroll);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'PerformanceEvent.toggleScroll()';
}


}




/// @nodoc


class _UpdateScrollSpeed implements PerformanceEvent {
  const _UpdateScrollSpeed(this.speed);
  

 final  double speed;

/// Create a copy of PerformanceEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UpdateScrollSpeedCopyWith<_UpdateScrollSpeed> get copyWith => __$UpdateScrollSpeedCopyWithImpl<_UpdateScrollSpeed>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _UpdateScrollSpeed&&(identical(other.speed, speed) || other.speed == speed));
}


@override
int get hashCode => Object.hash(runtimeType,speed);

@override
String toString() {
  return 'PerformanceEvent.updateScrollSpeed(speed: $speed)';
}


}

/// @nodoc
abstract mixin class _$UpdateScrollSpeedCopyWith<$Res> implements $PerformanceEventCopyWith<$Res> {
  factory _$UpdateScrollSpeedCopyWith(_UpdateScrollSpeed value, $Res Function(_UpdateScrollSpeed) _then) = __$UpdateScrollSpeedCopyWithImpl;
@useResult
$Res call({
 double speed
});




}
/// @nodoc
class __$UpdateScrollSpeedCopyWithImpl<$Res>
    implements _$UpdateScrollSpeedCopyWith<$Res> {
  __$UpdateScrollSpeedCopyWithImpl(this._self, this._then);

  final _UpdateScrollSpeed _self;
  final $Res Function(_UpdateScrollSpeed) _then;

/// Create a copy of PerformanceEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? speed = null,}) {
  return _then(_UpdateScrollSpeed(
null == speed ? _self.speed : speed // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}

/// @nodoc


class _ExitMode implements PerformanceEvent {
  const _ExitMode();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ExitMode);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'PerformanceEvent.exitMode()';
}


}




/// @nodoc
mixin _$PerformanceState {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PerformanceState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'PerformanceState()';
}


}

/// @nodoc
class $PerformanceStateCopyWith<$Res>  {
$PerformanceStateCopyWith(PerformanceState _, $Res Function(PerformanceState) __);
}


/// Adds pattern-matching-related methods to [PerformanceState].
extension PerformanceStatePatterns on PerformanceState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _Initial value)?  initial,TResult Function( _Loading value)?  loading,TResult Function( _Active value)?  active,TResult Function( _Error value)?  error,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial(_that);case _Loading() when loading != null:
return loading(_that);case _Active() when active != null:
return active(_that);case _Error() when error != null:
return error(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _Initial value)  initial,required TResult Function( _Loading value)  loading,required TResult Function( _Active value)  active,required TResult Function( _Error value)  error,}){
final _that = this;
switch (_that) {
case _Initial():
return initial(_that);case _Loading():
return loading(_that);case _Active():
return active(_that);case _Error():
return error(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _Initial value)?  initial,TResult? Function( _Loading value)?  loading,TResult? Function( _Active value)?  active,TResult? Function( _Error value)?  error,}){
final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial(_that);case _Loading() when loading != null:
return loading(_that);case _Active() when active != null:
return active(_that);case _Error() when error != null:
return error(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  initial,TResult Function()?  loading,TResult Function( List<Song> setlist,  int currentIndex,  bool isScrolling,  double scrollSpeed)?  active,TResult Function( String message)?  error,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial();case _Loading() when loading != null:
return loading();case _Active() when active != null:
return active(_that.setlist,_that.currentIndex,_that.isScrolling,_that.scrollSpeed);case _Error() when error != null:
return error(_that.message);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  initial,required TResult Function()  loading,required TResult Function( List<Song> setlist,  int currentIndex,  bool isScrolling,  double scrollSpeed)  active,required TResult Function( String message)  error,}) {final _that = this;
switch (_that) {
case _Initial():
return initial();case _Loading():
return loading();case _Active():
return active(_that.setlist,_that.currentIndex,_that.isScrolling,_that.scrollSpeed);case _Error():
return error(_that.message);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  initial,TResult? Function()?  loading,TResult? Function( List<Song> setlist,  int currentIndex,  bool isScrolling,  double scrollSpeed)?  active,TResult? Function( String message)?  error,}) {final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial();case _Loading() when loading != null:
return loading();case _Active() when active != null:
return active(_that.setlist,_that.currentIndex,_that.isScrolling,_that.scrollSpeed);case _Error() when error != null:
return error(_that.message);case _:
  return null;

}
}

}

/// @nodoc


class _Initial implements PerformanceState {
  const _Initial();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Initial);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'PerformanceState.initial()';
}


}




/// @nodoc


class _Loading implements PerformanceState {
  const _Loading();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Loading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'PerformanceState.loading()';
}


}




/// @nodoc


class _Active implements PerformanceState {
  const _Active({required final  List<Song> setlist, required this.currentIndex, required this.isScrolling, required this.scrollSpeed}): _setlist = setlist;
  

 final  List<Song> _setlist;
 List<Song> get setlist {
  if (_setlist is EqualUnmodifiableListView) return _setlist;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_setlist);
}

 final  int currentIndex;
 final  bool isScrolling;
 final  double scrollSpeed;

/// Create a copy of PerformanceState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ActiveCopyWith<_Active> get copyWith => __$ActiveCopyWithImpl<_Active>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Active&&const DeepCollectionEquality().equals(other._setlist, _setlist)&&(identical(other.currentIndex, currentIndex) || other.currentIndex == currentIndex)&&(identical(other.isScrolling, isScrolling) || other.isScrolling == isScrolling)&&(identical(other.scrollSpeed, scrollSpeed) || other.scrollSpeed == scrollSpeed));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_setlist),currentIndex,isScrolling,scrollSpeed);

@override
String toString() {
  return 'PerformanceState.active(setlist: $setlist, currentIndex: $currentIndex, isScrolling: $isScrolling, scrollSpeed: $scrollSpeed)';
}


}

/// @nodoc
abstract mixin class _$ActiveCopyWith<$Res> implements $PerformanceStateCopyWith<$Res> {
  factory _$ActiveCopyWith(_Active value, $Res Function(_Active) _then) = __$ActiveCopyWithImpl;
@useResult
$Res call({
 List<Song> setlist, int currentIndex, bool isScrolling, double scrollSpeed
});




}
/// @nodoc
class __$ActiveCopyWithImpl<$Res>
    implements _$ActiveCopyWith<$Res> {
  __$ActiveCopyWithImpl(this._self, this._then);

  final _Active _self;
  final $Res Function(_Active) _then;

/// Create a copy of PerformanceState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? setlist = null,Object? currentIndex = null,Object? isScrolling = null,Object? scrollSpeed = null,}) {
  return _then(_Active(
setlist: null == setlist ? _self._setlist : setlist // ignore: cast_nullable_to_non_nullable
as List<Song>,currentIndex: null == currentIndex ? _self.currentIndex : currentIndex // ignore: cast_nullable_to_non_nullable
as int,isScrolling: null == isScrolling ? _self.isScrolling : isScrolling // ignore: cast_nullable_to_non_nullable
as bool,scrollSpeed: null == scrollSpeed ? _self.scrollSpeed : scrollSpeed // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}

/// @nodoc


class _Error implements PerformanceState {
  const _Error(this.message);
  

 final  String message;

/// Create a copy of PerformanceState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ErrorCopyWith<_Error> get copyWith => __$ErrorCopyWithImpl<_Error>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Error&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,message);

@override
String toString() {
  return 'PerformanceState.error(message: $message)';
}


}

/// @nodoc
abstract mixin class _$ErrorCopyWith<$Res> implements $PerformanceStateCopyWith<$Res> {
  factory _$ErrorCopyWith(_Error value, $Res Function(_Error) _then) = __$ErrorCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class __$ErrorCopyWithImpl<$Res>
    implements _$ErrorCopyWith<$Res> {
  __$ErrorCopyWithImpl(this._self, this._then);

  final _Error _self;
  final $Res Function(_Error) _then;

/// Create a copy of PerformanceState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(_Error(
null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
