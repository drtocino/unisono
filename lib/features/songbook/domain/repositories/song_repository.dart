import 'package:fpdart/fpdart.dart';
import '../entities/song.dart';

abstract class SongRepository {
  Future<Either<String, String>> createSong({
    required String title,
    String? artist,
    required String ownerId,
  });

  Future<Either<String, List<Song>>> searchSongs(String query);

  Future<Either<String, void>> updateCollection({
    required String collectionId,
    required List<String> songIds,
  });
}
