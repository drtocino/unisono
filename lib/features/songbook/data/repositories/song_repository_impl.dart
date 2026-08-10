import 'package:fpdart/fpdart.dart';
import '../../domain/entities/song.dart';
import '../../domain/entities/song_format.dart';
import '../../domain/entities/personal_collection.dart';
import '../../domain/repositories/song_repository.dart';
import 'package:injectable/injectable.dart';
import '../datasources/song_local_data_source.dart';
import '../datasources/song_remote_data_source.dart';
import 'package:uuid/uuid.dart';

@LazySingleton(as: SongRepository)
class SongRepositoryImpl implements SongRepository {
  final SongLocalDataSource localDataSource;
  final SongRemoteDataSource remoteDataSource;
  final Uuid uuid;

  SongRepositoryImpl({
    required this.localDataSource,
    required this.remoteDataSource,
    this.uuid = const Uuid(),
  });

  @override
  Future<Either<String, String>> createSong({
    required String title,
    String? artist,
    required String ownerId,
    required String formatType,
    String? content,
  }) async {
    try {
      final id = uuid.v4();
      final song = Song(
        id: id,
        title: title,
        artist: artist,
        ownerId: ownerId,
        ownerType: 'user',
      );
      
      final formatId = uuid.v4();
      final songFormat = SongFormat(
        id: formatId,
        songId: id,
        formatType: formatType,
        content: content ?? '',
        syncStatus: 'synced',
      );
      
      await localDataSource.cacheSong(song);
      await localDataSource.cacheSongFormat(songFormat);
      
      // Async outbox approach: we might not await the remote source in a real offline-first app,
      // but for this basic test, we'll just try to create it.
      try {
        await remoteDataSource.createSong(song);
        // TODO: implement remoteDataSource.createSongFormat
      } catch (_) {
        // Ignore remote failure for offline-first
      }
      
      return Right(id);
    } catch (e) {
      return Left(e.toString());
    }
  }

  @override
  Future<Either<String, List<Song>>> searchSongs(String query) async {
    try {
      final songs = await localDataSource.searchSongs(query);
      return Right(songs);
    } catch (e) {
      return Left(e.toString());
    }
  }

  @override
  Future<Either<String, Song>> getSongById(String id) async {
    try {
      final song = await localDataSource.getSongById(id);
      if (song == null) {
        return const Left('Song not found');
      }
      return Right(song);
    } catch (e) {
      return Left(e.toString());
    }
  }

  @override
  Future<Either<String, void>> deleteSong(String id) async {
    try {
      await localDataSource.deleteSong(id);
      return const Right(null);
    } catch (e) {
      return Left(e.toString());
    }
  }

  @override
  Future<Either<String, List<SongFormat>>> getSongFormats(String songId) async {
    try {
      final formats = await localDataSource.getSongFormats(songId);
      return Right(formats);
    } catch (e) {
      return Left(e.toString());
    }
  }

  @override
  Future<Either<String, void>> updateSongFormat({
    required String songId,
    required String formatType,
    required String content,
  }) async {
    try {
      await localDataSource.updateSongFormat(
        songId: songId,
        formatType: formatType,
        content: content,
      );
      return const Right(null);
    } catch (e) {
      return Left(e.toString());
    }
  }

  @override
  Future<Either<String, String>> createCollection({
    required String name,
    required String ownerId,
  }) async {
    try {
      final id = uuid.v4();
      final collection = PersonalCollection(
        id: id,
        name: name,
        ownerId: ownerId,
        songIds: const [],
        syncStatus: 'synced',
      );
      
      await localDataSource.cacheCollection(collection);
      return Right(id);
    } catch (e) {
      return Left(e.toString());
    }
  }

  @override
  Future<Either<String, List<PersonalCollection>>> getCollections(String userId) async {
    try {
      final collections = await localDataSource.getCollections(userId);
      return Right(collections);
    } catch (e) {
      return Left(e.toString());
    }
  }

  @override
  Future<Either<String, void>> updateCollection({
    required String collectionId,
    required List<String> songIds,
  }) async {
    try {
      // For now, this requires reading the collection first, updating its songIds, and caching again.
      // But we don't have a getCollection(id) yet. Let's get all and find it.
      final collections = await localDataSource.getCollections('current_user'); // Hardcoded ownerId
      final collection = collections.firstWhere((c) => c.id == collectionId);
      
      final updated = collection.copyWith(songIds: songIds);
      await localDataSource.cacheCollection(updated);
      return const Right(null);
    } catch (e) {
      return Left(e.toString());
    }
  }
}
