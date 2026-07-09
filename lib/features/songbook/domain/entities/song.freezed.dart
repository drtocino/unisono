// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'song.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$Song {

 String get id; String get title; String? get artist; String? get key; int? get tempo; String? get timeSignature; List<String> get tags; String get ownerType; String get ownerId; String? get linkedSongId; String? get syncStatus; int get version;
/// Create a copy of Song
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SongCopyWith<Song> get copyWith => _$SongCopyWithImpl<Song>(this as Song, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Song&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.artist, artist) || other.artist == artist)&&(identical(other.key, key) || other.key == key)&&(identical(other.tempo, tempo) || other.tempo == tempo)&&(identical(other.timeSignature, timeSignature) || other.timeSignature == timeSignature)&&const DeepCollectionEquality().equals(other.tags, tags)&&(identical(other.ownerType, ownerType) || other.ownerType == ownerType)&&(identical(other.ownerId, ownerId) || other.ownerId == ownerId)&&(identical(other.linkedSongId, linkedSongId) || other.linkedSongId == linkedSongId)&&(identical(other.syncStatus, syncStatus) || other.syncStatus == syncStatus)&&(identical(other.version, version) || other.version == version));
}


@override
int get hashCode => Object.hash(runtimeType,id,title,artist,key,tempo,timeSignature,const DeepCollectionEquality().hash(tags),ownerType,ownerId,linkedSongId,syncStatus,version);

@override
String toString() {
  return 'Song(id: $id, title: $title, artist: $artist, key: $key, tempo: $tempo, timeSignature: $timeSignature, tags: $tags, ownerType: $ownerType, ownerId: $ownerId, linkedSongId: $linkedSongId, syncStatus: $syncStatus, version: $version)';
}


}

/// @nodoc
abstract mixin class $SongCopyWith<$Res>  {
  factory $SongCopyWith(Song value, $Res Function(Song) _then) = _$SongCopyWithImpl;
@useResult
$Res call({
 String id, String title, String? artist, String? key, int? tempo, String? timeSignature, List<String> tags, String ownerType, String ownerId, String? linkedSongId, String? syncStatus, int version
});




}
/// @nodoc
class _$SongCopyWithImpl<$Res>
    implements $SongCopyWith<$Res> {
  _$SongCopyWithImpl(this._self, this._then);

  final Song _self;
  final $Res Function(Song) _then;

/// Create a copy of Song
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? title = null,Object? artist = freezed,Object? key = freezed,Object? tempo = freezed,Object? timeSignature = freezed,Object? tags = null,Object? ownerType = null,Object? ownerId = null,Object? linkedSongId = freezed,Object? syncStatus = freezed,Object? version = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,artist: freezed == artist ? _self.artist : artist // ignore: cast_nullable_to_non_nullable
as String?,key: freezed == key ? _self.key : key // ignore: cast_nullable_to_non_nullable
as String?,tempo: freezed == tempo ? _self.tempo : tempo // ignore: cast_nullable_to_non_nullable
as int?,timeSignature: freezed == timeSignature ? _self.timeSignature : timeSignature // ignore: cast_nullable_to_non_nullable
as String?,tags: null == tags ? _self.tags : tags // ignore: cast_nullable_to_non_nullable
as List<String>,ownerType: null == ownerType ? _self.ownerType : ownerType // ignore: cast_nullable_to_non_nullable
as String,ownerId: null == ownerId ? _self.ownerId : ownerId // ignore: cast_nullable_to_non_nullable
as String,linkedSongId: freezed == linkedSongId ? _self.linkedSongId : linkedSongId // ignore: cast_nullable_to_non_nullable
as String?,syncStatus: freezed == syncStatus ? _self.syncStatus : syncStatus // ignore: cast_nullable_to_non_nullable
as String?,version: null == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [Song].
extension SongPatterns on Song {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Song value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Song() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Song value)  $default,){
final _that = this;
switch (_that) {
case _Song():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Song value)?  $default,){
final _that = this;
switch (_that) {
case _Song() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String title,  String? artist,  String? key,  int? tempo,  String? timeSignature,  List<String> tags,  String ownerType,  String ownerId,  String? linkedSongId,  String? syncStatus,  int version)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Song() when $default != null:
return $default(_that.id,_that.title,_that.artist,_that.key,_that.tempo,_that.timeSignature,_that.tags,_that.ownerType,_that.ownerId,_that.linkedSongId,_that.syncStatus,_that.version);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String title,  String? artist,  String? key,  int? tempo,  String? timeSignature,  List<String> tags,  String ownerType,  String ownerId,  String? linkedSongId,  String? syncStatus,  int version)  $default,) {final _that = this;
switch (_that) {
case _Song():
return $default(_that.id,_that.title,_that.artist,_that.key,_that.tempo,_that.timeSignature,_that.tags,_that.ownerType,_that.ownerId,_that.linkedSongId,_that.syncStatus,_that.version);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String title,  String? artist,  String? key,  int? tempo,  String? timeSignature,  List<String> tags,  String ownerType,  String ownerId,  String? linkedSongId,  String? syncStatus,  int version)?  $default,) {final _that = this;
switch (_that) {
case _Song() when $default != null:
return $default(_that.id,_that.title,_that.artist,_that.key,_that.tempo,_that.timeSignature,_that.tags,_that.ownerType,_that.ownerId,_that.linkedSongId,_that.syncStatus,_that.version);case _:
  return null;

}
}

}

/// @nodoc


class _Song implements Song {
  const _Song({required this.id, required this.title, this.artist, this.key, this.tempo, this.timeSignature, final  List<String> tags = const [], required this.ownerType, required this.ownerId, this.linkedSongId, this.syncStatus, this.version = 1}): _tags = tags;
  

@override final  String id;
@override final  String title;
@override final  String? artist;
@override final  String? key;
@override final  int? tempo;
@override final  String? timeSignature;
 final  List<String> _tags;
@override@JsonKey() List<String> get tags {
  if (_tags is EqualUnmodifiableListView) return _tags;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_tags);
}

@override final  String ownerType;
@override final  String ownerId;
@override final  String? linkedSongId;
@override final  String? syncStatus;
@override@JsonKey() final  int version;

/// Create a copy of Song
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SongCopyWith<_Song> get copyWith => __$SongCopyWithImpl<_Song>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Song&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.artist, artist) || other.artist == artist)&&(identical(other.key, key) || other.key == key)&&(identical(other.tempo, tempo) || other.tempo == tempo)&&(identical(other.timeSignature, timeSignature) || other.timeSignature == timeSignature)&&const DeepCollectionEquality().equals(other._tags, _tags)&&(identical(other.ownerType, ownerType) || other.ownerType == ownerType)&&(identical(other.ownerId, ownerId) || other.ownerId == ownerId)&&(identical(other.linkedSongId, linkedSongId) || other.linkedSongId == linkedSongId)&&(identical(other.syncStatus, syncStatus) || other.syncStatus == syncStatus)&&(identical(other.version, version) || other.version == version));
}


@override
int get hashCode => Object.hash(runtimeType,id,title,artist,key,tempo,timeSignature,const DeepCollectionEquality().hash(_tags),ownerType,ownerId,linkedSongId,syncStatus,version);

@override
String toString() {
  return 'Song(id: $id, title: $title, artist: $artist, key: $key, tempo: $tempo, timeSignature: $timeSignature, tags: $tags, ownerType: $ownerType, ownerId: $ownerId, linkedSongId: $linkedSongId, syncStatus: $syncStatus, version: $version)';
}


}

/// @nodoc
abstract mixin class _$SongCopyWith<$Res> implements $SongCopyWith<$Res> {
  factory _$SongCopyWith(_Song value, $Res Function(_Song) _then) = __$SongCopyWithImpl;
@override @useResult
$Res call({
 String id, String title, String? artist, String? key, int? tempo, String? timeSignature, List<String> tags, String ownerType, String ownerId, String? linkedSongId, String? syncStatus, int version
});




}
/// @nodoc
class __$SongCopyWithImpl<$Res>
    implements _$SongCopyWith<$Res> {
  __$SongCopyWithImpl(this._self, this._then);

  final _Song _self;
  final $Res Function(_Song) _then;

/// Create a copy of Song
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? title = null,Object? artist = freezed,Object? key = freezed,Object? tempo = freezed,Object? timeSignature = freezed,Object? tags = null,Object? ownerType = null,Object? ownerId = null,Object? linkedSongId = freezed,Object? syncStatus = freezed,Object? version = null,}) {
  return _then(_Song(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,artist: freezed == artist ? _self.artist : artist // ignore: cast_nullable_to_non_nullable
as String?,key: freezed == key ? _self.key : key // ignore: cast_nullable_to_non_nullable
as String?,tempo: freezed == tempo ? _self.tempo : tempo // ignore: cast_nullable_to_non_nullable
as int?,timeSignature: freezed == timeSignature ? _self.timeSignature : timeSignature // ignore: cast_nullable_to_non_nullable
as String?,tags: null == tags ? _self._tags : tags // ignore: cast_nullable_to_non_nullable
as List<String>,ownerType: null == ownerType ? _self.ownerType : ownerType // ignore: cast_nullable_to_non_nullable
as String,ownerId: null == ownerId ? _self.ownerId : ownerId // ignore: cast_nullable_to_non_nullable
as String,linkedSongId: freezed == linkedSongId ? _self.linkedSongId : linkedSongId // ignore: cast_nullable_to_non_nullable
as String?,syncStatus: freezed == syncStatus ? _self.syncStatus : syncStatus // ignore: cast_nullable_to_non_nullable
as String?,version: null == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
