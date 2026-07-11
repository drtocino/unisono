import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';
import 'package:unisono/core/auth/ports/auth_port.dart';
import 'package:unisono/features/playlists/data/datasources/playlist_local_data_source.dart';
import 'package:unisono/features/playlists/domain/entities/playlist.dart';
import 'package:unisono/features/playlists/domain/entities/playlist_item.dart';
import 'package:unisono/features/playlists/domain/repositories/playlist_repository.dart';

@Injectable(as: PlaylistRepository)
class PlaylistRepositoryImpl implements PlaylistRepository {
  final PlaylistLocalDataSource localDataSource;
  final AuthPort authPort;

  PlaylistRepositoryImpl(this.localDataSource, this.authPort);

  String get _currentUserId {
    final id = authPort.currentUserId;
    if (id == null) throw Exception('User not authenticated');
    return id;
  }

  @override
  Future<Either<String, Playlist>> createPlaylist(String groupId, String name, {DateTime? serviceDate, String? serviceType}) async {
    try {
      final playlist = await localDataSource.createPlaylist(
        groupId, 
        name, 
        _currentUserId, 
        serviceDate: serviceDate, 
        serviceType: serviceType
      );
      return Right(playlist);
    } catch (e) {
      return Left('Failed to create playlist: $e');
    }
  }

  @override
  Future<Either<String, List<Playlist>>> getGroupPlaylists(String groupId) async {
    try {
      final playlists = await localDataSource.getGroupPlaylists(groupId);
      return Right(playlists);
    } catch (e) {
      return Left('Failed to get playlists: $e');
    }
  }

  @override
  Future<Either<String, Playlist>> getPlaylist(String playlistId) async {
    try {
      final playlist = await localDataSource.getPlaylist(playlistId);
      if (playlist == null) return const Left('Playlist not found');
      return Right(playlist);
    } catch (e) {
      return Left('Failed to get playlist: $e');
    }
  }

  @override
  Future<Either<String, Playlist>> lockPlaylist(String playlistId) async {
    try {
      final playlist = await localDataSource.lockPlaylist(playlistId, _currentUserId);
      return Right(playlist);
    } catch (e) {
      return Left('Failed to lock playlist: $e');
    }
  }

  @override
  Future<Either<String, Playlist>> unlockPlaylist(String playlistId) async {
    try {
      final playlist = await localDataSource.unlockPlaylist(playlistId);
      return Right(playlist);
    } catch (e) {
      return Left('Failed to unlock playlist: $e');
    }
  }

  @override
  Future<Either<String, PlaylistItem>> addSongToPlaylist(String playlistId, String songId) async {
    try {
      final existingItems = await localDataSource.getPlaylistItems(playlistId);
      final sortOrder = existingItems.length;
      
      final item = await localDataSource.addSongToPlaylist(playlistId, songId, sortOrder);
      return Right(item);
    } catch (e) {
      return Left('Failed to add song: $e');
    }
  }

  @override
  Future<Either<String, Unit>> removeSongFromPlaylist(String playlistItemId) async {
    try {
      await localDataSource.removeSongFromPlaylist(playlistItemId);
      return const Right(unit);
    } catch (e) {
      return Left('Failed to remove song: $e');
    }
  }

  @override
  Future<Either<String, Unit>> reorderPlaylist(String playlistId, List<String> playlistItemIds) async {
    try {
      await localDataSource.reorderPlaylistItems(playlistId, playlistItemIds);
      return const Right(unit);
    } catch (e) {
      return Left('Failed to reorder playlist: $e');
    }
  }

  @override
  Future<Either<String, List<PlaylistItem>>> getPlaylistItems(String playlistId) async {
    try {
      final items = await localDataSource.getPlaylistItems(playlistId);
      return Right(items);
    } catch (e) {
      return Left('Failed to get playlist items: $e');
    }
  }
}
