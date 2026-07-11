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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _LoadFileContent value)?  loadFileContent,TResult Function( _ChangePage value)?  changePage,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LoadFileContent() when loadFileContent != null:
return loadFileContent(_that);case _ChangePage() when changePage != null:
return changePage(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _LoadFileContent value)  loadFileContent,required TResult Function( _ChangePage value)  changePage,}){
final _that = this;
switch (_that) {
case _LoadFileContent():
return loadFileContent(_that);case _ChangePage():
return changePage(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _LoadFileContent value)?  loadFileContent,TResult? Function( _ChangePage value)?  changePage,}){
final _that = this;
switch (_that) {
case _LoadFileContent() when loadFileContent != null:
return loadFileContent(_that);case _ChangePage() when changePage != null:
return changePage(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( String sheetId,  String rawData)?  loadFileContent,TResult Function( int page)?  changePage,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LoadFileContent() when loadFileContent != null:
return loadFileContent(_that.sheetId,_that.rawData);case _ChangePage() when changePage != null:
return changePage(_that.page);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( String sheetId,  String rawData)  loadFileContent,required TResult Function( int page)  changePage,}) {final _that = this;
switch (_that) {
case _LoadFileContent():
return loadFileContent(_that.sheetId,_that.rawData);case _ChangePage():
return changePage(_that.page);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( String sheetId,  String rawData)?  loadFileContent,TResult? Function( int page)?  changePage,}) {final _that = this;
switch (_that) {
case _LoadFileContent() when loadFileContent != null:
return loadFileContent(_that.sheetId,_that.rawData);case _ChangePage() when changePage != null:
return changePage(_that.page);case _:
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


class _ChangePage implements SheetMusicEvent {
  const _ChangePage(this.page);
  

 final  int page;

/// Create a copy of SheetMusicEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ChangePageCopyWith<_ChangePage> get copyWith => __$ChangePageCopyWithImpl<_ChangePage>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ChangePage&&(identical(other.page, page) || other.page == page));
}


@override
int get hashCode => Object.hash(runtimeType,page);

@override
String toString() {
  return 'SheetMusicEvent.changePage(page: $page)';
}


}

/// @nodoc
abstract mixin class _$ChangePageCopyWith<$Res> implements $SheetMusicEventCopyWith<$Res> {
  factory _$ChangePageCopyWith(_ChangePage value, $Res Function(_ChangePage) _then) = __$ChangePageCopyWithImpl;
@useResult
$Res call({
 int page
});




}
/// @nodoc
class __$ChangePageCopyWithImpl<$Res>
    implements _$ChangePageCopyWith<$Res> {
  __$ChangePageCopyWithImpl(this._self, this._then);

  final _ChangePage _self;
  final $Res Function(_ChangePage) _then;

/// Create a copy of SheetMusicEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? page = null,}) {
  return _then(_ChangePage(
null == page ? _self.page : page // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
