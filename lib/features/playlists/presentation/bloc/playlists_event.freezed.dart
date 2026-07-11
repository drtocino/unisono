// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'playlists_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$PlaylistsEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PlaylistsEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'PlaylistsEvent()';
}


}

/// @nodoc
class $PlaylistsEventCopyWith<$Res>  {
$PlaylistsEventCopyWith(PlaylistsEvent _, $Res Function(PlaylistsEvent) __);
}


/// Adds pattern-matching-related methods to [PlaylistsEvent].
extension PlaylistsEventPatterns on PlaylistsEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( LoadGroupPlaylists value)?  loadGroupPlaylists,TResult Function( SelectPlaylistEvent value)?  selectPlaylist,TResult Function( CreatePlaylistEvent value)?  createPlaylist,TResult Function( AddSongToPlaylistEvent value)?  addSongToPlaylist,TResult Function( ReorderPlaylistEvent value)?  reorderPlaylist,TResult Function( ToggleLockEvent value)?  toggleLock,required TResult orElse(),}){
final _that = this;
switch (_that) {
case LoadGroupPlaylists() when loadGroupPlaylists != null:
return loadGroupPlaylists(_that);case SelectPlaylistEvent() when selectPlaylist != null:
return selectPlaylist(_that);case CreatePlaylistEvent() when createPlaylist != null:
return createPlaylist(_that);case AddSongToPlaylistEvent() when addSongToPlaylist != null:
return addSongToPlaylist(_that);case ReorderPlaylistEvent() when reorderPlaylist != null:
return reorderPlaylist(_that);case ToggleLockEvent() when toggleLock != null:
return toggleLock(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( LoadGroupPlaylists value)  loadGroupPlaylists,required TResult Function( SelectPlaylistEvent value)  selectPlaylist,required TResult Function( CreatePlaylistEvent value)  createPlaylist,required TResult Function( AddSongToPlaylistEvent value)  addSongToPlaylist,required TResult Function( ReorderPlaylistEvent value)  reorderPlaylist,required TResult Function( ToggleLockEvent value)  toggleLock,}){
final _that = this;
switch (_that) {
case LoadGroupPlaylists():
return loadGroupPlaylists(_that);case SelectPlaylistEvent():
return selectPlaylist(_that);case CreatePlaylistEvent():
return createPlaylist(_that);case AddSongToPlaylistEvent():
return addSongToPlaylist(_that);case ReorderPlaylistEvent():
return reorderPlaylist(_that);case ToggleLockEvent():
return toggleLock(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( LoadGroupPlaylists value)?  loadGroupPlaylists,TResult? Function( SelectPlaylistEvent value)?  selectPlaylist,TResult? Function( CreatePlaylistEvent value)?  createPlaylist,TResult? Function( AddSongToPlaylistEvent value)?  addSongToPlaylist,TResult? Function( ReorderPlaylistEvent value)?  reorderPlaylist,TResult? Function( ToggleLockEvent value)?  toggleLock,}){
final _that = this;
switch (_that) {
case LoadGroupPlaylists() when loadGroupPlaylists != null:
return loadGroupPlaylists(_that);case SelectPlaylistEvent() when selectPlaylist != null:
return selectPlaylist(_that);case CreatePlaylistEvent() when createPlaylist != null:
return createPlaylist(_that);case AddSongToPlaylistEvent() when addSongToPlaylist != null:
return addSongToPlaylist(_that);case ReorderPlaylistEvent() when reorderPlaylist != null:
return reorderPlaylist(_that);case ToggleLockEvent() when toggleLock != null:
return toggleLock(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( String groupId)?  loadGroupPlaylists,TResult Function( String playlistId)?  selectPlaylist,TResult Function( String groupId,  String name,  DateTime? serviceDate,  String? serviceType)?  createPlaylist,TResult Function( String songId)?  addSongToPlaylist,TResult Function( int oldIndex,  int newIndex)?  reorderPlaylist,TResult Function()?  toggleLock,required TResult orElse(),}) {final _that = this;
switch (_that) {
case LoadGroupPlaylists() when loadGroupPlaylists != null:
return loadGroupPlaylists(_that.groupId);case SelectPlaylistEvent() when selectPlaylist != null:
return selectPlaylist(_that.playlistId);case CreatePlaylistEvent() when createPlaylist != null:
return createPlaylist(_that.groupId,_that.name,_that.serviceDate,_that.serviceType);case AddSongToPlaylistEvent() when addSongToPlaylist != null:
return addSongToPlaylist(_that.songId);case ReorderPlaylistEvent() when reorderPlaylist != null:
return reorderPlaylist(_that.oldIndex,_that.newIndex);case ToggleLockEvent() when toggleLock != null:
return toggleLock();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( String groupId)  loadGroupPlaylists,required TResult Function( String playlistId)  selectPlaylist,required TResult Function( String groupId,  String name,  DateTime? serviceDate,  String? serviceType)  createPlaylist,required TResult Function( String songId)  addSongToPlaylist,required TResult Function( int oldIndex,  int newIndex)  reorderPlaylist,required TResult Function()  toggleLock,}) {final _that = this;
switch (_that) {
case LoadGroupPlaylists():
return loadGroupPlaylists(_that.groupId);case SelectPlaylistEvent():
return selectPlaylist(_that.playlistId);case CreatePlaylistEvent():
return createPlaylist(_that.groupId,_that.name,_that.serviceDate,_that.serviceType);case AddSongToPlaylistEvent():
return addSongToPlaylist(_that.songId);case ReorderPlaylistEvent():
return reorderPlaylist(_that.oldIndex,_that.newIndex);case ToggleLockEvent():
return toggleLock();case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( String groupId)?  loadGroupPlaylists,TResult? Function( String playlistId)?  selectPlaylist,TResult? Function( String groupId,  String name,  DateTime? serviceDate,  String? serviceType)?  createPlaylist,TResult? Function( String songId)?  addSongToPlaylist,TResult? Function( int oldIndex,  int newIndex)?  reorderPlaylist,TResult? Function()?  toggleLock,}) {final _that = this;
switch (_that) {
case LoadGroupPlaylists() when loadGroupPlaylists != null:
return loadGroupPlaylists(_that.groupId);case SelectPlaylistEvent() when selectPlaylist != null:
return selectPlaylist(_that.playlistId);case CreatePlaylistEvent() when createPlaylist != null:
return createPlaylist(_that.groupId,_that.name,_that.serviceDate,_that.serviceType);case AddSongToPlaylistEvent() when addSongToPlaylist != null:
return addSongToPlaylist(_that.songId);case ReorderPlaylistEvent() when reorderPlaylist != null:
return reorderPlaylist(_that.oldIndex,_that.newIndex);case ToggleLockEvent() when toggleLock != null:
return toggleLock();case _:
  return null;

}
}

}

/// @nodoc


class LoadGroupPlaylists implements PlaylistsEvent {
  const LoadGroupPlaylists(this.groupId);
  

 final  String groupId;

/// Create a copy of PlaylistsEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LoadGroupPlaylistsCopyWith<LoadGroupPlaylists> get copyWith => _$LoadGroupPlaylistsCopyWithImpl<LoadGroupPlaylists>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LoadGroupPlaylists&&(identical(other.groupId, groupId) || other.groupId == groupId));
}


@override
int get hashCode => Object.hash(runtimeType,groupId);

@override
String toString() {
  return 'PlaylistsEvent.loadGroupPlaylists(groupId: $groupId)';
}


}

/// @nodoc
abstract mixin class $LoadGroupPlaylistsCopyWith<$Res> implements $PlaylistsEventCopyWith<$Res> {
  factory $LoadGroupPlaylistsCopyWith(LoadGroupPlaylists value, $Res Function(LoadGroupPlaylists) _then) = _$LoadGroupPlaylistsCopyWithImpl;
@useResult
$Res call({
 String groupId
});




}
/// @nodoc
class _$LoadGroupPlaylistsCopyWithImpl<$Res>
    implements $LoadGroupPlaylistsCopyWith<$Res> {
  _$LoadGroupPlaylistsCopyWithImpl(this._self, this._then);

  final LoadGroupPlaylists _self;
  final $Res Function(LoadGroupPlaylists) _then;

/// Create a copy of PlaylistsEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? groupId = null,}) {
  return _then(LoadGroupPlaylists(
null == groupId ? _self.groupId : groupId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class SelectPlaylistEvent implements PlaylistsEvent {
  const SelectPlaylistEvent(this.playlistId);
  

 final  String playlistId;

/// Create a copy of PlaylistsEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SelectPlaylistEventCopyWith<SelectPlaylistEvent> get copyWith => _$SelectPlaylistEventCopyWithImpl<SelectPlaylistEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SelectPlaylistEvent&&(identical(other.playlistId, playlistId) || other.playlistId == playlistId));
}


@override
int get hashCode => Object.hash(runtimeType,playlistId);

@override
String toString() {
  return 'PlaylistsEvent.selectPlaylist(playlistId: $playlistId)';
}


}

/// @nodoc
abstract mixin class $SelectPlaylistEventCopyWith<$Res> implements $PlaylistsEventCopyWith<$Res> {
  factory $SelectPlaylistEventCopyWith(SelectPlaylistEvent value, $Res Function(SelectPlaylistEvent) _then) = _$SelectPlaylistEventCopyWithImpl;
@useResult
$Res call({
 String playlistId
});




}
/// @nodoc
class _$SelectPlaylistEventCopyWithImpl<$Res>
    implements $SelectPlaylistEventCopyWith<$Res> {
  _$SelectPlaylistEventCopyWithImpl(this._self, this._then);

  final SelectPlaylistEvent _self;
  final $Res Function(SelectPlaylistEvent) _then;

/// Create a copy of PlaylistsEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? playlistId = null,}) {
  return _then(SelectPlaylistEvent(
null == playlistId ? _self.playlistId : playlistId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class CreatePlaylistEvent implements PlaylistsEvent {
  const CreatePlaylistEvent(this.groupId, this.name, {this.serviceDate, this.serviceType});
  

 final  String groupId;
 final  String name;
 final  DateTime? serviceDate;
 final  String? serviceType;

/// Create a copy of PlaylistsEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CreatePlaylistEventCopyWith<CreatePlaylistEvent> get copyWith => _$CreatePlaylistEventCopyWithImpl<CreatePlaylistEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CreatePlaylistEvent&&(identical(other.groupId, groupId) || other.groupId == groupId)&&(identical(other.name, name) || other.name == name)&&(identical(other.serviceDate, serviceDate) || other.serviceDate == serviceDate)&&(identical(other.serviceType, serviceType) || other.serviceType == serviceType));
}


@override
int get hashCode => Object.hash(runtimeType,groupId,name,serviceDate,serviceType);

@override
String toString() {
  return 'PlaylistsEvent.createPlaylist(groupId: $groupId, name: $name, serviceDate: $serviceDate, serviceType: $serviceType)';
}


}

/// @nodoc
abstract mixin class $CreatePlaylistEventCopyWith<$Res> implements $PlaylistsEventCopyWith<$Res> {
  factory $CreatePlaylistEventCopyWith(CreatePlaylistEvent value, $Res Function(CreatePlaylistEvent) _then) = _$CreatePlaylistEventCopyWithImpl;
@useResult
$Res call({
 String groupId, String name, DateTime? serviceDate, String? serviceType
});




}
/// @nodoc
class _$CreatePlaylistEventCopyWithImpl<$Res>
    implements $CreatePlaylistEventCopyWith<$Res> {
  _$CreatePlaylistEventCopyWithImpl(this._self, this._then);

  final CreatePlaylistEvent _self;
  final $Res Function(CreatePlaylistEvent) _then;

/// Create a copy of PlaylistsEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? groupId = null,Object? name = null,Object? serviceDate = freezed,Object? serviceType = freezed,}) {
  return _then(CreatePlaylistEvent(
null == groupId ? _self.groupId : groupId // ignore: cast_nullable_to_non_nullable
as String,null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,serviceDate: freezed == serviceDate ? _self.serviceDate : serviceDate // ignore: cast_nullable_to_non_nullable
as DateTime?,serviceType: freezed == serviceType ? _self.serviceType : serviceType // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

/// @nodoc


class AddSongToPlaylistEvent implements PlaylistsEvent {
  const AddSongToPlaylistEvent(this.songId);
  

 final  String songId;

/// Create a copy of PlaylistsEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AddSongToPlaylistEventCopyWith<AddSongToPlaylistEvent> get copyWith => _$AddSongToPlaylistEventCopyWithImpl<AddSongToPlaylistEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AddSongToPlaylistEvent&&(identical(other.songId, songId) || other.songId == songId));
}


@override
int get hashCode => Object.hash(runtimeType,songId);

@override
String toString() {
  return 'PlaylistsEvent.addSongToPlaylist(songId: $songId)';
}


}

/// @nodoc
abstract mixin class $AddSongToPlaylistEventCopyWith<$Res> implements $PlaylistsEventCopyWith<$Res> {
  factory $AddSongToPlaylistEventCopyWith(AddSongToPlaylistEvent value, $Res Function(AddSongToPlaylistEvent) _then) = _$AddSongToPlaylistEventCopyWithImpl;
@useResult
$Res call({
 String songId
});




}
/// @nodoc
class _$AddSongToPlaylistEventCopyWithImpl<$Res>
    implements $AddSongToPlaylistEventCopyWith<$Res> {
  _$AddSongToPlaylistEventCopyWithImpl(this._self, this._then);

  final AddSongToPlaylistEvent _self;
  final $Res Function(AddSongToPlaylistEvent) _then;

/// Create a copy of PlaylistsEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? songId = null,}) {
  return _then(AddSongToPlaylistEvent(
null == songId ? _self.songId : songId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class ReorderPlaylistEvent implements PlaylistsEvent {
  const ReorderPlaylistEvent(this.oldIndex, this.newIndex);
  

 final  int oldIndex;
 final  int newIndex;

/// Create a copy of PlaylistsEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ReorderPlaylistEventCopyWith<ReorderPlaylistEvent> get copyWith => _$ReorderPlaylistEventCopyWithImpl<ReorderPlaylistEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ReorderPlaylistEvent&&(identical(other.oldIndex, oldIndex) || other.oldIndex == oldIndex)&&(identical(other.newIndex, newIndex) || other.newIndex == newIndex));
}


@override
int get hashCode => Object.hash(runtimeType,oldIndex,newIndex);

@override
String toString() {
  return 'PlaylistsEvent.reorderPlaylist(oldIndex: $oldIndex, newIndex: $newIndex)';
}


}

/// @nodoc
abstract mixin class $ReorderPlaylistEventCopyWith<$Res> implements $PlaylistsEventCopyWith<$Res> {
  factory $ReorderPlaylistEventCopyWith(ReorderPlaylistEvent value, $Res Function(ReorderPlaylistEvent) _then) = _$ReorderPlaylistEventCopyWithImpl;
@useResult
$Res call({
 int oldIndex, int newIndex
});




}
/// @nodoc
class _$ReorderPlaylistEventCopyWithImpl<$Res>
    implements $ReorderPlaylistEventCopyWith<$Res> {
  _$ReorderPlaylistEventCopyWithImpl(this._self, this._then);

  final ReorderPlaylistEvent _self;
  final $Res Function(ReorderPlaylistEvent) _then;

/// Create a copy of PlaylistsEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? oldIndex = null,Object? newIndex = null,}) {
  return _then(ReorderPlaylistEvent(
null == oldIndex ? _self.oldIndex : oldIndex // ignore: cast_nullable_to_non_nullable
as int,null == newIndex ? _self.newIndex : newIndex // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class ToggleLockEvent implements PlaylistsEvent {
  const ToggleLockEvent();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ToggleLockEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'PlaylistsEvent.toggleLock()';
}


}




// dart format on
