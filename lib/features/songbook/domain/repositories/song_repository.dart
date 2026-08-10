import 'package:fpdart/fpdart.dart';
import '../entities/song.dart';
import '../entities/song_format.dart';
import '../entities/personal_collection.dart';

abstract class SongRepository {
  Future<Either<String, String>> createSong({
    required String title,
    String? artist,
    required String ownerId,
    required String formatType,
    String? content,
  });

  Future<Either<String, List<Song>>> searchSongs(String query);

  Future<Either<String, Song>> getSongById(String id);

  Future<Either<String, void>> deleteSong(String id);

  Future<Either<String, List<SongFormat>>> getSongFormats(String songId);

  Future<Either<String, void>> updateSongFormat({
    required String songId,
    required String formatType,
    required String content,
  });

  Future<Either<String, String>> createCollection({
    required String name,
    required String ownerId,
  });

  Future<Either<String, List<PersonalCollection>>> getCollections(String userId);

  Future<Either<String, void>> updateCollection({
    required String collectionId,
    required List<String> songIds,
  });
}
