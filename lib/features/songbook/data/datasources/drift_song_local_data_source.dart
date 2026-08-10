import 'package:drift/drift.dart';
import 'package:unisono/core/storage/unisono_database.dart';
import 'package:unisono/features/songbook/domain/entities/song.dart' as entity;
import 'package:unisono/features/songbook/domain/entities/song_format.dart' as entity_format;
import 'package:unisono/features/songbook/domain/entities/personal_collection.dart' as entity_collection;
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
  Future<void> cacheSongFormat(entity_format.SongFormat format) async {
    await database.into(database.songFormats).insert(
      SongFormatsCompanion.insert(
        id: Value(format.id),
        songId: format.songId,
        formatType: format.formatType,
        content: format.content,
        contentType: format.formatType == 'sheet_music' ? 'application/pdf' : 'text/plain',
        syncStatus: Value(format.syncStatus),
        version: Value(format.version),
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
      ),
      mode: InsertMode.insertOrReplace,
    );
  }

  @override
  Future<List<entity.Song>> searchSongs(String query) async {
    final queryExpr = database.select(database.songs)
      ..where((t) => t.deletedAt.isNull());
    
    if (query.isNotEmpty) {
      queryExpr.where((t) => t.title.like('%$query%') | t.artist.like('%$query%'));
    }
      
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
  Future<entity.Song?> getSongById(String id) async {
    final queryExpr = database.select(database.songs)
      ..where((t) => t.id.equals(id));
      
    final row = await queryExpr.getSingleOrNull();
    
    if (row == null) return null;
    
    return entity.Song(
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
    );
  }

  @override
  Future<List<entity_format.SongFormat>> getSongFormats(String songId) async {
    final queryExpr = database.select(database.songFormats)
      ..where((t) => t.songId.equals(songId) & t.deletedAt.isNull());

    final results = await queryExpr.get();

    return results.map((row) => entity_format.SongFormat(
      id: row.id,
      songId: row.songId,
      formatType: row.formatType,
      content: row.content,
      syncStatus: row.syncStatus,
      version: row.version,
    )).toList();
  }

  @override
  Future<void> updateSongFormat({
    required String songId,
    required String formatType,
    required String content,
  }) async {
    await (database.update(database.songFormats)
          ..where((t) => t.songId.equals(songId) & t.formatType.equals(formatType)))
        .write(
      SongFormatsCompanion(
        content: Value(content),
        updatedAt: Value(DateTime.now()),
      ),
    );
  }

  @override
  Future<void> cacheCollection(entity_collection.PersonalCollection collection) async {
    await database.transaction(() async {
      await database.into(database.personalCollections).insert(
        PersonalCollectionsCompanion.insert(
          id: Value(collection.id),
          userId: collection.ownerId,
          name: collection.name,
          createdAt: DateTime.now(),
          updatedAt: DateTime.now(),
        ),
        mode: InsertMode.insertOrReplace,
      );

      // Delete existing items for this collection and re-insert
      await (database.delete(database.personalCollectionItems)
            ..where((t) => t.collectionId.equals(collection.id)))
          .go();

      for (var i = 0; i < collection.songIds.length; i++) {
        await database.into(database.personalCollectionItems).insert(
          PersonalCollectionItemsCompanion.insert(
            collectionId: collection.id,
            songId: collection.songIds[i],
            sortOrder: i,
          ),
        );
      }
    });
  }

  @override
  Future<List<entity_collection.PersonalCollection>> getCollections(String userId) async {
    final queryExpr = database.select(database.personalCollections)
      ..where((t) => t.userId.equals(userId));
    
    final results = await queryExpr.get();
    final collections = <entity_collection.PersonalCollection>[];

    for (final row in results) {
      final itemsExpr = database.select(database.personalCollectionItems)
        ..where((t) => t.collectionId.equals(row.id))
        ..orderBy([(t) => OrderingTerm(expression: t.sortOrder)]);
      
      final items = await itemsExpr.get();
      final songIds = items.map((i) => i.songId).toList();

      collections.add(entity_collection.PersonalCollection(
        id: row.id,
        name: row.name,
        ownerId: row.userId,
        songIds: songIds,
        syncStatus: 'synced',
      ));
    }
    
    return collections;
  }

  @override
  Future<void> deleteSong(String id) async {
    await database.transaction(() async {
      // Soft delete the song
      await (database.update(database.songs)..where((t) => t.id.equals(id))).write(
        SongsCompanion(
          deletedAt: Value(DateTime.now()),
          syncStatus: const Value('pending'),
          updatedAt: Value(DateTime.now()),
        ),
      );

      // Soft delete associated formats
      await (database.update(database.songFormats)..where((t) => t.songId.equals(id))).write(
        SongFormatsCompanion(
          deletedAt: Value(DateTime.now()),
          syncStatus: const Value('pending'),
          updatedAt: Value(DateTime.now()),
        ),
      );
    });
  }
}
