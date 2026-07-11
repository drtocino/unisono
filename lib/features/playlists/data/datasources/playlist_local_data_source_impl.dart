import 'package:drift/drift.dart';
import 'package:injectable/injectable.dart';
import 'package:unisono/core/storage/unisono_database.dart' as db;
import 'package:unisono/features/playlists/data/datasources/playlist_local_data_source.dart';
import 'package:unisono/features/playlists/domain/entities/playlist.dart' as domain;
import 'package:unisono/features/playlists/domain/entities/playlist_item.dart' as domain_item;

@Injectable(as: PlaylistLocalDataSource)
class PlaylistLocalDataSourceImpl implements PlaylistLocalDataSource {
  final db.UnisonoDatabase _database;

  PlaylistLocalDataSourceImpl(this._database);

  @override
  Future<domain.Playlist> createPlaylist(
    String groupId, 
    String name, 
    String createdBy, 
    {DateTime? serviceDate, String? serviceType}
  ) async {
    final companion = db.PlaylistsCompanion.insert(
      groupId: groupId,
      name: name,
      createdBy: createdBy,
      serviceDate: Value(serviceDate),
      serviceType: Value(serviceType),
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
    );

    final row = await _database.into(_database.playlists).insertReturning(companion);
    return _mapPlaylist(row);
  }

  @override
  Future<List<domain.Playlist>> getGroupPlaylists(String groupId) async {
    final query = _database.select(_database.playlists)
      ..where((t) => t.groupId.equals(groupId));
    
    final rows = await query.get();
    return rows.map(_mapPlaylist).toList();
  }

  @override
  Future<domain.Playlist?> getPlaylist(String playlistId) async {
    final query = _database.select(_database.playlists)
      ..where((t) => t.id.equals(playlistId));
    
    final row = await query.getSingleOrNull();
    if (row == null) return null;
    return _mapPlaylist(row);
  }

  @override
  Future<domain.Playlist> lockPlaylist(String playlistId, String lockedBy) async {
    final query = _database.update(_database.playlists)
      ..where((t) => t.id.equals(playlistId));
    
    final rowsUpdated = await query.writeReturning(db.PlaylistsCompanion(
      isLocked: const Value(true),
      lockedBy: Value(lockedBy),
      lockedAt: Value(DateTime.now()),
      updatedAt: Value(DateTime.now()),
    ));

    if (rowsUpdated.isEmpty) throw Exception('Playlist not found');
    return _mapPlaylist(rowsUpdated.first);
  }

  @override
  Future<domain.Playlist> unlockPlaylist(String playlistId) async {
    final query = _database.update(_database.playlists)
      ..where((t) => t.id.equals(playlistId));
    
    final rowsUpdated = await query.writeReturning(db.PlaylistsCompanion(
      isLocked: const Value(false),
      lockedBy: const Value(null),
      lockedAt: const Value(null),
      updatedAt: Value(DateTime.now()),
    ));

    if (rowsUpdated.isEmpty) throw Exception('Playlist not found');
    return _mapPlaylist(rowsUpdated.first);
  }

  @override
  Future<domain_item.PlaylistItem> addSongToPlaylist(String playlistId, String songId, int sortOrder) async {
    final companion = db.PlaylistItemsCompanion.insert(
      playlistId: playlistId,
      songId: songId,
      sortOrder: sortOrder,
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
    );

    final row = await _database.into(_database.playlistItems).insertReturning(companion);
    return _mapPlaylistItem(row);
  }

  @override
  Future<void> removeSongFromPlaylist(String playlistItemId) async {
    await (_database.delete(_database.playlistItems)
      ..where((t) => t.id.equals(playlistItemId))).go();
  }

  @override
  Future<void> reorderPlaylistItems(String playlistId, List<String> orderedItemIds) async {
    await _database.transaction(() async {
      for (int i = 0; i < orderedItemIds.length; i++) {
        await (_database.update(_database.playlistItems)
          ..where((t) => t.id.equals(orderedItemIds[i]) & t.playlistId.equals(playlistId))
        ).write(db.PlaylistItemsCompanion(
          sortOrder: Value(i),
          updatedAt: Value(DateTime.now()),
        ));
      }
    });
  }

  @override
  Future<List<domain_item.PlaylistItem>> getPlaylistItems(String playlistId) async {
    final query = _database.select(_database.playlistItems)
      ..where((t) => t.playlistId.equals(playlistId))
      ..orderBy([(t) => OrderingTerm(expression: t.sortOrder, mode: OrderingMode.asc)]);
    
    final rows = await query.get();
    return rows.map(_mapPlaylistItem).toList();
  }

  domain.Playlist _mapPlaylist(db.Playlist row) {
    return domain.Playlist(
      id: row.id,
      groupId: row.groupId,
      name: row.name,
      serviceDate: row.serviceDate,
      serviceType: row.serviceType,
      notes: row.notes,
      isLocked: row.isLocked,
      lockedBy: row.lockedBy,
      lockedAt: row.lockedAt,
      createdBy: row.createdBy,
      createdAt: row.createdAt,
    );
  }

  domain_item.PlaylistItem _mapPlaylistItem(db.PlaylistItem row) {
    return domain_item.PlaylistItem(
      id: row.id,
      playlistId: row.playlistId,
      songId: row.songId,
      sortOrder: row.sortOrder,
      createdAt: row.createdAt,
    );
  }
}
