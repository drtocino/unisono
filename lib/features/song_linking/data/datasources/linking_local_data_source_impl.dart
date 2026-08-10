import 'package:drift/drift.dart';
import 'package:injectable/injectable.dart';
import 'package:unisono/core/storage/unisono_database.dart';
import 'package:unisono/features/songbook/domain/entities/song.dart' as entity;
import 'package:unisono/features/song_linking/data/datasources/linking_local_data_source.dart';

@LazySingleton(as: LinkingLocalDataSource)
class LinkingLocalDataSourceImpl implements LinkingLocalDataSource {
  final UnisonoDatabase database;

  LinkingLocalDataSourceImpl(this.database);

  @override
  Future<void> linkFormats(String songId1, String songId2) async {
    await database.transaction(() async {
      // Migrate formats from songId2 to songId1
      await (database.update(database.songFormats)..where((t) => t.songId.equals(songId2))).write(
        SongFormatsCompanion(
          songId: Value(songId1),
          updatedAt: Value(DateTime.now()),
        ),
      );

      // Soft-delete songId2
      await (database.update(database.songs)..where((t) => t.id.equals(songId2))).write(
        SongsCompanion(
          deletedAt: Value(DateTime.now()),
          syncStatus: const Value('pending'),
          updatedAt: Value(DateTime.now()),
        ),
      );
    });
  }

  @override
  Future<List<entity.Song>> getLinkedSongs(String songId) async {
    // Find all songs that share this linkedSongId or are the linkedSongId
    final queryExpr = database.select(database.songs)..where((t) => 
        t.linkedSongId.equals(songId) | 
        t.id.equals(songId) |
        // also get the parent if this song is a child
        t.id.isInQuery(database.selectOnly(database.songs)..addColumns([database.songs.linkedSongId])..where(database.songs.id.equals(songId)))
    );
    
    final results = await queryExpr.get();
    
    return results.map((row) => entity.Song(
      id: row.id,
      title: row.title,
      artist: row.artist,
      key: row.key,
      tempo: row.tempo,
      timeSignature: row.timeSignature,
      ownerType: row.ownerType,
      ownerId: row.ownerId,
      linkedSongId: row.linkedSongId,
      syncStatus: row.syncStatus,
      version: row.version,
    )).toList();
  }

  @override
  Future<void> propagateLyrics(String sourceSongId, String newLyrics) async {
    final linkedSongs = await getLinkedSongs(sourceSongId);
    
    await database.transaction(() async {
      for (final song in linkedSongs) {
        if (song.id == sourceSongId) continue;
        
        // Find the lyrics format for the linked song
        final formatsExpr = database.select(database.songFormats)
          ..where((t) => t.songId.equals(song.id) & t.formatType.equals('lyrics'));
          
        final formatRow = await formatsExpr.getSingleOrNull();
        if (formatRow != null) {
          // Replace content with new lyrics
          await (database.update(database.songFormats)..where((t) => t.id.equals(formatRow.id))).write(
            SongFormatsCompanion(
              content: Value(newLyrics),
              updatedAt: Value(DateTime.now()),
            ),
          );
        }
      }
    });
  }
}
