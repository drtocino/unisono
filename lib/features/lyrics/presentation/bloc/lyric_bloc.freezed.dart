// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'lyric_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$LyricEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LyricEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'LyricEvent()';
}


}

/// @nodoc
class $LyricEventCopyWith<$Res>  {
$LyricEventCopyWith(LyricEvent _, $Res Function(LyricEvent) __);
}


/// Adds pattern-matching-related methods to [LyricEvent].
extension LyricEventPatterns on LyricEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _LoadSheet value)?  loadSheet,TResult Function( _TextChanged value)?  textChanged,TResult Function( _ForceSave value)?  forceSave,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LoadSheet() when loadSheet != null:
return loadSheet(_that);case _TextChanged() when textChanged != null:
return textChanged(_that);case _ForceSave() when forceSave != null:
return forceSave(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _LoadSheet value)  loadSheet,required TResult Function( _TextChanged value)  textChanged,required TResult Function( _ForceSave value)  forceSave,}){
final _that = this;
switch (_that) {
case _LoadSheet():
return loadSheet(_that);case _TextChanged():
return textChanged(_that);case _ForceSave():
return forceSave(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _LoadSheet value)?  loadSheet,TResult? Function( _TextChanged value)?  textChanged,TResult? Function( _ForceSave value)?  forceSave,}){
final _that = this;
switch (_that) {
case _LoadSheet() when loadSheet != null:
return loadSheet(_that);case _TextChanged() when textChanged != null:
return textChanged(_that);case _ForceSave() when forceSave != null:
return forceSave(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( String songId,  String rawText)?  loadSheet,TResult Function( String text)?  textChanged,TResult Function()?  forceSave,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LoadSheet() when loadSheet != null:
return loadSheet(_that.songId,_that.rawText);case _TextChanged() when textChanged != null:
return textChanged(_that.text);case _ForceSave() when forceSave != null:
return forceSave();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( String songId,  String rawText)  loadSheet,required TResult Function( String text)  textChanged,required TResult Function()  forceSave,}) {final _that = this;
switch (_that) {
case _LoadSheet():
return loadSheet(_that.songId,_that.rawText);case _TextChanged():
return textChanged(_that.text);case _ForceSave():
return forceSave();}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( String songId,  String rawText)?  loadSheet,TResult? Function( String text)?  textChanged,TResult? Function()?  forceSave,}) {final _that = this;
switch (_that) {
case _LoadSheet() when loadSheet != null:
return loadSheet(_that.songId,_that.rawText);case _TextChanged() when textChanged != null:
return textChanged(_that.text);case _ForceSave() when forceSave != null:
return forceSave();case _:
  return null;

}
}

}

/// @nodoc


class _LoadSheet implements LyricEvent {
  const _LoadSheet({required this.songId, required this.rawText});
  

 final  String songId;
 final  String rawText;

/// Create a copy of LyricEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LoadSheetCopyWith<_LoadSheet> get copyWith => __$LoadSheetCopyWithImpl<_LoadSheet>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _LoadSheet&&(identical(other.songId, songId) || other.songId == songId)&&(identical(other.rawText, rawText) || other.rawText == rawText));
}


@override
int get hashCode => Object.hash(runtimeType,songId,rawText);

@override
String toString() {
  return 'LyricEvent.loadSheet(songId: $songId, rawText: $rawText)';
}


}

/// @nodoc
abstract mixin class _$LoadSheetCopyWith<$Res> implements $LyricEventCopyWith<$Res> {
  factory _$LoadSheetCopyWith(_LoadSheet value, $Res Function(_LoadSheet) _then) = __$LoadSheetCopyWithImpl;
@useResult
$Res call({
 String songId, String rawText
});




}
/// @nodoc
class __$LoadSheetCopyWithImpl<$Res>
    implements _$LoadSheetCopyWith<$Res> {
  __$LoadSheetCopyWithImpl(this._self, this._then);

  final _LoadSheet _self;
  final $Res Function(_LoadSheet) _then;

/// Create a copy of LyricEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? songId = null,Object? rawText = null,}) {
  return _then(_LoadSheet(
songId: null == songId ? _self.songId : songId // ignore: cast_nullable_to_non_nullable
as String,rawText: null == rawText ? _self.rawText : rawText // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _TextChanged implements LyricEvent {
  const _TextChanged(this.text);
  

 final  String text;

/// Create a copy of LyricEvent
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
  return 'LyricEvent.textChanged(text: $text)';
}


}

/// @nodoc
abstract mixin class _$TextChangedCopyWith<$Res> implements $LyricEventCopyWith<$Res> {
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

/// Create a copy of LyricEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? text = null,}) {
  return _then(_TextChanged(
null == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _ForceSave implements LyricEvent {
  const _ForceSave();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ForceSave);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'LyricEvent.forceSave()';
}


}




/// @nodoc
mixin _$LyricState {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LyricState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'LyricState()';
}


}

/// @nodoc
class $LyricStateCopyWith<$Res>  {
$LyricStateCopyWith(LyricState _, $Res Function(LyricState) __);
}


/// Adds pattern-matching-related methods to [LyricState].
extension LyricStatePatterns on LyricState {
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
return editing(_that);}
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  initial,TResult Function( String songId,  String rawText,  LyricSheet parsedSheet,  bool isSaving)?  editing,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial();case _Editing() when editing != null:
return editing(_that.songId,_that.rawText,_that.parsedSheet,_that.isSaving);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  initial,required TResult Function( String songId,  String rawText,  LyricSheet parsedSheet,  bool isSaving)  editing,}) {final _that = this;
switch (_that) {
case _Initial():
return initial();case _Editing():
return editing(_that.songId,_that.rawText,_that.parsedSheet,_that.isSaving);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  initial,TResult? Function( String songId,  String rawText,  LyricSheet parsedSheet,  bool isSaving)?  editing,}) {final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial();case _Editing() when editing != null:
return editing(_that.songId,_that.rawText,_that.parsedSheet,_that.isSaving);case _:
  return null;

}
}

}

/// @nodoc


class _Initial implements LyricState {
  const _Initial();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Initial);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'LyricState.initial()';
}


}




/// @nodoc


class _Editing implements LyricState {
  const _Editing({required this.songId, required this.rawText, required this.parsedSheet, required this.isSaving});
  

 final  String songId;
 final  String rawText;
 final  LyricSheet parsedSheet;
 final  bool isSaving;

/// Create a copy of LyricState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$EditingCopyWith<_Editing> get copyWith => __$EditingCopyWithImpl<_Editing>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Editing&&(identical(other.songId, songId) || other.songId == songId)&&(identical(other.rawText, rawText) || other.rawText == rawText)&&(identical(other.parsedSheet, parsedSheet) || other.parsedSheet == parsedSheet)&&(identical(other.isSaving, isSaving) || other.isSaving == isSaving));
}


@override
int get hashCode => Object.hash(runtimeType,songId,rawText,parsedSheet,isSaving);

@override
String toString() {
  return 'LyricState.editing(songId: $songId, rawText: $rawText, parsedSheet: $parsedSheet, isSaving: $isSaving)';
}


}

/// @nodoc
abstract mixin class _$EditingCopyWith<$Res> implements $LyricStateCopyWith<$Res> {
  factory _$EditingCopyWith(_Editing value, $Res Function(_Editing) _then) = __$EditingCopyWithImpl;
@useResult
$Res call({
 String songId, String rawText, LyricSheet parsedSheet, bool isSaving
});


$LyricSheetCopyWith<$Res> get parsedSheet;

}
/// @nodoc
class __$EditingCopyWithImpl<$Res>
    implements _$EditingCopyWith<$Res> {
  __$EditingCopyWithImpl(this._self, this._then);

  final _Editing _self;
  final $Res Function(_Editing) _then;

/// Create a copy of LyricState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? songId = null,Object? rawText = null,Object? parsedSheet = null,Object? isSaving = null,}) {
  return _then(_Editing(
songId: null == songId ? _self.songId : songId // ignore: cast_nullable_to_non_nullable
as String,rawText: null == rawText ? _self.rawText : rawText // ignore: cast_nullable_to_non_nullable
as String,parsedSheet: null == parsedSheet ? _self.parsedSheet : parsedSheet // ignore: cast_nullable_to_non_nullable
as LyricSheet,isSaving: null == isSaving ? _self.isSaving : isSaving // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

/// Create a copy of LyricState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LyricSheetCopyWith<$Res> get parsedSheet {
  
  return $LyricSheetCopyWith<$Res>(_self.parsedSheet, (value) {
    return _then(_self.copyWith(parsedSheet: value));
  });
}
}

// dart format on
