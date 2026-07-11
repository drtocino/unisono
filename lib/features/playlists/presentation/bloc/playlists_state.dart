import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:unisono/features/playlists/domain/entities/playlist.dart';
import 'package:unisono/features/playlists/domain/entities/playlist_item.dart';
import 'package:unisono/features/songbook/domain/entities/song.dart';

part 'playlists_state.freezed.dart';

@freezed
sealed class PlaylistsState with _$PlaylistsState {
  const PlaylistsState._();

  const factory PlaylistsState({
    @Default(false) bool isLoading,
    @Default([]) List<Playlist> groupPlaylists,
    Playlist? selectedPlaylist,
    @Default([]) List<PlaylistItem> selectedPlaylistItems,
    @Default({}) Map<String, Song> songsCache, // map of songId to Song entity for display
    String? error,
    String? successMessage,
  }) = _PlaylistsState;
}
