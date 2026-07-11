// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'annotation.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$Annotation {

 String get id; int get page;
/// Create a copy of Annotation
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AnnotationCopyWith<Annotation> get copyWith => _$AnnotationCopyWithImpl<Annotation>(this as Annotation, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Annotation&&(identical(other.id, id) || other.id == id)&&(identical(other.page, page) || other.page == page));
}


@override
int get hashCode => Object.hash(runtimeType,id,page);

@override
String toString() {
  return 'Annotation(id: $id, page: $page)';
}


}

/// @nodoc
abstract mixin class $AnnotationCopyWith<$Res>  {
  factory $AnnotationCopyWith(Annotation value, $Res Function(Annotation) _then) = _$AnnotationCopyWithImpl;
@useResult
$Res call({
 String id, int page
});




}
/// @nodoc
class _$AnnotationCopyWithImpl<$Res>
    implements $AnnotationCopyWith<$Res> {
  _$AnnotationCopyWithImpl(this._self, this._then);

  final Annotation _self;
  final $Res Function(Annotation) _then;

/// Create a copy of Annotation
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? page = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,page: null == page ? _self.page : page // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [Annotation].
extension AnnotationPatterns on Annotation {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( TextAnnotation value)?  text,TResult Function( StrokeAnnotation value)?  stroke,required TResult orElse(),}){
final _that = this;
switch (_that) {
case TextAnnotation() when text != null:
return text(_that);case StrokeAnnotation() when stroke != null:
return stroke(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( TextAnnotation value)  text,required TResult Function( StrokeAnnotation value)  stroke,}){
final _that = this;
switch (_that) {
case TextAnnotation():
return text(_that);case StrokeAnnotation():
return stroke(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( TextAnnotation value)?  text,TResult? Function( StrokeAnnotation value)?  stroke,}){
final _that = this;
switch (_that) {
case TextAnnotation() when text != null:
return text(_that);case StrokeAnnotation() when stroke != null:
return stroke(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( String id,  String text,  Offset position,  int page)?  text,TResult Function( String id,  List<Offset> points,  Color color,  double strokeWidth,  int page)?  stroke,required TResult orElse(),}) {final _that = this;
switch (_that) {
case TextAnnotation() when text != null:
return text(_that.id,_that.text,_that.position,_that.page);case StrokeAnnotation() when stroke != null:
return stroke(_that.id,_that.points,_that.color,_that.strokeWidth,_that.page);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( String id,  String text,  Offset position,  int page)  text,required TResult Function( String id,  List<Offset> points,  Color color,  double strokeWidth,  int page)  stroke,}) {final _that = this;
switch (_that) {
case TextAnnotation():
return text(_that.id,_that.text,_that.position,_that.page);case StrokeAnnotation():
return stroke(_that.id,_that.points,_that.color,_that.strokeWidth,_that.page);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( String id,  String text,  Offset position,  int page)?  text,TResult? Function( String id,  List<Offset> points,  Color color,  double strokeWidth,  int page)?  stroke,}) {final _that = this;
switch (_that) {
case TextAnnotation() when text != null:
return text(_that.id,_that.text,_that.position,_that.page);case StrokeAnnotation() when stroke != null:
return stroke(_that.id,_that.points,_that.color,_that.strokeWidth,_that.page);case _:
  return null;

}
}

}

/// @nodoc


class TextAnnotation implements Annotation {
  const TextAnnotation({required this.id, required this.text, required this.position, required this.page});
  

@override final  String id;
 final  String text;
 final  Offset position;
@override final  int page;

/// Create a copy of Annotation
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TextAnnotationCopyWith<TextAnnotation> get copyWith => _$TextAnnotationCopyWithImpl<TextAnnotation>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TextAnnotation&&(identical(other.id, id) || other.id == id)&&(identical(other.text, text) || other.text == text)&&(identical(other.position, position) || other.position == position)&&(identical(other.page, page) || other.page == page));
}


@override
int get hashCode => Object.hash(runtimeType,id,text,position,page);

@override
String toString() {
  return 'Annotation.text(id: $id, text: $text, position: $position, page: $page)';
}


}

/// @nodoc
abstract mixin class $TextAnnotationCopyWith<$Res> implements $AnnotationCopyWith<$Res> {
  factory $TextAnnotationCopyWith(TextAnnotation value, $Res Function(TextAnnotation) _then) = _$TextAnnotationCopyWithImpl;
@override @useResult
$Res call({
 String id, String text, Offset position, int page
});




}
/// @nodoc
class _$TextAnnotationCopyWithImpl<$Res>
    implements $TextAnnotationCopyWith<$Res> {
  _$TextAnnotationCopyWithImpl(this._self, this._then);

  final TextAnnotation _self;
  final $Res Function(TextAnnotation) _then;

/// Create a copy of Annotation
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? text = null,Object? position = null,Object? page = null,}) {
  return _then(TextAnnotation(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,text: null == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as String,position: null == position ? _self.position : position // ignore: cast_nullable_to_non_nullable
as Offset,page: null == page ? _self.page : page // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class StrokeAnnotation implements Annotation {
  const StrokeAnnotation({required this.id, required final  List<Offset> points, required this.color, required this.strokeWidth, required this.page}): _points = points;
  

@override final  String id;
 final  List<Offset> _points;
 List<Offset> get points {
  if (_points is EqualUnmodifiableListView) return _points;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_points);
}

 final  Color color;
 final  double strokeWidth;
@override final  int page;

/// Create a copy of Annotation
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StrokeAnnotationCopyWith<StrokeAnnotation> get copyWith => _$StrokeAnnotationCopyWithImpl<StrokeAnnotation>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StrokeAnnotation&&(identical(other.id, id) || other.id == id)&&const DeepCollectionEquality().equals(other._points, _points)&&(identical(other.color, color) || other.color == color)&&(identical(other.strokeWidth, strokeWidth) || other.strokeWidth == strokeWidth)&&(identical(other.page, page) || other.page == page));
}


@override
int get hashCode => Object.hash(runtimeType,id,const DeepCollectionEquality().hash(_points),color,strokeWidth,page);

@override
String toString() {
  return 'Annotation.stroke(id: $id, points: $points, color: $color, strokeWidth: $strokeWidth, page: $page)';
}


}

/// @nodoc
abstract mixin class $StrokeAnnotationCopyWith<$Res> implements $AnnotationCopyWith<$Res> {
  factory $StrokeAnnotationCopyWith(StrokeAnnotation value, $Res Function(StrokeAnnotation) _then) = _$StrokeAnnotationCopyWithImpl;
@override @useResult
$Res call({
 String id, List<Offset> points, Color color, double strokeWidth, int page
});




}
/// @nodoc
class _$StrokeAnnotationCopyWithImpl<$Res>
    implements $StrokeAnnotationCopyWith<$Res> {
  _$StrokeAnnotationCopyWithImpl(this._self, this._then);

  final StrokeAnnotation _self;
  final $Res Function(StrokeAnnotation) _then;

/// Create a copy of Annotation
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? points = null,Object? color = null,Object? strokeWidth = null,Object? page = null,}) {
  return _then(StrokeAnnotation(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,points: null == points ? _self._points : points // ignore: cast_nullable_to_non_nullable
as List<Offset>,color: null == color ? _self.color : color // ignore: cast_nullable_to_non_nullable
as Color,strokeWidth: null == strokeWidth ? _self.strokeWidth : strokeWidth // ignore: cast_nullable_to_non_nullable
as double,page: null == page ? _self.page : page // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc
mixin _$SheetMusic {

 String get id; String get title; String get data;// The raw MusicXML/MEI data or path
 int get totalPages; List<Annotation> get annotations;
/// Create a copy of SheetMusic
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SheetMusicCopyWith<SheetMusic> get copyWith => _$SheetMusicCopyWithImpl<SheetMusic>(this as SheetMusic, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SheetMusic&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.data, data) || other.data == data)&&(identical(other.totalPages, totalPages) || other.totalPages == totalPages)&&const DeepCollectionEquality().equals(other.annotations, annotations));
}


@override
int get hashCode => Object.hash(runtimeType,id,title,data,totalPages,const DeepCollectionEquality().hash(annotations));

@override
String toString() {
  return 'SheetMusic(id: $id, title: $title, data: $data, totalPages: $totalPages, annotations: $annotations)';
}


}

/// @nodoc
abstract mixin class $SheetMusicCopyWith<$Res>  {
  factory $SheetMusicCopyWith(SheetMusic value, $Res Function(SheetMusic) _then) = _$SheetMusicCopyWithImpl;
@useResult
$Res call({
 String id, String title, String data, int totalPages, List<Annotation> annotations
});




}
/// @nodoc
class _$SheetMusicCopyWithImpl<$Res>
    implements $SheetMusicCopyWith<$Res> {
  _$SheetMusicCopyWithImpl(this._self, this._then);

  final SheetMusic _self;
  final $Res Function(SheetMusic) _then;

/// Create a copy of SheetMusic
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? title = null,Object? data = null,Object? totalPages = null,Object? annotations = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,data: null == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as String,totalPages: null == totalPages ? _self.totalPages : totalPages // ignore: cast_nullable_to_non_nullable
as int,annotations: null == annotations ? _self.annotations : annotations // ignore: cast_nullable_to_non_nullable
as List<Annotation>,
  ));
}

}


/// Adds pattern-matching-related methods to [SheetMusic].
extension SheetMusicPatterns on SheetMusic {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SheetMusic value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SheetMusic() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SheetMusic value)  $default,){
final _that = this;
switch (_that) {
case _SheetMusic():
return $default(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SheetMusic value)?  $default,){
final _that = this;
switch (_that) {
case _SheetMusic() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String title,  String data,  int totalPages,  List<Annotation> annotations)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SheetMusic() when $default != null:
return $default(_that.id,_that.title,_that.data,_that.totalPages,_that.annotations);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String title,  String data,  int totalPages,  List<Annotation> annotations)  $default,) {final _that = this;
switch (_that) {
case _SheetMusic():
return $default(_that.id,_that.title,_that.data,_that.totalPages,_that.annotations);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String title,  String data,  int totalPages,  List<Annotation> annotations)?  $default,) {final _that = this;
switch (_that) {
case _SheetMusic() when $default != null:
return $default(_that.id,_that.title,_that.data,_that.totalPages,_that.annotations);case _:
  return null;

}
}

}

/// @nodoc


class _SheetMusic implements SheetMusic {
  const _SheetMusic({required this.id, required this.title, required this.data, required this.totalPages, final  List<Annotation> annotations = const []}): _annotations = annotations;
  

@override final  String id;
@override final  String title;
@override final  String data;
// The raw MusicXML/MEI data or path
@override final  int totalPages;
 final  List<Annotation> _annotations;
@override@JsonKey() List<Annotation> get annotations {
  if (_annotations is EqualUnmodifiableListView) return _annotations;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_annotations);
}


/// Create a copy of SheetMusic
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SheetMusicCopyWith<_SheetMusic> get copyWith => __$SheetMusicCopyWithImpl<_SheetMusic>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SheetMusic&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.data, data) || other.data == data)&&(identical(other.totalPages, totalPages) || other.totalPages == totalPages)&&const DeepCollectionEquality().equals(other._annotations, _annotations));
}


@override
int get hashCode => Object.hash(runtimeType,id,title,data,totalPages,const DeepCollectionEquality().hash(_annotations));

@override
String toString() {
  return 'SheetMusic(id: $id, title: $title, data: $data, totalPages: $totalPages, annotations: $annotations)';
}


}

/// @nodoc
abstract mixin class _$SheetMusicCopyWith<$Res> implements $SheetMusicCopyWith<$Res> {
  factory _$SheetMusicCopyWith(_SheetMusic value, $Res Function(_SheetMusic) _then) = __$SheetMusicCopyWithImpl;
@override @useResult
$Res call({
 String id, String title, String data, int totalPages, List<Annotation> annotations
});




}
/// @nodoc
class __$SheetMusicCopyWithImpl<$Res>
    implements _$SheetMusicCopyWith<$Res> {
  __$SheetMusicCopyWithImpl(this._self, this._then);

  final _SheetMusic _self;
  final $Res Function(_SheetMusic) _then;

/// Create a copy of SheetMusic
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? title = null,Object? data = null,Object? totalPages = null,Object? annotations = null,}) {
  return _then(_SheetMusic(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,data: null == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as String,totalPages: null == totalPages ? _self.totalPages : totalPages // ignore: cast_nullable_to_non_nullable
as int,annotations: null == annotations ? _self._annotations : annotations // ignore: cast_nullable_to_non_nullable
as List<Annotation>,
  ));
}


}

// dart format on
