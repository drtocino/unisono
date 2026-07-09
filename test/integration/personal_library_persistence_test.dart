import 'package:flutter_test/flutter_test.dart';
import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:unisono/core/storage/unisono_database.dart';
import 'package:unisono/features/songbook/data/datasources/drift_song_local_data_source.dart';
import 'package:unisono/features/songbook/domain/entities/song.dart' as entity;

void main() {
  late UnisonoDatabase database;
  late DriftSongLocalDataSource dataSource;

  setUp(() {
    database = UnisonoDatabase.forTesting(DatabaseConnection(NativeDatabase.memory()));
    dataSource = DriftSongLocalDataSource(database);
  });

  tearDown(() async {
    await database.close();
  });

  test('should cache and retrieve song from drift database', () async {
    // arrange
    const song = entity.Song(
      id: 'song1',
      title: 'Amazing Grace',
      artist: 'John Newton',
      ownerType: 'user',
      ownerId: 'user1',
    );

    // act
    await dataSource.cacheSong(song);
    final results = await dataSource.searchSongs('Amazing');

    // assert
    expect(results.length, 1);
    expect(results.first.id, 'song1');
    expect(results.first.title, 'Amazing Grace');
  });
}
