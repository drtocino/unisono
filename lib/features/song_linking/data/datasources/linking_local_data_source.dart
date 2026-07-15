import 'package:unisono/features/songbook/domain/entities/song.dart';

abstract class LinkingLocalDataSource {
  Future<void> linkFormats(String songId1, String songId2);
  Future<List<Song>> getLinkedSongs(String songId);
  Future<void> propagateLyrics(String sourceSongId, String newLyrics);
}
