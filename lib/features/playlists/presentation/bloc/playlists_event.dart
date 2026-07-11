import 'package:freezed_annotation/freezed_annotation.dart';

part 'playlists_event.freezed.dart';

@freezed
class PlaylistsEvent with _$PlaylistsEvent {
  const factory PlaylistsEvent.loadGroupPlaylists(String groupId) = LoadGroupPlaylists;
  const factory PlaylistsEvent.selectPlaylist(String playlistId) = SelectPlaylistEvent;
  const factory PlaylistsEvent.createPlaylist(String groupId, String name, {DateTime? serviceDate, String? serviceType}) = CreatePlaylistEvent;
  const factory PlaylistsEvent.addSongToPlaylist(String songId) = AddSongToPlaylistEvent;
  const factory PlaylistsEvent.reorderPlaylist(int oldIndex, int newIndex) = ReorderPlaylistEvent;
  const factory PlaylistsEvent.toggleLock() = ToggleLockEvent;
}
