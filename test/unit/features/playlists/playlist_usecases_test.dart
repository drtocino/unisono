import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:unisono/features/playlists/domain/entities/playlist.dart';
import 'package:unisono/features/playlists/domain/entities/playlist_item.dart';
import 'package:unisono/features/playlists/domain/repositories/playlist_repository.dart';
import 'package:unisono/features/playlists/domain/usecases/add_song_to_playlist.dart';
import 'package:unisono/features/playlists/domain/usecases/create_playlist.dart';
import 'package:unisono/features/playlists/domain/usecases/lock_playlist.dart';
import 'package:unisono/features/playlists/domain/usecases/reorder_playlist.dart';

class MockPlaylistRepository implements PlaylistRepository {
  @override
  Future<Either<String, PlaylistItem>> addSongToPlaylist(String playlistId, String songId) async {
    return Right(PlaylistItem(id: 'i1', playlistId: playlistId, songId: songId, sortOrder: 0, createdAt: DateTime.now()));
  }

  @override
  Future<Either<String, Playlist>> createPlaylist(String groupId, String name, {DateTime? serviceDate, String? serviceType}) async {
    return Right(Playlist(
      id: 'p1', 
      groupId: groupId, 
      name: name, 
      createdBy: 'u1', 
      createdAt: DateTime.now(),
      serviceDate: serviceDate,
      serviceType: serviceType,
    ));
  }

  @override
  Future<Either<String, List<Playlist>>> getGroupPlaylists(String groupId) async {
    return const Right([]);
  }

  @override
  Future<Either<String, Playlist>> getPlaylist(String playlistId) async {
    return const Left('Not implemented');
  }

  @override
  Future<Either<String, List<PlaylistItem>>> getPlaylistItems(String playlistId) async {
    return const Right([]);
  }

  @override
  Future<Either<String, Playlist>> lockPlaylist(String playlistId) async {
    return Right(Playlist(
      id: playlistId, 
      groupId: 'g1', 
      name: 'Locked', 
      createdBy: 'u1', 
      createdAt: DateTime.now(),
      isLocked: true,
      lockedBy: 'u1',
      lockedAt: DateTime.now()
    ));
  }

  @override
  Future<Either<String, Unit>> removeSongFromPlaylist(String playlistItemId) async {
    return const Right(unit);
  }

  @override
  Future<Either<String, Unit>> reorderPlaylist(String playlistId, List<String> playlistItemIds) async {
    return const Right(unit);
  }

  @override
  Future<Either<String, Playlist>> unlockPlaylist(String playlistId) async {
    return const Left('Not implemented');
  }
}

void main() {
  late MockPlaylistRepository repository;
  late CreatePlaylist createPlaylist;
  late AddSongToPlaylist addSongToPlaylist;
  late ReorderPlaylist reorderPlaylist;
  late LockPlaylist lockPlaylist;

  setUp(() {
    repository = MockPlaylistRepository();
    createPlaylist = CreatePlaylist(repository);
    addSongToPlaylist = AddSongToPlaylist(repository);
    reorderPlaylist = ReorderPlaylist(repository);
    lockPlaylist = LockPlaylist(repository);
  });

  group('Playlist UseCases', () {
    test('CreatePlaylist returns error if name is empty', () async {
      final result = await createPlaylist('g1', '');
      expect(result.isLeft(), true);
    });

    test('CreatePlaylist succeeds with valid input', () async {
      final result = await createPlaylist('g1', 'Sunday Service');
      expect(result.isRight(), true);
      result.fold(
        (l) => fail('Should be Right'), 
        (r) => expect(r.name, 'Sunday Service')
      );
    });

    test('AddSongToPlaylist fails with empty IDs', () async {
      final result = await addSongToPlaylist('', 's1');
      expect(result.isLeft(), true);
    });

    test('LockPlaylist succeeds', () async {
      final result = await lockPlaylist('p1');
      expect(result.isRight(), true);
      result.fold(
        (l) => fail('Should be Right'), 
        (r) => expect(r.isLocked, true)
      );
    });
  });
}
