import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';
import 'package:unisono/features/songbook/domain/entities/song.dart';
import 'package:unisono/features/songbook/data/repositories/song_repository_impl.dart';
import 'package:unisono/features/songbook/data/datasources/song_local_data_source.dart';
import 'package:unisono/features/songbook/data/datasources/song_remote_data_source.dart';

@GenerateMocks([SongLocalDataSource, SongRemoteDataSource])
import 'song_repository_impl_test.mocks.dart';

void main() {
  late MockSongLocalDataSource mockLocalDataSource;
  late MockSongRemoteDataSource mockRemoteDataSource;
  late SongRepositoryImpl repository;

  setUp(() {
    mockLocalDataSource = MockSongLocalDataSource();
    mockRemoteDataSource = MockSongRemoteDataSource();
    repository = SongRepositoryImpl(
      localDataSource: mockLocalDataSource,
      remoteDataSource: mockRemoteDataSource,
    );
  });

  group('createSong', () {
    test('should save to local and try remote data source', () async {
      // arrange
      const title = 'Test Song';
      const ownerId = 'user1';
      const formatType = 'chord_chart';

      when(
        mockLocalDataSource.cacheSong(any),
      ).thenAnswer((_) async => Future.value());
      when(
        mockLocalDataSource.cacheSongFormat(any),
      ).thenAnswer((_) async => Future.value());
      when(
        mockRemoteDataSource.createSong(any),
      ).thenAnswer((_) async => Future.value());

      // act
      final result = await repository.createSong(
        title: title,
        ownerId: ownerId,
        formatType: formatType,
      );

      // assert
      expect(result.isRight(), isTrue);

      final songCaptured =
          verify(mockLocalDataSource.cacheSong(captureAny)).captured.single
              as Song;
      expect(songCaptured.title, title);
      expect(songCaptured.ownerId, ownerId);

      verify(mockLocalDataSource.cacheSongFormat(any));

      verify(mockRemoteDataSource.createSong(songCaptured));
    });
  });

  group('searchSongs', () {
    test('should return songs from local data source', () async {
      // arrange
      final songs = [
        const Song(
          id: '1',
          title: 'Test Song',
          ownerType: 'user',
          ownerId: 'user1',
        ),
      ];
      when(mockLocalDataSource.searchSongs(any)).thenAnswer((_) async => songs);

      // act
      final result = await repository.searchSongs('Test');

      // assert
      expect(result.isRight(), isTrue);
      result.fold(
        (l) => fail('Should not return left'),
        (r) => expect(r, songs),
      );
      verify(mockLocalDataSource.searchSongs('Test'));
    });
  });
}
