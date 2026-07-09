import 'package:drift/drift.dart';
import 'package:unisono/core/storage/unisono_database.dart';
import 'package:unisono/features/songbook/domain/entities/song.dart' as entity;
import 'package:injectable/injectable.dart';
import 'song_local_data_source.dart';

@LazySingleton(as: SongLocalDataSource)
class DriftSongLocalDataSource implements SongLocalDataSource {
  final UnisonoDatabase database;

  DriftSongLocalDataSource(this.database);

  @override
  Future<void> cacheSong(entity.Song song) async {
    await database.into(database.songs).insert(
      SongsCompanion.insert(
        id: Value(song.id),
        title: song.title,
        artist: Value(song.artist),
        key: Value(song.key),
        tempo: Value(song.tempo),
        timeSignature: Value(song.timeSignature),
        ownerType: song.ownerType,
        ownerId: song.ownerId,
        linkedSongId: Value(song.linkedSongId),
        syncStatus: Value(song.syncStatus ?? 'synced'),
        version: Value(song.version),
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
      ),
      mode: InsertMode.insertOrReplace,
    );
  }

  @override
  Future<List<entity.Song>> searchSongs(String query) async {
    final queryExpr = database.select(database.songs)
      ..where((t) => t.title.like('%$query%') | t.artist.like('%$query%'));
      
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
}
