// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'sheet_music_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$SheetMusicState {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SheetMusicState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'SheetMusicState()';
}


}

/// @nodoc
class $SheetMusicStateCopyWith<$Res>  {
$SheetMusicStateCopyWith(SheetMusicState _, $Res Function(SheetMusicState) __);
}


/// Adds pattern-matching-related methods to [SheetMusicState].
extension SheetMusicStatePatterns on SheetMusicState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _Initial value)?  initial,TResult Function( _Loading value)?  loading,TResult Function( _Viewing value)?  viewing,TResult Function( _Error value)?  error,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial(_that);case _Loading() when loading != null:
return loading(_that);case _Viewing() when viewing != null:
return viewing(_that);case _Error() when error != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _Initial value)  initial,required TResult Function( _Loading value)  loading,required TResult Function( _Viewing value)  viewing,required TResult Function( _Error value)  error,}){
final _that = this;
switch (_that) {
case _Initial():
return initial(_that);case _Loading():
return loading(_that);case _Viewing():
return viewing(_that);case _Error():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _Initial value)?  initial,TResult? Function( _Loading value)?  loading,TResult? Function( _Viewing value)?  viewing,TResult? Function( _Error value)?  error,}){
final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial(_that);case _Loading() when loading != null:
return loading(_that);case _Viewing() when viewing != null:
return viewing(_that);case _Error() when error != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  initial,TResult Function()?  loading,TResult Function( String sheetId,  String meiData,  double zoomLevel,  bool isSplitViewEnabled,  double splitViewSecondaryZoom,  List<Annotation> annotations)?  viewing,TResult Function( String message)?  error,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial();case _Loading() when loading != null:
return loading();case _Viewing() when viewing != null:
return viewing(_that.sheetId,_that.meiData,_that.zoomLevel,_that.isSplitViewEnabled,_that.splitViewSecondaryZoom,_that.annotations);case _Error() when error != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  initial,required TResult Function()  loading,required TResult Function( String sheetId,  String meiData,  double zoomLevel,  bool isSplitViewEnabled,  double splitViewSecondaryZoom,  List<Annotation> annotations)  viewing,required TResult Function( String message)  error,}) {final _that = this;
switch (_that) {
case _Initial():
return initial();case _Loading():
return loading();case _Viewing():
return viewing(_that.sheetId,_that.meiData,_that.zoomLevel,_that.isSplitViewEnabled,_that.splitViewSecondaryZoom,_that.annotations);case _Error():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  initial,TResult? Function()?  loading,TResult? Function( String sheetId,  String meiData,  double zoomLevel,  bool isSplitViewEnabled,  double splitViewSecondaryZoom,  List<Annotation> annotations)?  viewing,TResult? Function( String message)?  error,}) {final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial();case _Loading() when loading != null:
return loading();case _Viewing() when viewing != null:
return viewing(_that.sheetId,_that.meiData,_that.zoomLevel,_that.isSplitViewEnabled,_that.splitViewSecondaryZoom,_that.annotations);case _Error() when error != null:
return error(_that.message);case _:
  return null;

}
}

}

/// @nodoc


class _Initial implements SheetMusicState {
  const _Initial();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Initial);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'SheetMusicState.initial()';
}


}




/// @nodoc


class _Loading implements SheetMusicState {
  const _Loading();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Loading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'SheetMusicState.loading()';
}


}




/// @nodoc


class _Viewing implements SheetMusicState {
  const _Viewing({required this.sheetId, required this.meiData, this.zoomLevel = 1.0, this.isSplitViewEnabled = false, this.splitViewSecondaryZoom = 1.0, required final  List<Annotation> annotations}): _annotations = annotations;
  

 final  String sheetId;
 final  String meiData;
@JsonKey() final  double zoomLevel;
@JsonKey() final  bool isSplitViewEnabled;
@JsonKey() final  double splitViewSecondaryZoom;
 final  List<Annotation> _annotations;
 List<Annotation> get annotations {
  if (_annotations is EqualUnmodifiableListView) return _annotations;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_annotations);
}


/// Create a copy of SheetMusicState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ViewingCopyWith<_Viewing> get copyWith => __$ViewingCopyWithImpl<_Viewing>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Viewing&&(identical(other.sheetId, sheetId) || other.sheetId == sheetId)&&(identical(other.meiData, meiData) || other.meiData == meiData)&&(identical(other.zoomLevel, zoomLevel) || other.zoomLevel == zoomLevel)&&(identical(other.isSplitViewEnabled, isSplitViewEnabled) || other.isSplitViewEnabled == isSplitViewEnabled)&&(identical(other.splitViewSecondaryZoom, splitViewSecondaryZoom) || other.splitViewSecondaryZoom == splitViewSecondaryZoom)&&const DeepCollectionEquality().equals(other._annotations, _annotations));
}


@override
int get hashCode => Object.hash(runtimeType,sheetId,meiData,zoomLevel,isSplitViewEnabled,splitViewSecondaryZoom,const DeepCollectionEquality().hash(_annotations));

@override
String toString() {
  return 'SheetMusicState.viewing(sheetId: $sheetId, meiData: $meiData, zoomLevel: $zoomLevel, isSplitViewEnabled: $isSplitViewEnabled, splitViewSecondaryZoom: $splitViewSecondaryZoom, annotations: $annotations)';
}


}

/// @nodoc
abstract mixin class _$ViewingCopyWith<$Res> implements $SheetMusicStateCopyWith<$Res> {
  factory _$ViewingCopyWith(_Viewing value, $Res Function(_Viewing) _then) = __$ViewingCopyWithImpl;
@useResult
$Res call({
 String sheetId, String meiData, double zoomLevel, bool isSplitViewEnabled, double splitViewSecondaryZoom, List<Annotation> annotations
});




}
/// @nodoc
class __$ViewingCopyWithImpl<$Res>
    implements _$ViewingCopyWith<$Res> {
  __$ViewingCopyWithImpl(this._self, this._then);

  final _Viewing _self;
  final $Res Function(_Viewing) _then;

/// Create a copy of SheetMusicState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? sheetId = null,Object? meiData = null,Object? zoomLevel = null,Object? isSplitViewEnabled = null,Object? splitViewSecondaryZoom = null,Object? annotations = null,}) {
  return _then(_Viewing(
sheetId: null == sheetId ? _self.sheetId : sheetId // ignore: cast_nullable_to_non_nullable
as String,meiData: null == meiData ? _self.meiData : meiData // ignore: cast_nullable_to_non_nullable
as String,zoomLevel: null == zoomLevel ? _self.zoomLevel : zoomLevel // ignore: cast_nullable_to_non_nullable
as double,isSplitViewEnabled: null == isSplitViewEnabled ? _self.isSplitViewEnabled : isSplitViewEnabled // ignore: cast_nullable_to_non_nullable
as bool,splitViewSecondaryZoom: null == splitViewSecondaryZoom ? _self.splitViewSecondaryZoom : splitViewSecondaryZoom // ignore: cast_nullable_to_non_nullable
as double,annotations: null == annotations ? _self._annotations : annotations // ignore: cast_nullable_to_non_nullable
as List<Annotation>,
  ));
}


}

/// @nodoc


class _Error implements SheetMusicState {
  const _Error(this.message);
  

 final  String message;

/// Create a copy of SheetMusicState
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
  return 'SheetMusicState.error(message: $message)';
}


}

/// @nodoc
abstract mixin class _$ErrorCopyWith<$Res> implements $SheetMusicStateCopyWith<$Res> {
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

/// Create a copy of SheetMusicState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(_Error(
null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
