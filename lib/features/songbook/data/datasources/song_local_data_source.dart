import '../../domain/entities/song.dart';
import '../../domain/entities/song_format.dart';
import '../../domain/entities/personal_collection.dart';

abstract class SongLocalDataSource {
  Future<void> cacheSong(Song song);
  Future<void> cacheSongFormat(SongFormat format);
  Future<List<Song>> searchSongs(String query);
  Future<Song?> getSongById(String id);
  Future<List<SongFormat>> getSongFormats(String songId);
  Future<void> deleteSong(String id);
  Future<void> updateSongFormat({
    required String songId,
    required String formatType,
    required String content,
  });

  Future<void> cacheCollection(PersonalCollection collection);
  Future<List<PersonalCollection>> getCollections(String userId);
}
