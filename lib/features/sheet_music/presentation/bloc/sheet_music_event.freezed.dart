// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'sheet_music_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$SheetMusicEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SheetMusicEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'SheetMusicEvent()';
}


}

/// @nodoc
class $SheetMusicEventCopyWith<$Res>  {
$SheetMusicEventCopyWith(SheetMusicEvent _, $Res Function(SheetMusicEvent) __);
}


/// Adds pattern-matching-related methods to [SheetMusicEvent].
extension SheetMusicEventPatterns on SheetMusicEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _LoadFileContent value)?  loadFileContent,TResult Function( _ChangeZoom value)?  changeZoom,TResult Function( _ToggleSplitView value)?  toggleSplitView,TResult Function( _ChangeSecondaryZoom value)?  changeSecondaryZoom,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LoadFileContent() when loadFileContent != null:
return loadFileContent(_that);case _ChangeZoom() when changeZoom != null:
return changeZoom(_that);case _ToggleSplitView() when toggleSplitView != null:
return toggleSplitView(_that);case _ChangeSecondaryZoom() when changeSecondaryZoom != null:
return changeSecondaryZoom(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _LoadFileContent value)  loadFileContent,required TResult Function( _ChangeZoom value)  changeZoom,required TResult Function( _ToggleSplitView value)  toggleSplitView,required TResult Function( _ChangeSecondaryZoom value)  changeSecondaryZoom,}){
final _that = this;
switch (_that) {
case _LoadFileContent():
return loadFileContent(_that);case _ChangeZoom():
return changeZoom(_that);case _ToggleSplitView():
return toggleSplitView(_that);case _ChangeSecondaryZoom():
return changeSecondaryZoom(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _LoadFileContent value)?  loadFileContent,TResult? Function( _ChangeZoom value)?  changeZoom,TResult? Function( _ToggleSplitView value)?  toggleSplitView,TResult? Function( _ChangeSecondaryZoom value)?  changeSecondaryZoom,}){
final _that = this;
switch (_that) {
case _LoadFileContent() when loadFileContent != null:
return loadFileContent(_that);case _ChangeZoom() when changeZoom != null:
return changeZoom(_that);case _ToggleSplitView() when toggleSplitView != null:
return toggleSplitView(_that);case _ChangeSecondaryZoom() when changeSecondaryZoom != null:
return changeSecondaryZoom(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( String sheetId,  String rawData)?  loadFileContent,TResult Function( double zoom)?  changeZoom,TResult Function()?  toggleSplitView,TResult Function( double zoom)?  changeSecondaryZoom,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LoadFileContent() when loadFileContent != null:
return loadFileContent(_that.sheetId,_that.rawData);case _ChangeZoom() when changeZoom != null:
return changeZoom(_that.zoom);case _ToggleSplitView() when toggleSplitView != null:
return toggleSplitView();case _ChangeSecondaryZoom() when changeSecondaryZoom != null:
return changeSecondaryZoom(_that.zoom);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( String sheetId,  String rawData)  loadFileContent,required TResult Function( double zoom)  changeZoom,required TResult Function()  toggleSplitView,required TResult Function( double zoom)  changeSecondaryZoom,}) {final _that = this;
switch (_that) {
case _LoadFileContent():
return loadFileContent(_that.sheetId,_that.rawData);case _ChangeZoom():
return changeZoom(_that.zoom);case _ToggleSplitView():
return toggleSplitView();case _ChangeSecondaryZoom():
return changeSecondaryZoom(_that.zoom);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( String sheetId,  String rawData)?  loadFileContent,TResult? Function( double zoom)?  changeZoom,TResult? Function()?  toggleSplitView,TResult? Function( double zoom)?  changeSecondaryZoom,}) {final _that = this;
switch (_that) {
case _LoadFileContent() when loadFileContent != null:
return loadFileContent(_that.sheetId,_that.rawData);case _ChangeZoom() when changeZoom != null:
return changeZoom(_that.zoom);case _ToggleSplitView() when toggleSplitView != null:
return toggleSplitView();case _ChangeSecondaryZoom() when changeSecondaryZoom != null:
return changeSecondaryZoom(_that.zoom);case _:
  return null;

}
}

}

/// @nodoc


class _LoadFileContent implements SheetMusicEvent {
  const _LoadFileContent(this.sheetId, this.rawData);
  

 final  String sheetId;
 final  String rawData;

/// Create a copy of SheetMusicEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LoadFileContentCopyWith<_LoadFileContent> get copyWith => __$LoadFileContentCopyWithImpl<_LoadFileContent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _LoadFileContent&&(identical(other.sheetId, sheetId) || other.sheetId == sheetId)&&(identical(other.rawData, rawData) || other.rawData == rawData));
}


@override
int get hashCode => Object.hash(runtimeType,sheetId,rawData);

@override
String toString() {
  return 'SheetMusicEvent.loadFileContent(sheetId: $sheetId, rawData: $rawData)';
}


}

/// @nodoc
abstract mixin class _$LoadFileContentCopyWith<$Res> implements $SheetMusicEventCopyWith<$Res> {
  factory _$LoadFileContentCopyWith(_LoadFileContent value, $Res Function(_LoadFileContent) _then) = __$LoadFileContentCopyWithImpl;
@useResult
$Res call({
 String sheetId, String rawData
});




}
/// @nodoc
class __$LoadFileContentCopyWithImpl<$Res>
    implements _$LoadFileContentCopyWith<$Res> {
  __$LoadFileContentCopyWithImpl(this._self, this._then);

  final _LoadFileContent _self;
  final $Res Function(_LoadFileContent) _then;

/// Create a copy of SheetMusicEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? sheetId = null,Object? rawData = null,}) {
  return _then(_LoadFileContent(
null == sheetId ? _self.sheetId : sheetId // ignore: cast_nullable_to_non_nullable
as String,null == rawData ? _self.rawData : rawData // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _ChangeZoom implements SheetMusicEvent {
  const _ChangeZoom(this.zoom);
  

 final  double zoom;

/// Create a copy of SheetMusicEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ChangeZoomCopyWith<_ChangeZoom> get copyWith => __$ChangeZoomCopyWithImpl<_ChangeZoom>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ChangeZoom&&(identical(other.zoom, zoom) || other.zoom == zoom));
}


@override
int get hashCode => Object.hash(runtimeType,zoom);

@override
String toString() {
  return 'SheetMusicEvent.changeZoom(zoom: $zoom)';
}


}

/// @nodoc
abstract mixin class _$ChangeZoomCopyWith<$Res> implements $SheetMusicEventCopyWith<$Res> {
  factory _$ChangeZoomCopyWith(_ChangeZoom value, $Res Function(_ChangeZoom) _then) = __$ChangeZoomCopyWithImpl;
@useResult
$Res call({
 double zoom
});




}
/// @nodoc
class __$ChangeZoomCopyWithImpl<$Res>
    implements _$ChangeZoomCopyWith<$Res> {
  __$ChangeZoomCopyWithImpl(this._self, this._then);

  final _ChangeZoom _self;
  final $Res Function(_ChangeZoom) _then;

/// Create a copy of SheetMusicEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? zoom = null,}) {
  return _then(_ChangeZoom(
null == zoom ? _self.zoom : zoom // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}

/// @nodoc


class _ToggleSplitView implements SheetMusicEvent {
  const _ToggleSplitView();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ToggleSplitView);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'SheetMusicEvent.toggleSplitView()';
}


}




/// @nodoc


class _ChangeSecondaryZoom implements SheetMusicEvent {
  const _ChangeSecondaryZoom(this.zoom);
  

 final  double zoom;

/// Create a copy of SheetMusicEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ChangeSecondaryZoomCopyWith<_ChangeSecondaryZoom> get copyWith => __$ChangeSecondaryZoomCopyWithImpl<_ChangeSecondaryZoom>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ChangeSecondaryZoom&&(identical(other.zoom, zoom) || other.zoom == zoom));
}


@override
int get hashCode => Object.hash(runtimeType,zoom);

@override
String toString() {
  return 'SheetMusicEvent.changeSecondaryZoom(zoom: $zoom)';
}


}

/// @nodoc
abstract mixin class _$ChangeSecondaryZoomCopyWith<$Res> implements $SheetMusicEventCopyWith<$Res> {
  factory _$ChangeSecondaryZoomCopyWith(_ChangeSecondaryZoom value, $Res Function(_ChangeSecondaryZoom) _then) = __$ChangeSecondaryZoomCopyWithImpl;
@useResult
$Res call({
 double zoom
});




}
/// @nodoc
class __$ChangeSecondaryZoomCopyWithImpl<$Res>
    implements _$ChangeSecondaryZoomCopyWith<$Res> {
  __$ChangeSecondaryZoomCopyWithImpl(this._self, this._then);

  final _ChangeSecondaryZoom _self;
  final $Res Function(_ChangeSecondaryZoom) _then;

/// Create a copy of SheetMusicEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? zoom = null,}) {
  return _then(_ChangeSecondaryZoom(
null == zoom ? _self.zoom : zoom // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}

// dart format on
