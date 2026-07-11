import 'package:fpdart/fpdart.dart';
import 'package:unisono/features/playlists/domain/entities/playlist.dart';
import 'package:unisono/features/playlists/domain/entities/playlist_item.dart';

abstract class PlaylistRepository {
  Future<Either<String, Playlist>> createPlaylist(String groupId, String name, {DateTime? serviceDate, String? serviceType});
  Future<Either<String, List<Playlist>>> getGroupPlaylists(String groupId);
  Future<Either<String, Playlist>> getPlaylist(String playlistId);
  Future<Either<String, Playlist>> lockPlaylist(String playlistId);
  Future<Either<String, Playlist>> unlockPlaylist(String playlistId);
  Future<Either<String, PlaylistItem>> addSongToPlaylist(String playlistId, String songId);
  Future<Either<String, Unit>> removeSongFromPlaylist(String playlistItemId);
  Future<Either<String, Unit>> reorderPlaylist(String playlistId, List<String> playlistItemIds);
  Future<Either<String, List<PlaylistItem>>> getPlaylistItems(String playlistId);
}
