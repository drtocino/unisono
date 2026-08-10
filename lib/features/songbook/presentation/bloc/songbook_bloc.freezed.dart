// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'songbook_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$SongbookEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SongbookEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'SongbookEvent()';
}


}

/// @nodoc
class $SongbookEventCopyWith<$Res>  {
$SongbookEventCopyWith(SongbookEvent _, $Res Function(SongbookEvent) __);
}


/// Adds pattern-matching-related methods to [SongbookEvent].
extension SongbookEventPatterns on SongbookEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _SearchSongs value)?  searchSongs,TResult Function( _CreateSong value)?  createSong,TResult Function( _CreateCollection value)?  createCollection,TResult Function( _AddSongToCollection value)?  addSongToCollection,TResult Function( _SelectCollection value)?  selectCollection,TResult Function( _DeleteSong value)?  deleteSong,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SearchSongs() when searchSongs != null:
return searchSongs(_that);case _CreateSong() when createSong != null:
return createSong(_that);case _CreateCollection() when createCollection != null:
return createCollection(_that);case _AddSongToCollection() when addSongToCollection != null:
return addSongToCollection(_that);case _SelectCollection() when selectCollection != null:
return selectCollection(_that);case _DeleteSong() when deleteSong != null:
return deleteSong(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _SearchSongs value)  searchSongs,required TResult Function( _CreateSong value)  createSong,required TResult Function( _CreateCollection value)  createCollection,required TResult Function( _AddSongToCollection value)  addSongToCollection,required TResult Function( _SelectCollection value)  selectCollection,required TResult Function( _DeleteSong value)  deleteSong,}){
final _that = this;
switch (_that) {
case _SearchSongs():
return searchSongs(_that);case _CreateSong():
return createSong(_that);case _CreateCollection():
return createCollection(_that);case _AddSongToCollection():
return addSongToCollection(_that);case _SelectCollection():
return selectCollection(_that);case _DeleteSong():
return deleteSong(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _SearchSongs value)?  searchSongs,TResult? Function( _CreateSong value)?  createSong,TResult? Function( _CreateCollection value)?  createCollection,TResult? Function( _AddSongToCollection value)?  addSongToCollection,TResult? Function( _SelectCollection value)?  selectCollection,TResult? Function( _DeleteSong value)?  deleteSong,}){
final _that = this;
switch (_that) {
case _SearchSongs() when searchSongs != null:
return searchSongs(_that);case _CreateSong() when createSong != null:
return createSong(_that);case _CreateCollection() when createCollection != null:
return createCollection(_that);case _AddSongToCollection() when addSongToCollection != null:
return addSongToCollection(_that);case _SelectCollection() when selectCollection != null:
return selectCollection(_that);case _DeleteSong() when deleteSong != null:
return deleteSong(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( String query)?  searchSongs,TResult Function( String title,  String? artist,  String formatType,  String? content)?  createSong,TResult Function( String name)?  createCollection,TResult Function( String songId,  String collectionId)?  addSongToCollection,TResult Function( String? collectionId)?  selectCollection,TResult Function( String id)?  deleteSong,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SearchSongs() when searchSongs != null:
return searchSongs(_that.query);case _CreateSong() when createSong != null:
return createSong(_that.title,_that.artist,_that.formatType,_that.content);case _CreateCollection() when createCollection != null:
return createCollection(_that.name);case _AddSongToCollection() when addSongToCollection != null:
return addSongToCollection(_that.songId,_that.collectionId);case _SelectCollection() when selectCollection != null:
return selectCollection(_that.collectionId);case _DeleteSong() when deleteSong != null:
return deleteSong(_that.id);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( String query)  searchSongs,required TResult Function( String title,  String? artist,  String formatType,  String? content)  createSong,required TResult Function( String name)  createCollection,required TResult Function( String songId,  String collectionId)  addSongToCollection,required TResult Function( String? collectionId)  selectCollection,required TResult Function( String id)  deleteSong,}) {final _that = this;
switch (_that) {
case _SearchSongs():
return searchSongs(_that.query);case _CreateSong():
return createSong(_that.title,_that.artist,_that.formatType,_that.content);case _CreateCollection():
return createCollection(_that.name);case _AddSongToCollection():
return addSongToCollection(_that.songId,_that.collectionId);case _SelectCollection():
return selectCollection(_that.collectionId);case _DeleteSong():
return deleteSong(_that.id);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( String query)?  searchSongs,TResult? Function( String title,  String? artist,  String formatType,  String? content)?  createSong,TResult? Function( String name)?  createCollection,TResult? Function( String songId,  String collectionId)?  addSongToCollection,TResult? Function( String? collectionId)?  selectCollection,TResult? Function( String id)?  deleteSong,}) {final _that = this;
switch (_that) {
case _SearchSongs() when searchSongs != null:
return searchSongs(_that.query);case _CreateSong() when createSong != null:
return createSong(_that.title,_that.artist,_that.formatType,_that.content);case _CreateCollection() when createCollection != null:
return createCollection(_that.name);case _AddSongToCollection() when addSongToCollection != null:
return addSongToCollection(_that.songId,_that.collectionId);case _SelectCollection() when selectCollection != null:
return selectCollection(_that.collectionId);case _DeleteSong() when deleteSong != null:
return deleteSong(_that.id);case _:
  return null;

}
}

}

/// @nodoc


class _SearchSongs implements SongbookEvent {
  const _SearchSongs(this.query);
  

 final  String query;

/// Create a copy of SongbookEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SearchSongsCopyWith<_SearchSongs> get copyWith => __$SearchSongsCopyWithImpl<_SearchSongs>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SearchSongs&&(identical(other.query, query) || other.query == query));
}


@override
int get hashCode => Object.hash(runtimeType,query);

@override
String toString() {
  return 'SongbookEvent.searchSongs(query: $query)';
}


}

/// @nodoc
abstract mixin class _$SearchSongsCopyWith<$Res> implements $SongbookEventCopyWith<$Res> {
  factory _$SearchSongsCopyWith(_SearchSongs value, $Res Function(_SearchSongs) _then) = __$SearchSongsCopyWithImpl;
@useResult
$Res call({
 String query
});




}
/// @nodoc
class __$SearchSongsCopyWithImpl<$Res>
    implements _$SearchSongsCopyWith<$Res> {
  __$SearchSongsCopyWithImpl(this._self, this._then);

  final _SearchSongs _self;
  final $Res Function(_SearchSongs) _then;

/// Create a copy of SongbookEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? query = null,}) {
  return _then(_SearchSongs(
null == query ? _self.query : query // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _CreateSong implements SongbookEvent {
  const _CreateSong(this.title, this.artist, this.formatType, this.content);
  

 final  String title;
 final  String? artist;
 final  String formatType;
 final  String? content;

/// Create a copy of SongbookEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CreateSongCopyWith<_CreateSong> get copyWith => __$CreateSongCopyWithImpl<_CreateSong>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CreateSong&&(identical(other.title, title) || other.title == title)&&(identical(other.artist, artist) || other.artist == artist)&&(identical(other.formatType, formatType) || other.formatType == formatType)&&(identical(other.content, content) || other.content == content));
}


@override
int get hashCode => Object.hash(runtimeType,title,artist,formatType,content);

@override
String toString() {
  return 'SongbookEvent.createSong(title: $title, artist: $artist, formatType: $formatType, content: $content)';
}


}

/// @nodoc
abstract mixin class _$CreateSongCopyWith<$Res> implements $SongbookEventCopyWith<$Res> {
  factory _$CreateSongCopyWith(_CreateSong value, $Res Function(_CreateSong) _then) = __$CreateSongCopyWithImpl;
@useResult
$Res call({
 String title, String? artist, String formatType, String? content
});




}
/// @nodoc
class __$CreateSongCopyWithImpl<$Res>
    implements _$CreateSongCopyWith<$Res> {
  __$CreateSongCopyWithImpl(this._self, this._then);

  final _CreateSong _self;
  final $Res Function(_CreateSong) _then;

/// Create a copy of SongbookEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? title = null,Object? artist = freezed,Object? formatType = null,Object? content = freezed,}) {
  return _then(_CreateSong(
null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,freezed == artist ? _self.artist : artist // ignore: cast_nullable_to_non_nullable
as String?,null == formatType ? _self.formatType : formatType // ignore: cast_nullable_to_non_nullable
as String,freezed == content ? _self.content : content // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

/// @nodoc


class _CreateCollection implements SongbookEvent {
  const _CreateCollection(this.name);
  

 final  String name;

/// Create a copy of SongbookEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CreateCollectionCopyWith<_CreateCollection> get copyWith => __$CreateCollectionCopyWithImpl<_CreateCollection>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CreateCollection&&(identical(other.name, name) || other.name == name));
}


@override
int get hashCode => Object.hash(runtimeType,name);

@override
String toString() {
  return 'SongbookEvent.createCollection(name: $name)';
}


}

/// @nodoc
abstract mixin class _$CreateCollectionCopyWith<$Res> implements $SongbookEventCopyWith<$Res> {
  factory _$CreateCollectionCopyWith(_CreateCollection value, $Res Function(_CreateCollection) _then) = __$CreateCollectionCopyWithImpl;
@useResult
$Res call({
 String name
});




}
/// @nodoc
class __$CreateCollectionCopyWithImpl<$Res>
    implements _$CreateCollectionCopyWith<$Res> {
  __$CreateCollectionCopyWithImpl(this._self, this._then);

  final _CreateCollection _self;
  final $Res Function(_CreateCollection) _then;

/// Create a copy of SongbookEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? name = null,}) {
  return _then(_CreateCollection(
null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _AddSongToCollection implements SongbookEvent {
  const _AddSongToCollection(this.songId, this.collectionId);
  

 final  String songId;
 final  String collectionId;

/// Create a copy of SongbookEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AddSongToCollectionCopyWith<_AddSongToCollection> get copyWith => __$AddSongToCollectionCopyWithImpl<_AddSongToCollection>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AddSongToCollection&&(identical(other.songId, songId) || other.songId == songId)&&(identical(other.collectionId, collectionId) || other.collectionId == collectionId));
}


@override
int get hashCode => Object.hash(runtimeType,songId,collectionId);

@override
String toString() {
  return 'SongbookEvent.addSongToCollection(songId: $songId, collectionId: $collectionId)';
}


}

/// @nodoc
abstract mixin class _$AddSongToCollectionCopyWith<$Res> implements $SongbookEventCopyWith<$Res> {
  factory _$AddSongToCollectionCopyWith(_AddSongToCollection value, $Res Function(_AddSongToCollection) _then) = __$AddSongToCollectionCopyWithImpl;
@useResult
$Res call({
 String songId, String collectionId
});




}
/// @nodoc
class __$AddSongToCollectionCopyWithImpl<$Res>
    implements _$AddSongToCollectionCopyWith<$Res> {
  __$AddSongToCollectionCopyWithImpl(this._self, this._then);

  final _AddSongToCollection _self;
  final $Res Function(_AddSongToCollection) _then;

/// Create a copy of SongbookEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? songId = null,Object? collectionId = null,}) {
  return _then(_AddSongToCollection(
null == songId ? _self.songId : songId // ignore: cast_nullable_to_non_nullable
as String,null == collectionId ? _self.collectionId : collectionId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _SelectCollection implements SongbookEvent {
  const _SelectCollection(this.collectionId);
  

 final  String? collectionId;

/// Create a copy of SongbookEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SelectCollectionCopyWith<_SelectCollection> get copyWith => __$SelectCollectionCopyWithImpl<_SelectCollection>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SelectCollection&&(identical(other.collectionId, collectionId) || other.collectionId == collectionId));
}


@override
int get hashCode => Object.hash(runtimeType,collectionId);

@override
String toString() {
  return 'SongbookEvent.selectCollection(collectionId: $collectionId)';
}


}

/// @nodoc
abstract mixin class _$SelectCollectionCopyWith<$Res> implements $SongbookEventCopyWith<$Res> {
  factory _$SelectCollectionCopyWith(_SelectCollection value, $Res Function(_SelectCollection) _then) = __$SelectCollectionCopyWithImpl;
@useResult
$Res call({
 String? collectionId
});




}
/// @nodoc
class __$SelectCollectionCopyWithImpl<$Res>
    implements _$SelectCollectionCopyWith<$Res> {
  __$SelectCollectionCopyWithImpl(this._self, this._then);

  final _SelectCollection _self;
  final $Res Function(_SelectCollection) _then;

/// Create a copy of SongbookEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? collectionId = freezed,}) {
  return _then(_SelectCollection(
freezed == collectionId ? _self.collectionId : collectionId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

/// @nodoc


class _DeleteSong implements SongbookEvent {
  const _DeleteSong(this.id);
  

 final  String id;

/// Create a copy of SongbookEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DeleteSongCopyWith<_DeleteSong> get copyWith => __$DeleteSongCopyWithImpl<_DeleteSong>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _DeleteSong&&(identical(other.id, id) || other.id == id));
}


@override
int get hashCode => Object.hash(runtimeType,id);

@override
String toString() {
  return 'SongbookEvent.deleteSong(id: $id)';
}


}

/// @nodoc
abstract mixin class _$DeleteSongCopyWith<$Res> implements $SongbookEventCopyWith<$Res> {
  factory _$DeleteSongCopyWith(_DeleteSong value, $Res Function(_DeleteSong) _then) = __$DeleteSongCopyWithImpl;
@useResult
$Res call({
 String id
});




}
/// @nodoc
class __$DeleteSongCopyWithImpl<$Res>
    implements _$DeleteSongCopyWith<$Res> {
  __$DeleteSongCopyWithImpl(this._self, this._then);

  final _DeleteSong _self;
  final $Res Function(_DeleteSong) _then;

/// Create a copy of SongbookEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? id = null,}) {
  return _then(_DeleteSong(
null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc
mixin _$SongbookState {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SongbookState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'SongbookState()';
}


}

/// @nodoc
class $SongbookStateCopyWith<$Res>  {
$SongbookStateCopyWith(SongbookState _, $Res Function(SongbookState) __);
}


/// Adds pattern-matching-related methods to [SongbookState].
extension SongbookStatePatterns on SongbookState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _Initial value)?  initial,TResult Function( _Loading value)?  loading,TResult Function( _Loaded value)?  loaded,TResult Function( _Error value)?  error,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial(_that);case _Loading() when loading != null:
return loading(_that);case _Loaded() when loaded != null:
return loaded(_that);case _Error() when error != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _Initial value)  initial,required TResult Function( _Loading value)  loading,required TResult Function( _Loaded value)  loaded,required TResult Function( _Error value)  error,}){
final _that = this;
switch (_that) {
case _Initial():
return initial(_that);case _Loading():
return loading(_that);case _Loaded():
return loaded(_that);case _Error():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _Initial value)?  initial,TResult? Function( _Loading value)?  loading,TResult? Function( _Loaded value)?  loaded,TResult? Function( _Error value)?  error,}){
final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial(_that);case _Loading() when loading != null:
return loading(_that);case _Loaded() when loaded != null:
return loaded(_that);case _Error() when error != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  initial,TResult Function()?  loading,TResult Function( List<Song> songs,  List<PersonalCollection> collections,  String? selectedCollectionId)?  loaded,TResult Function( String message)?  error,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial();case _Loading() when loading != null:
return loading();case _Loaded() when loaded != null:
return loaded(_that.songs,_that.collections,_that.selectedCollectionId);case _Error() when error != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  initial,required TResult Function()  loading,required TResult Function( List<Song> songs,  List<PersonalCollection> collections,  String? selectedCollectionId)  loaded,required TResult Function( String message)  error,}) {final _that = this;
switch (_that) {
case _Initial():
return initial();case _Loading():
return loading();case _Loaded():
return loaded(_that.songs,_that.collections,_that.selectedCollectionId);case _Error():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  initial,TResult? Function()?  loading,TResult? Function( List<Song> songs,  List<PersonalCollection> collections,  String? selectedCollectionId)?  loaded,TResult? Function( String message)?  error,}) {final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial();case _Loading() when loading != null:
return loading();case _Loaded() when loaded != null:
return loaded(_that.songs,_that.collections,_that.selectedCollectionId);case _Error() when error != null:
return error(_that.message);case _:
  return null;

}
}

}

/// @nodoc


class _Initial implements SongbookState {
  const _Initial();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Initial);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'SongbookState.initial()';
}


}




/// @nodoc


class _Loading implements SongbookState {
  const _Loading();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Loading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'SongbookState.loading()';
}


}




/// @nodoc


class _Loaded implements SongbookState {
  const _Loaded({required final  List<Song> songs, final  List<PersonalCollection> collections = const [], this.selectedCollectionId}): _songs = songs,_collections = collections;
  

 final  List<Song> _songs;
 List<Song> get songs {
  if (_songs is EqualUnmodifiableListView) return _songs;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_songs);
}

 final  List<PersonalCollection> _collections;
@JsonKey() List<PersonalCollection> get collections {
  if (_collections is EqualUnmodifiableListView) return _collections;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_collections);
}

 final  String? selectedCollectionId;

/// Create a copy of SongbookState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LoadedCopyWith<_Loaded> get copyWith => __$LoadedCopyWithImpl<_Loaded>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Loaded&&const DeepCollectionEquality().equals(other._songs, _songs)&&const DeepCollectionEquality().equals(other._collections, _collections)&&(identical(other.selectedCollectionId, selectedCollectionId) || other.selectedCollectionId == selectedCollectionId));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_songs),const DeepCollectionEquality().hash(_collections),selectedCollectionId);

@override
String toString() {
  return 'SongbookState.loaded(songs: $songs, collections: $collections, selectedCollectionId: $selectedCollectionId)';
}


}

/// @nodoc
abstract mixin class _$LoadedCopyWith<$Res> implements $SongbookStateCopyWith<$Res> {
  factory _$LoadedCopyWith(_Loaded value, $Res Function(_Loaded) _then) = __$LoadedCopyWithImpl;
@useResult
$Res call({
 List<Song> songs, List<PersonalCollection> collections, String? selectedCollectionId
});




}
/// @nodoc
class __$LoadedCopyWithImpl<$Res>
    implements _$LoadedCopyWith<$Res> {
  __$LoadedCopyWithImpl(this._self, this._then);

  final _Loaded _self;
  final $Res Function(_Loaded) _then;

/// Create a copy of SongbookState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? songs = null,Object? collections = null,Object? selectedCollectionId = freezed,}) {
  return _then(_Loaded(
songs: null == songs ? _self._songs : songs // ignore: cast_nullable_to_non_nullable
as List<Song>,collections: null == collections ? _self._collections : collections // ignore: cast_nullable_to_non_nullable
as List<PersonalCollection>,selectedCollectionId: freezed == selectedCollectionId ? _self.selectedCollectionId : selectedCollectionId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

/// @nodoc


class _Error implements SongbookState {
  const _Error(this.message);
  

 final  String message;

/// Create a copy of SongbookState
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
  return 'SongbookState.error(message: $message)';
}


}

/// @nodoc
abstract mixin class _$ErrorCopyWith<$Res> implements $SongbookStateCopyWith<$Res> {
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

/// Create a copy of SongbookState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(_Error(
null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
