// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'song_format.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$SongFormat {

 String get id; String get songId; String get formatType; String get content; String? get metadata; String get syncStatus; int get version;
/// Create a copy of SongFormat
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SongFormatCopyWith<SongFormat> get copyWith => _$SongFormatCopyWithImpl<SongFormat>(this as SongFormat, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SongFormat&&(identical(other.id, id) || other.id == id)&&(identical(other.songId, songId) || other.songId == songId)&&(identical(other.formatType, formatType) || other.formatType == formatType)&&(identical(other.content, content) || other.content == content)&&(identical(other.metadata, metadata) || other.metadata == metadata)&&(identical(other.syncStatus, syncStatus) || other.syncStatus == syncStatus)&&(identical(other.version, version) || other.version == version));
}


@override
int get hashCode => Object.hash(runtimeType,id,songId,formatType,content,metadata,syncStatus,version);

@override
String toString() {
  return 'SongFormat(id: $id, songId: $songId, formatType: $formatType, content: $content, metadata: $metadata, syncStatus: $syncStatus, version: $version)';
}


}

/// @nodoc
abstract mixin class $SongFormatCopyWith<$Res>  {
  factory $SongFormatCopyWith(SongFormat value, $Res Function(SongFormat) _then) = _$SongFormatCopyWithImpl;
@useResult
$Res call({
 String id, String songId, String formatType, String content, String? metadata, String syncStatus, int version
});




}
/// @nodoc
class _$SongFormatCopyWithImpl<$Res>
    implements $SongFormatCopyWith<$Res> {
  _$SongFormatCopyWithImpl(this._self, this._then);

  final SongFormat _self;
  final $Res Function(SongFormat) _then;

/// Create a copy of SongFormat
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? songId = null,Object? formatType = null,Object? content = null,Object? metadata = freezed,Object? syncStatus = null,Object? version = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,songId: null == songId ? _self.songId : songId // ignore: cast_nullable_to_non_nullable
as String,formatType: null == formatType ? _self.formatType : formatType // ignore: cast_nullable_to_non_nullable
as String,content: null == content ? _self.content : content // ignore: cast_nullable_to_non_nullable
as String,metadata: freezed == metadata ? _self.metadata : metadata // ignore: cast_nullable_to_non_nullable
as String?,syncStatus: null == syncStatus ? _self.syncStatus : syncStatus // ignore: cast_nullable_to_non_nullable
as String,version: null == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [SongFormat].
extension SongFormatPatterns on SongFormat {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SongFormat value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SongFormat() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SongFormat value)  $default,){
final _that = this;
switch (_that) {
case _SongFormat():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SongFormat value)?  $default,){
final _that = this;
switch (_that) {
case _SongFormat() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String songId,  String formatType,  String content,  String? metadata,  String syncStatus,  int version)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SongFormat() when $default != null:
return $default(_that.id,_that.songId,_that.formatType,_that.content,_that.metadata,_that.syncStatus,_that.version);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String songId,  String formatType,  String content,  String? metadata,  String syncStatus,  int version)  $default,) {final _that = this;
switch (_that) {
case _SongFormat():
return $default(_that.id,_that.songId,_that.formatType,_that.content,_that.metadata,_that.syncStatus,_that.version);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String songId,  String formatType,  String content,  String? metadata,  String syncStatus,  int version)?  $default,) {final _that = this;
switch (_that) {
case _SongFormat() when $default != null:
return $default(_that.id,_that.songId,_that.formatType,_that.content,_that.metadata,_that.syncStatus,_that.version);case _:
  return null;

}
}

}

/// @nodoc


class _SongFormat implements SongFormat {
  const _SongFormat({required this.id, required this.songId, required this.formatType, required this.content, this.metadata, required this.syncStatus, this.version = 1});
  

@override final  String id;
@override final  String songId;
@override final  String formatType;
@override final  String content;
@override final  String? metadata;
@override final  String syncStatus;
@override@JsonKey() final  int version;

/// Create a copy of SongFormat
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SongFormatCopyWith<_SongFormat> get copyWith => __$SongFormatCopyWithImpl<_SongFormat>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SongFormat&&(identical(other.id, id) || other.id == id)&&(identical(other.songId, songId) || other.songId == songId)&&(identical(other.formatType, formatType) || other.formatType == formatType)&&(identical(other.content, content) || other.content == content)&&(identical(other.metadata, metadata) || other.metadata == metadata)&&(identical(other.syncStatus, syncStatus) || other.syncStatus == syncStatus)&&(identical(other.version, version) || other.version == version));
}


@override
int get hashCode => Object.hash(runtimeType,id,songId,formatType,content,metadata,syncStatus,version);

@override
String toString() {
  return 'SongFormat(id: $id, songId: $songId, formatType: $formatType, content: $content, metadata: $metadata, syncStatus: $syncStatus, version: $version)';
}


}

/// @nodoc
abstract mixin class _$SongFormatCopyWith<$Res> implements $SongFormatCopyWith<$Res> {
  factory _$SongFormatCopyWith(_SongFormat value, $Res Function(_SongFormat) _then) = __$SongFormatCopyWithImpl;
@override @useResult
$Res call({
 String id, String songId, String formatType, String content, String? metadata, String syncStatus, int version
});




}
/// @nodoc
class __$SongFormatCopyWithImpl<$Res>
    implements _$SongFormatCopyWith<$Res> {
  __$SongFormatCopyWithImpl(this._self, this._then);

  final _SongFormat _self;
  final $Res Function(_SongFormat) _then;

/// Create a copy of SongFormat
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? songId = null,Object? formatType = null,Object? content = null,Object? metadata = freezed,Object? syncStatus = null,Object? version = null,}) {
  return _then(_SongFormat(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,songId: null == songId ? _self.songId : songId // ignore: cast_nullable_to_non_nullable
as String,formatType: null == formatType ? _self.formatType : formatType // ignore: cast_nullable_to_non_nullable
as String,content: null == content ? _self.content : content // ignore: cast_nullable_to_non_nullable
as String,metadata: freezed == metadata ? _self.metadata : metadata // ignore: cast_nullable_to_non_nullable
as String?,syncStatus: null == syncStatus ? _self.syncStatus : syncStatus // ignore: cast_nullable_to_non_nullable
as String,version: null == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
