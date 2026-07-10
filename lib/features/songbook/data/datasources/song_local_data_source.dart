import '../../domain/entities/song.dart';
import '../../domain/entities/song_format.dart';
import '../../domain/entities/personal_collection.dart';

abstract class SongLocalDataSource {
  Future<void> cacheSong(Song song);
  Future<void> cacheSongFormat(SongFormat format);
  Future<List<Song>> searchSongs(String query);
  
  Future<void> cacheCollection(PersonalCollection collection);
  Future<List<PersonalCollection>> getCollections(String userId);
}
