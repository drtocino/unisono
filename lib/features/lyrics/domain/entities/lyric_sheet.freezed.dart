// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'lyric_sheet.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$LyricSheet {

 List<LyricSection> get sections;
/// Create a copy of LyricSheet
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LyricSheetCopyWith<LyricSheet> get copyWith => _$LyricSheetCopyWithImpl<LyricSheet>(this as LyricSheet, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LyricSheet&&const DeepCollectionEquality().equals(other.sections, sections));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(sections));

@override
String toString() {
  return 'LyricSheet(sections: $sections)';
}


}

/// @nodoc
abstract mixin class $LyricSheetCopyWith<$Res>  {
  factory $LyricSheetCopyWith(LyricSheet value, $Res Function(LyricSheet) _then) = _$LyricSheetCopyWithImpl;
@useResult
$Res call({
 List<LyricSection> sections
});




}
/// @nodoc
class _$LyricSheetCopyWithImpl<$Res>
    implements $LyricSheetCopyWith<$Res> {
  _$LyricSheetCopyWithImpl(this._self, this._then);

  final LyricSheet _self;
  final $Res Function(LyricSheet) _then;

/// Create a copy of LyricSheet
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? sections = null,}) {
  return _then(_self.copyWith(
sections: null == sections ? _self.sections : sections // ignore: cast_nullable_to_non_nullable
as List<LyricSection>,
  ));
}

}


/// Adds pattern-matching-related methods to [LyricSheet].
extension LyricSheetPatterns on LyricSheet {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LyricSheet value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LyricSheet() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LyricSheet value)  $default,){
final _that = this;
switch (_that) {
case _LyricSheet():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LyricSheet value)?  $default,){
final _that = this;
switch (_that) {
case _LyricSheet() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<LyricSection> sections)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LyricSheet() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<LyricSection> sections)  $default,) {final _that = this;
switch (_that) {
case _LyricSheet():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<LyricSection> sections)?  $default,) {final _that = this;
switch (_that) {
case _LyricSheet() when $default != null:
return $default(_that.sections);case _:
  return null;

}
}

}

/// @nodoc


class _LyricSheet implements LyricSheet {
  const _LyricSheet({final  List<LyricSection> sections = const []}): _sections = sections;
  

 final  List<LyricSection> _sections;
@override@JsonKey() List<LyricSection> get sections {
  if (_sections is EqualUnmodifiableListView) return _sections;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_sections);
}


/// Create a copy of LyricSheet
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LyricSheetCopyWith<_LyricSheet> get copyWith => __$LyricSheetCopyWithImpl<_LyricSheet>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _LyricSheet&&const DeepCollectionEquality().equals(other._sections, _sections));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_sections));

@override
String toString() {
  return 'LyricSheet(sections: $sections)';
}


}

/// @nodoc
abstract mixin class _$LyricSheetCopyWith<$Res> implements $LyricSheetCopyWith<$Res> {
  factory _$LyricSheetCopyWith(_LyricSheet value, $Res Function(_LyricSheet) _then) = __$LyricSheetCopyWithImpl;
@override @useResult
$Res call({
 List<LyricSection> sections
});




}
/// @nodoc
class __$LyricSheetCopyWithImpl<$Res>
    implements _$LyricSheetCopyWith<$Res> {
  __$LyricSheetCopyWithImpl(this._self, this._then);

  final _LyricSheet _self;
  final $Res Function(_LyricSheet) _then;

/// Create a copy of LyricSheet
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? sections = null,}) {
  return _then(_LyricSheet(
sections: null == sections ? _self._sections : sections // ignore: cast_nullable_to_non_nullable
as List<LyricSection>,
  ));
}


}

/// @nodoc
mixin _$LyricSection {

 String? get title; int get repetitions; List<String> get lines;
/// Create a copy of LyricSection
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LyricSectionCopyWith<LyricSection> get copyWith => _$LyricSectionCopyWithImpl<LyricSection>(this as LyricSection, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LyricSection&&(identical(other.title, title) || other.title == title)&&(identical(other.repetitions, repetitions) || other.repetitions == repetitions)&&const DeepCollectionEquality().equals(other.lines, lines));
}


@override
int get hashCode => Object.hash(runtimeType,title,repetitions,const DeepCollectionEquality().hash(lines));

@override
String toString() {
  return 'LyricSection(title: $title, repetitions: $repetitions, lines: $lines)';
}


}

/// @nodoc
abstract mixin class $LyricSectionCopyWith<$Res>  {
  factory $LyricSectionCopyWith(LyricSection value, $Res Function(LyricSection) _then) = _$LyricSectionCopyWithImpl;
@useResult
$Res call({
 String? title, int repetitions, List<String> lines
});




}
/// @nodoc
class _$LyricSectionCopyWithImpl<$Res>
    implements $LyricSectionCopyWith<$Res> {
  _$LyricSectionCopyWithImpl(this._self, this._then);

  final LyricSection _self;
  final $Res Function(LyricSection) _then;

/// Create a copy of LyricSection
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? title = freezed,Object? repetitions = null,Object? lines = null,}) {
  return _then(_self.copyWith(
title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,repetitions: null == repetitions ? _self.repetitions : repetitions // ignore: cast_nullable_to_non_nullable
as int,lines: null == lines ? _self.lines : lines // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}

}


/// Adds pattern-matching-related methods to [LyricSection].
extension LyricSectionPatterns on LyricSection {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LyricSection value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LyricSection() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LyricSection value)  $default,){
final _that = this;
switch (_that) {
case _LyricSection():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LyricSection value)?  $default,){
final _that = this;
switch (_that) {
case _LyricSection() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? title,  int repetitions,  List<String> lines)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LyricSection() when $default != null:
return $default(_that.title,_that.repetitions,_that.lines);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? title,  int repetitions,  List<String> lines)  $default,) {final _that = this;
switch (_that) {
case _LyricSection():
return $default(_that.title,_that.repetitions,_that.lines);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? title,  int repetitions,  List<String> lines)?  $default,) {final _that = this;
switch (_that) {
case _LyricSection() when $default != null:
return $default(_that.title,_that.repetitions,_that.lines);case _:
  return null;

}
}

}

/// @nodoc


class _LyricSection implements LyricSection {
  const _LyricSection({this.title, this.repetitions = 1, final  List<String> lines = const []}): _lines = lines;
  

@override final  String? title;
@override@JsonKey() final  int repetitions;
 final  List<String> _lines;
@override@JsonKey() List<String> get lines {
  if (_lines is EqualUnmodifiableListView) return _lines;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_lines);
}


/// Create a copy of LyricSection
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LyricSectionCopyWith<_LyricSection> get copyWith => __$LyricSectionCopyWithImpl<_LyricSection>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _LyricSection&&(identical(other.title, title) || other.title == title)&&(identical(other.repetitions, repetitions) || other.repetitions == repetitions)&&const DeepCollectionEquality().equals(other._lines, _lines));
}


@override
int get hashCode => Object.hash(runtimeType,title,repetitions,const DeepCollectionEquality().hash(_lines));

@override
String toString() {
  return 'LyricSection(title: $title, repetitions: $repetitions, lines: $lines)';
}


}

/// @nodoc
abstract mixin class _$LyricSectionCopyWith<$Res> implements $LyricSectionCopyWith<$Res> {
  factory _$LyricSectionCopyWith(_LyricSection value, $Res Function(_LyricSection) _then) = __$LyricSectionCopyWithImpl;
@override @useResult
$Res call({
 String? title, int repetitions, List<String> lines
});




}
/// @nodoc
class __$LyricSectionCopyWithImpl<$Res>
    implements _$LyricSectionCopyWith<$Res> {
  __$LyricSectionCopyWithImpl(this._self, this._then);

  final _LyricSection _self;
  final $Res Function(_LyricSection) _then;

/// Create a copy of LyricSection
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? title = freezed,Object? repetitions = null,Object? lines = null,}) {
  return _then(_LyricSection(
title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,repetitions: null == repetitions ? _self.repetitions : repetitions // ignore: cast_nullable_to_non_nullable
as int,lines: null == lines ? _self._lines : lines // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}

// dart format on
