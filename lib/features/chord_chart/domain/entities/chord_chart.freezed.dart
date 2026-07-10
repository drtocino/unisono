// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'chord_chart.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ChordChart {

 List<Section> get sections;
/// Create a copy of ChordChart
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ChordChartCopyWith<ChordChart> get copyWith => _$ChordChartCopyWithImpl<ChordChart>(this as ChordChart, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ChordChart&&const DeepCollectionEquality().equals(other.sections, sections));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(sections));

@override
String toString() {
  return 'ChordChart(sections: $sections)';
}


}

/// @nodoc
abstract mixin class $ChordChartCopyWith<$Res>  {
  factory $ChordChartCopyWith(ChordChart value, $Res Function(ChordChart) _then) = _$ChordChartCopyWithImpl;
@useResult
$Res call({
 List<Section> sections
});




}
/// @nodoc
class _$ChordChartCopyWithImpl<$Res>
    implements $ChordChartCopyWith<$Res> {
  _$ChordChartCopyWithImpl(this._self, this._then);

  final ChordChart _self;
  final $Res Function(ChordChart) _then;

/// Create a copy of ChordChart
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? sections = null,}) {
  return _then(_self.copyWith(
sections: null == sections ? _self.sections : sections // ignore: cast_nullable_to_non_nullable
as List<Section>,
  ));
}

}


/// Adds pattern-matching-related methods to [ChordChart].
extension ChordChartPatterns on ChordChart {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ChordChart value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ChordChart() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ChordChart value)  $default,){
final _that = this;
switch (_that) {
case _ChordChart():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ChordChart value)?  $default,){
final _that = this;
switch (_that) {
case _ChordChart() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<Section> sections)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ChordChart() when $default != null:
return $default(_that.sections);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<Section> sections)  $default,) {final _that = this;
switch (_that) {
case _ChordChart():
return $default(_that.sections);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<Section> sections)?  $default,) {final _that = this;
switch (_that) {
case _ChordChart() when $default != null:
return $default(_that.sections);case _:
  return null;

}
}

}

/// @nodoc


class _ChordChart implements ChordChart {
  const _ChordChart({final  List<Section> sections = const []}): _sections = sections;
  

 final  List<Section> _sections;
@override@JsonKey() List<Section> get sections {
  if (_sections is EqualUnmodifiableListView) return _sections;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_sections);
}


/// Create a copy of ChordChart
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ChordChartCopyWith<_ChordChart> get copyWith => __$ChordChartCopyWithImpl<_ChordChart>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ChordChart&&const DeepCollectionEquality().equals(other._sections, _sections));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_sections));

@override
String toString() {
  return 'ChordChart(sections: $sections)';
}


}

/// @nodoc
abstract mixin class _$ChordChartCopyWith<$Res> implements $ChordChartCopyWith<$Res> {
  factory _$ChordChartCopyWith(_ChordChart value, $Res Function(_ChordChart) _then) = __$ChordChartCopyWithImpl;
@override @useResult
$Res call({
 List<Section> sections
});




}
/// @nodoc
class __$ChordChartCopyWithImpl<$Res>
    implements _$ChordChartCopyWith<$Res> {
  __$ChordChartCopyWithImpl(this._self, this._then);

  final _ChordChart _self;
  final $Res Function(_ChordChart) _then;

/// Create a copy of ChordChart
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? sections = null,}) {
  return _then(_ChordChart(
sections: null == sections ? _self._sections : sections // ignore: cast_nullable_to_non_nullable
as List<Section>,
  ));
}


}

/// @nodoc
mixin _$Section {

 String? get title; List<ChordLine> get lines;
/// Create a copy of Section
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SectionCopyWith<Section> get copyWith => _$SectionCopyWithImpl<Section>(this as Section, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Section&&(identical(other.title, title) || other.title == title)&&const DeepCollectionEquality().equals(other.lines, lines));
}


@override
int get hashCode => Object.hash(runtimeType,title,const DeepCollectionEquality().hash(lines));

@override
String toString() {
  return 'Section(title: $title, lines: $lines)';
}


}

/// @nodoc
abstract mixin class $SectionCopyWith<$Res>  {
  factory $SectionCopyWith(Section value, $Res Function(Section) _then) = _$SectionCopyWithImpl;
@useResult
$Res call({
 String? title, List<ChordLine> lines
});




}
/// @nodoc
class _$SectionCopyWithImpl<$Res>
    implements $SectionCopyWith<$Res> {
  _$SectionCopyWithImpl(this._self, this._then);

  final Section _self;
  final $Res Function(Section) _then;

/// Create a copy of Section
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? title = freezed,Object? lines = null,}) {
  return _then(_self.copyWith(
title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,lines: null == lines ? _self.lines : lines // ignore: cast_nullable_to_non_nullable
as List<ChordLine>,
  ));
}

}


/// Adds pattern-matching-related methods to [Section].
extension SectionPatterns on Section {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Section value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Section() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Section value)  $default,){
final _that = this;
switch (_that) {
case _Section():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Section value)?  $default,){
final _that = this;
switch (_that) {
case _Section() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? title,  List<ChordLine> lines)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Section() when $default != null:
return $default(_that.title,_that.lines);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? title,  List<ChordLine> lines)  $default,) {final _that = this;
switch (_that) {
case _Section():
return $default(_that.title,_that.lines);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? title,  List<ChordLine> lines)?  $default,) {final _that = this;
switch (_that) {
case _Section() when $default != null:
return $default(_that.title,_that.lines);case _:
  return null;

}
}

}

/// @nodoc


class _Section implements Section {
  const _Section({this.title, final  List<ChordLine> lines = const []}): _lines = lines;
  

@override final  String? title;
 final  List<ChordLine> _lines;
@override@JsonKey() List<ChordLine> get lines {
  if (_lines is EqualUnmodifiableListView) return _lines;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_lines);
}


/// Create a copy of Section
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SectionCopyWith<_Section> get copyWith => __$SectionCopyWithImpl<_Section>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Section&&(identical(other.title, title) || other.title == title)&&const DeepCollectionEquality().equals(other._lines, _lines));
}


@override
int get hashCode => Object.hash(runtimeType,title,const DeepCollectionEquality().hash(_lines));

@override
String toString() {
  return 'Section(title: $title, lines: $lines)';
}


}

/// @nodoc
abstract mixin class _$SectionCopyWith<$Res> implements $SectionCopyWith<$Res> {
  factory _$SectionCopyWith(_Section value, $Res Function(_Section) _then) = __$SectionCopyWithImpl;
@override @useResult
$Res call({
 String? title, List<ChordLine> lines
});




}
/// @nodoc
class __$SectionCopyWithImpl<$Res>
    implements _$SectionCopyWith<$Res> {
  __$SectionCopyWithImpl(this._self, this._then);

  final _Section _self;
  final $Res Function(_Section) _then;

/// Create a copy of Section
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? title = freezed,Object? lines = null,}) {
  return _then(_Section(
title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,lines: null == lines ? _self._lines : lines // ignore: cast_nullable_to_non_nullable
as List<ChordLine>,
  ));
}


}

/// @nodoc
mixin _$ChordLine {

 String get lyrics; List<ChordPosition> get chords;
/// Create a copy of ChordLine
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ChordLineCopyWith<ChordLine> get copyWith => _$ChordLineCopyWithImpl<ChordLine>(this as ChordLine, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ChordLine&&(identical(other.lyrics, lyrics) || other.lyrics == lyrics)&&const DeepCollectionEquality().equals(other.chords, chords));
}


@override
int get hashCode => Object.hash(runtimeType,lyrics,const DeepCollectionEquality().hash(chords));

@override
String toString() {
  return 'ChordLine(lyrics: $lyrics, chords: $chords)';
}


}

/// @nodoc
abstract mixin class $ChordLineCopyWith<$Res>  {
  factory $ChordLineCopyWith(ChordLine value, $Res Function(ChordLine) _then) = _$ChordLineCopyWithImpl;
@useResult
$Res call({
 String lyrics, List<ChordPosition> chords
});




}
/// @nodoc
class _$ChordLineCopyWithImpl<$Res>
    implements $ChordLineCopyWith<$Res> {
  _$ChordLineCopyWithImpl(this._self, this._then);

  final ChordLine _self;
  final $Res Function(ChordLine) _then;

/// Create a copy of ChordLine
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? lyrics = null,Object? chords = null,}) {
  return _then(_self.copyWith(
lyrics: null == lyrics ? _self.lyrics : lyrics // ignore: cast_nullable_to_non_nullable
as String,chords: null == chords ? _self.chords : chords // ignore: cast_nullable_to_non_nullable
as List<ChordPosition>,
  ));
}

}


/// Adds pattern-matching-related methods to [ChordLine].
extension ChordLinePatterns on ChordLine {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ChordLine value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ChordLine() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ChordLine value)  $default,){
final _that = this;
switch (_that) {
case _ChordLine():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ChordLine value)?  $default,){
final _that = this;
switch (_that) {
case _ChordLine() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String lyrics,  List<ChordPosition> chords)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ChordLine() when $default != null:
return $default(_that.lyrics,_that.chords);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String lyrics,  List<ChordPosition> chords)  $default,) {final _that = this;
switch (_that) {
case _ChordLine():
return $default(_that.lyrics,_that.chords);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String lyrics,  List<ChordPosition> chords)?  $default,) {final _that = this;
switch (_that) {
case _ChordLine() when $default != null:
return $default(_that.lyrics,_that.chords);case _:
  return null;

}
}

}

/// @nodoc


class _ChordLine implements ChordLine {
  const _ChordLine({this.lyrics = '', final  List<ChordPosition> chords = const []}): _chords = chords;
  

@override@JsonKey() final  String lyrics;
 final  List<ChordPosition> _chords;
@override@JsonKey() List<ChordPosition> get chords {
  if (_chords is EqualUnmodifiableListView) return _chords;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_chords);
}


/// Create a copy of ChordLine
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ChordLineCopyWith<_ChordLine> get copyWith => __$ChordLineCopyWithImpl<_ChordLine>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ChordLine&&(identical(other.lyrics, lyrics) || other.lyrics == lyrics)&&const DeepCollectionEquality().equals(other._chords, _chords));
}


@override
int get hashCode => Object.hash(runtimeType,lyrics,const DeepCollectionEquality().hash(_chords));

@override
String toString() {
  return 'ChordLine(lyrics: $lyrics, chords: $chords)';
}


}

/// @nodoc
abstract mixin class _$ChordLineCopyWith<$Res> implements $ChordLineCopyWith<$Res> {
  factory _$ChordLineCopyWith(_ChordLine value, $Res Function(_ChordLine) _then) = __$ChordLineCopyWithImpl;
@override @useResult
$Res call({
 String lyrics, List<ChordPosition> chords
});




}
/// @nodoc
class __$ChordLineCopyWithImpl<$Res>
    implements _$ChordLineCopyWith<$Res> {
  __$ChordLineCopyWithImpl(this._self, this._then);

  final _ChordLine _self;
  final $Res Function(_ChordLine) _then;

/// Create a copy of ChordLine
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? lyrics = null,Object? chords = null,}) {
  return _then(_ChordLine(
lyrics: null == lyrics ? _self.lyrics : lyrics // ignore: cast_nullable_to_non_nullable
as String,chords: null == chords ? _self._chords : chords // ignore: cast_nullable_to_non_nullable
as List<ChordPosition>,
  ));
}


}

/// @nodoc
mixin _$ChordPosition {

 String get chord; int get position;
/// Create a copy of ChordPosition
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ChordPositionCopyWith<ChordPosition> get copyWith => _$ChordPositionCopyWithImpl<ChordPosition>(this as ChordPosition, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ChordPosition&&(identical(other.chord, chord) || other.chord == chord)&&(identical(other.position, position) || other.position == position));
}


@override
int get hashCode => Object.hash(runtimeType,chord,position);

@override
String toString() {
  return 'ChordPosition(chord: $chord, position: $position)';
}


}

/// @nodoc
abstract mixin class $ChordPositionCopyWith<$Res>  {
  factory $ChordPositionCopyWith(ChordPosition value, $Res Function(ChordPosition) _then) = _$ChordPositionCopyWithImpl;
@useResult
$Res call({
 String chord, int position
});




}
/// @nodoc
class _$ChordPositionCopyWithImpl<$Res>
    implements $ChordPositionCopyWith<$Res> {
  _$ChordPositionCopyWithImpl(this._self, this._then);

  final ChordPosition _self;
  final $Res Function(ChordPosition) _then;

/// Create a copy of ChordPosition
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? chord = null,Object? position = null,}) {
  return _then(_self.copyWith(
chord: null == chord ? _self.chord : chord // ignore: cast_nullable_to_non_nullable
as String,position: null == position ? _self.position : position // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [ChordPosition].
extension ChordPositionPatterns on ChordPosition {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ChordPosition value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ChordPosition() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ChordPosition value)  $default,){
final _that = this;
switch (_that) {
case _ChordPosition():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ChordPosition value)?  $default,){
final _that = this;
switch (_that) {
case _ChordPosition() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String chord,  int position)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ChordPosition() when $default != null:
return $default(_that.chord,_that.position);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String chord,  int position)  $default,) {final _that = this;
switch (_that) {
case _ChordPosition():
return $default(_that.chord,_that.position);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String chord,  int position)?  $default,) {final _that = this;
switch (_that) {
case _ChordPosition() when $default != null:
return $default(_that.chord,_that.position);case _:
  return null;

}
}

}

/// @nodoc


class _ChordPosition implements ChordPosition {
  const _ChordPosition({required this.chord, required this.position});
  

@override final  String chord;
@override final  int position;

/// Create a copy of ChordPosition
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ChordPositionCopyWith<_ChordPosition> get copyWith => __$ChordPositionCopyWithImpl<_ChordPosition>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ChordPosition&&(identical(other.chord, chord) || other.chord == chord)&&(identical(other.position, position) || other.position == position));
}


@override
int get hashCode => Object.hash(runtimeType,chord,position);

@override
String toString() {
  return 'ChordPosition(chord: $chord, position: $position)';
}


}

/// @nodoc
abstract mixin class _$ChordPositionCopyWith<$Res> implements $ChordPositionCopyWith<$Res> {
  factory _$ChordPositionCopyWith(_ChordPosition value, $Res Function(_ChordPosition) _then) = __$ChordPositionCopyWithImpl;
@override @useResult
$Res call({
 String chord, int position
});




}
/// @nodoc
class __$ChordPositionCopyWithImpl<$Res>
    implements _$ChordPositionCopyWith<$Res> {
  __$ChordPositionCopyWithImpl(this._self, this._then);

  final _ChordPosition _self;
  final $Res Function(_ChordPosition) _then;

/// Create a copy of ChordPosition
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? chord = null,Object? position = null,}) {
  return _then(_ChordPosition(
chord: null == chord ? _self.chord : chord // ignore: cast_nullable_to_non_nullable
as String,position: null == position ? _self.position : position // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
