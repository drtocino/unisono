import 'package:flutter_test/flutter_test.dart';
import 'package:drift/native.dart';
import 'package:unisono/core/storage/unisono_database.dart';
import 'package:unisono/features/song_linking/data/datasources/linking_local_data_source_impl.dart';
import 'package:drift/drift.dart';

void main() {
  group('Linked Lyric Sync Integration', () {
    late UnisonoDatabase database;
    late LinkingLocalDataSourceImpl dataSource;

    setUp(() async {
      database = UnisonoDatabase.forTesting(
        DatabaseConnection(NativeDatabase.memory()),
      );
      dataSource = LinkingLocalDataSourceImpl(database);

      // Seed the database with two songs and their formats
      await database
          .into(database.songs)
          .insert(
            SongsCompanion.insert(
              id: const Value('song-1'),
              title: 'Amazing Grace',
              ownerType: 'user',
              ownerId: 'user-1',
              createdAt: DateTime.now(),
              updatedAt: DateTime.now(),
            ),
          );

      await database
          .into(database.songFormats)
          .insert(
            SongFormatsCompanion.insert(
              id: const Value('format-1'),
              songId: 'song-1',
              formatType: 'lyrics',
              content: 'Original lyrics',
              contentType: 'text/plain',
              syncStatus: const Value('synced'),
              version: const Value(1),
              createdAt: DateTime.now(),
              updatedAt: DateTime.now(),
            ),
          );

      await database
          .into(database.songs)
          .insert(
            SongsCompanion.insert(
              id: const Value('song-2'),
              title: 'Amazing Grace - Chord Chart',
              ownerType: 'user',
              ownerId: 'user-1',
              linkedSongId: const Value('song-1'), // Linking to song-1
              createdAt: DateTime.now(),
              updatedAt: DateTime.now(),
            ),
          );

      await database
          .into(database.songFormats)
          .insert(
            SongFormatsCompanion.insert(
              id: const Value('format-2'),
              songId: 'song-2',
              formatType: 'lyrics',
              content: 'Original lyrics',
              contentType: 'text/plain',
              syncStatus: const Value('synced'),
              version: const Value(1),
              createdAt: DateTime.now(),
              updatedAt: DateTime.now(),
            ),
          );
    });

    tearDown(() async {
      await database.close();
    });

    test('getLinkedSongs returns both songs for the parent or child', () async {
      final songsFromParent = await dataSource.getLinkedSongs('song-1');
      expect(songsFromParent.length, 2);
      expect(songsFromParent.any((s) => s.id == 'song-1'), isTrue);
      expect(songsFromParent.any((s) => s.id == 'song-2'), isTrue);

      final songsFromChild = await dataSource.getLinkedSongs('song-2');
      expect(songsFromChild.length, 2);
    });

    test('propagateLyrics updates linked song formats', () async {
      await dataSource.propagateLyrics('song-1', 'Updated lyrics');

      // Verify song-2 got the updated lyrics
      final format2 = await (database.select(
        database.songFormats,
      )..where((t) => t.songId.equals('song-2'))).getSingle();
      expect(format2.content, 'Updated lyrics');

      // Verify song-1 format was NOT touched by propagateLyrics (it should be updated via standard edit before calling propagate)
      final format1 = await (database.select(
        database.songFormats,
      )..where((t) => t.songId.equals('song-1'))).getSingle();
      expect(format1.content, 'Original lyrics');
    });
  });
}
