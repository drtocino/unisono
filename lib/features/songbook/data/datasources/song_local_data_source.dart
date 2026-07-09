import '../../domain/entities/song.dart';

abstract class SongLocalDataSource {
  Future<void> cacheSong(Song song);
  Future<List<Song>> searchSongs(String query);
}
