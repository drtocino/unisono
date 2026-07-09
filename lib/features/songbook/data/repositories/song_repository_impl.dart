import 'package:fpdart/fpdart.dart';
import '../../domain/entities/song.dart';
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
      
      await localDataSource.cacheSong(song);
      
      // Async outbox approach: we might not await the remote source in a real offline-first app,
      // but for this basic test, we'll just try to create it.
      try {
        await remoteDataSource.createSong(song);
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
  Future<Either<String, void>> updateCollection({
    required String collectionId,
    required List<String> songIds,
  }) async {
    // TODO: implement local cache update for personal collections
    return const Right(null);
  }
}
