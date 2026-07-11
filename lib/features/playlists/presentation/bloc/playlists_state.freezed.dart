// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'playlists_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$PlaylistsState {

 bool get isLoading; List<Playlist> get groupPlaylists; Playlist? get selectedPlaylist; List<PlaylistItem> get selectedPlaylistItems; Map<String, Song> get songsCache;// map of songId to Song entity for display
 String? get error; String? get successMessage;
/// Create a copy of PlaylistsState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PlaylistsStateCopyWith<PlaylistsState> get copyWith => _$PlaylistsStateCopyWithImpl<PlaylistsState>(this as PlaylistsState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PlaylistsState&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading)&&const DeepCollectionEquality().equals(other.groupPlaylists, groupPlaylists)&&(identical(other.selectedPlaylist, selectedPlaylist) || other.selectedPlaylist == selectedPlaylist)&&const DeepCollectionEquality().equals(other.selectedPlaylistItems, selectedPlaylistItems)&&const DeepCollectionEquality().equals(other.songsCache, songsCache)&&(identical(other.error, error) || other.error == error)&&(identical(other.successMessage, successMessage) || other.successMessage == successMessage));
}


@override
int get hashCode => Object.hash(runtimeType,isLoading,const DeepCollectionEquality().hash(groupPlaylists),selectedPlaylist,const DeepCollectionEquality().hash(selectedPlaylistItems),const DeepCollectionEquality().hash(songsCache),error,successMessage);

@override
String toString() {
  return 'PlaylistsState(isLoading: $isLoading, groupPlaylists: $groupPlaylists, selectedPlaylist: $selectedPlaylist, selectedPlaylistItems: $selectedPlaylistItems, songsCache: $songsCache, error: $error, successMessage: $successMessage)';
}


}

/// @nodoc
abstract mixin class $PlaylistsStateCopyWith<$Res>  {
  factory $PlaylistsStateCopyWith(PlaylistsState value, $Res Function(PlaylistsState) _then) = _$PlaylistsStateCopyWithImpl;
@useResult
$Res call({
 bool isLoading, List<Playlist> groupPlaylists, Playlist? selectedPlaylist, List<PlaylistItem> selectedPlaylistItems, Map<String, Song> songsCache, String? error, String? successMessage
});


$PlaylistCopyWith<$Res>? get selectedPlaylist;

}
/// @nodoc
class _$PlaylistsStateCopyWithImpl<$Res>
    implements $PlaylistsStateCopyWith<$Res> {
  _$PlaylistsStateCopyWithImpl(this._self, this._then);

  final PlaylistsState _self;
  final $Res Function(PlaylistsState) _then;

/// Create a copy of PlaylistsState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? isLoading = null,Object? groupPlaylists = null,Object? selectedPlaylist = freezed,Object? selectedPlaylistItems = null,Object? songsCache = null,Object? error = freezed,Object? successMessage = freezed,}) {
  return _then(_self.copyWith(
isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,groupPlaylists: null == groupPlaylists ? _self.groupPlaylists : groupPlaylists // ignore: cast_nullable_to_non_nullable
as List<Playlist>,selectedPlaylist: freezed == selectedPlaylist ? _self.selectedPlaylist : selectedPlaylist // ignore: cast_nullable_to_non_nullable
as Playlist?,selectedPlaylistItems: null == selectedPlaylistItems ? _self.selectedPlaylistItems : selectedPlaylistItems // ignore: cast_nullable_to_non_nullable
as List<PlaylistItem>,songsCache: null == songsCache ? _self.songsCache : songsCache // ignore: cast_nullable_to_non_nullable
as Map<String, Song>,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,successMessage: freezed == successMessage ? _self.successMessage : successMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}
/// Create a copy of PlaylistsState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PlaylistCopyWith<$Res>? get selectedPlaylist {
    if (_self.selectedPlaylist == null) {
    return null;
  }

  return $PlaylistCopyWith<$Res>(_self.selectedPlaylist!, (value) {
    return _then(_self.copyWith(selectedPlaylist: value));
  });
}
}


/// Adds pattern-matching-related methods to [PlaylistsState].
extension PlaylistsStatePatterns on PlaylistsState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PlaylistsState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PlaylistsState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PlaylistsState value)  $default,){
final _that = this;
switch (_that) {
case _PlaylistsState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PlaylistsState value)?  $default,){
final _that = this;
switch (_that) {
case _PlaylistsState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool isLoading,  List<Playlist> groupPlaylists,  Playlist? selectedPlaylist,  List<PlaylistItem> selectedPlaylistItems,  Map<String, Song> songsCache,  String? error,  String? successMessage)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PlaylistsState() when $default != null:
return $default(_that.isLoading,_that.groupPlaylists,_that.selectedPlaylist,_that.selectedPlaylistItems,_that.songsCache,_that.error,_that.successMessage);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool isLoading,  List<Playlist> groupPlaylists,  Playlist? selectedPlaylist,  List<PlaylistItem> selectedPlaylistItems,  Map<String, Song> songsCache,  String? error,  String? successMessage)  $default,) {final _that = this;
switch (_that) {
case _PlaylistsState():
return $default(_that.isLoading,_that.groupPlaylists,_that.selectedPlaylist,_that.selectedPlaylistItems,_that.songsCache,_that.error,_that.successMessage);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool isLoading,  List<Playlist> groupPlaylists,  Playlist? selectedPlaylist,  List<PlaylistItem> selectedPlaylistItems,  Map<String, Song> songsCache,  String? error,  String? successMessage)?  $default,) {final _that = this;
switch (_that) {
case _PlaylistsState() when $default != null:
return $default(_that.isLoading,_that.groupPlaylists,_that.selectedPlaylist,_that.selectedPlaylistItems,_that.songsCache,_that.error,_that.successMessage);case _:
  return null;

}
}

}

/// @nodoc


class _PlaylistsState extends PlaylistsState {
  const _PlaylistsState({this.isLoading = false, final  List<Playlist> groupPlaylists = const [], this.selectedPlaylist, final  List<PlaylistItem> selectedPlaylistItems = const [], final  Map<String, Song> songsCache = const {}, this.error, this.successMessage}): _groupPlaylists = groupPlaylists,_selectedPlaylistItems = selectedPlaylistItems,_songsCache = songsCache,super._();
  

@override@JsonKey() final  bool isLoading;
 final  List<Playlist> _groupPlaylists;
@override@JsonKey() List<Playlist> get groupPlaylists {
  if (_groupPlaylists is EqualUnmodifiableListView) return _groupPlaylists;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_groupPlaylists);
}

@override final  Playlist? selectedPlaylist;
 final  List<PlaylistItem> _selectedPlaylistItems;
@override@JsonKey() List<PlaylistItem> get selectedPlaylistItems {
  if (_selectedPlaylistItems is EqualUnmodifiableListView) return _selectedPlaylistItems;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_selectedPlaylistItems);
}

 final  Map<String, Song> _songsCache;
@override@JsonKey() Map<String, Song> get songsCache {
  if (_songsCache is EqualUnmodifiableMapView) return _songsCache;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_songsCache);
}

// map of songId to Song entity for display
@override final  String? error;
@override final  String? successMessage;

/// Create a copy of PlaylistsState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PlaylistsStateCopyWith<_PlaylistsState> get copyWith => __$PlaylistsStateCopyWithImpl<_PlaylistsState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PlaylistsState&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading)&&const DeepCollectionEquality().equals(other._groupPlaylists, _groupPlaylists)&&(identical(other.selectedPlaylist, selectedPlaylist) || other.selectedPlaylist == selectedPlaylist)&&const DeepCollectionEquality().equals(other._selectedPlaylistItems, _selectedPlaylistItems)&&const DeepCollectionEquality().equals(other._songsCache, _songsCache)&&(identical(other.error, error) || other.error == error)&&(identical(other.successMessage, successMessage) || other.successMessage == successMessage));
}


@override
int get hashCode => Object.hash(runtimeType,isLoading,const DeepCollectionEquality().hash(_groupPlaylists),selectedPlaylist,const DeepCollectionEquality().hash(_selectedPlaylistItems),const DeepCollectionEquality().hash(_songsCache),error,successMessage);

@override
String toString() {
  return 'PlaylistsState(isLoading: $isLoading, groupPlaylists: $groupPlaylists, selectedPlaylist: $selectedPlaylist, selectedPlaylistItems: $selectedPlaylistItems, songsCache: $songsCache, error: $error, successMessage: $successMessage)';
}


}

/// @nodoc
abstract mixin class _$PlaylistsStateCopyWith<$Res> implements $PlaylistsStateCopyWith<$Res> {
  factory _$PlaylistsStateCopyWith(_PlaylistsState value, $Res Function(_PlaylistsState) _then) = __$PlaylistsStateCopyWithImpl;
@override @useResult
$Res call({
 bool isLoading, List<Playlist> groupPlaylists, Playlist? selectedPlaylist, List<PlaylistItem> selectedPlaylistItems, Map<String, Song> songsCache, String? error, String? successMessage
});


@override $PlaylistCopyWith<$Res>? get selectedPlaylist;

}
/// @nodoc
class __$PlaylistsStateCopyWithImpl<$Res>
    implements _$PlaylistsStateCopyWith<$Res> {
  __$PlaylistsStateCopyWithImpl(this._self, this._then);

  final _PlaylistsState _self;
  final $Res Function(_PlaylistsState) _then;

/// Create a copy of PlaylistsState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? isLoading = null,Object? groupPlaylists = null,Object? selectedPlaylist = freezed,Object? selectedPlaylistItems = null,Object? songsCache = null,Object? error = freezed,Object? successMessage = freezed,}) {
  return _then(_PlaylistsState(
isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,groupPlaylists: null == groupPlaylists ? _self._groupPlaylists : groupPlaylists // ignore: cast_nullable_to_non_nullable
as List<Playlist>,selectedPlaylist: freezed == selectedPlaylist ? _self.selectedPlaylist : selectedPlaylist // ignore: cast_nullable_to_non_nullable
as Playlist?,selectedPlaylistItems: null == selectedPlaylistItems ? _self._selectedPlaylistItems : selectedPlaylistItems // ignore: cast_nullable_to_non_nullable
as List<PlaylistItem>,songsCache: null == songsCache ? _self._songsCache : songsCache // ignore: cast_nullable_to_non_nullable
as Map<String, Song>,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,successMessage: freezed == successMessage ? _self.successMessage : successMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

/// Create a copy of PlaylistsState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PlaylistCopyWith<$Res>? get selectedPlaylist {
    if (_self.selectedPlaylist == null) {
    return null;
  }

  return $PlaylistCopyWith<$Res>(_self.selectedPlaylist!, (value) {
    return _then(_self.copyWith(selectedPlaylist: value));
  });
}
}

// dart format on
