import 'package:unisono/features/playlists/domain/entities/playlist.dart';
import 'package:unisono/features/playlists/domain/entities/playlist_item.dart';

abstract class PlaylistLocalDataSource {
  Future<Playlist> createPlaylist(String groupId, String name, String createdBy, {DateTime? serviceDate, String? serviceType});
  Future<List<Playlist>> getGroupPlaylists(String groupId);
  Future<Playlist?> getPlaylist(String playlistId);
  Future<Playlist> lockPlaylist(String playlistId, String lockedBy);
  Future<Playlist> unlockPlaylist(String playlistId);
  
  Future<PlaylistItem> addSongToPlaylist(String playlistId, String songId, int sortOrder);
  Future<void> removeSongFromPlaylist(String playlistItemId);
  Future<void> reorderPlaylistItems(String playlistId, List<String> orderedItemIds);
  Future<List<PlaylistItem>> getPlaylistItems(String playlistId);
}
