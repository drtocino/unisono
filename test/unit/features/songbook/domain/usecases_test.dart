import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';
import 'package:fpdart/fpdart.dart';
import 'package:unisono/features/songbook/domain/entities/song.dart';
import 'package:unisono/features/songbook/domain/repositories/song_repository.dart';
import 'package:unisono/features/songbook/domain/usecases/create_song.dart';
import 'package:unisono/features/songbook/domain/usecases/search_songs.dart';

@GenerateMocks([SongRepository])
import 'usecases_test.mocks.dart';

void main() {
  late MockSongRepository mockSongRepository;
  late CreateSong createSong;
  late SearchSongs searchSongs;

  setUp(() {
    provideDummy<Either<String, String>>(const Right('dummy'));
    provideDummy<Either<String, List<Song>>>(const Right([]));
    mockSongRepository = MockSongRepository();
    createSong = CreateSong(mockSongRepository);
    searchSongs = SearchSongs(mockSongRepository);
  });

  group('CreateSong', () {
    test('should create a song and return its id via the repository', () async {
      // arrange
      const title = 'Amazing Grace';
      const artist = 'John Newton';
      const ownerId = 'user_123';
      const formatType = 'chord_chart';
      
      when(mockSongRepository.createSong(
        title: title, 
        artist: artist, 
        ownerId: ownerId,
        formatType: formatType,
      )).thenAnswer((_) async => const Right('song_123'));

      // act
      final result = await createSong(title: title, artist: artist, ownerId: ownerId, formatType: formatType);

      // assert
      expect(result.isRight(), isTrue);
      result.fold(
        (l) => fail('Should not return left'),
        (r) => expect(r, 'song_123'),
      );
      verify(mockSongRepository.createSong(
        title: title, 
        artist: artist, 
        ownerId: ownerId,
        formatType: formatType,
      ));
      verifyNoMoreInteractions(mockSongRepository);
    });
  });

  group('SearchSongs', () {
    test('should return a list of songs matching the query', () async {
      // arrange
      final songs = [
        const Song(
          id: '1', 
          title: 'Amazing Grace', 
          artist: 'John Newton', 
          ownerType: 'user', 
          ownerId: 'user_123', 
          tags: [], 
          syncStatus: 'synced', 
          version: 1,
        ),
      ];
      
      when(mockSongRepository.searchSongs('Amazing'))
          .thenAnswer((_) async => Right(songs));

      // act
      final result = await searchSongs('Amazing');

      // assert
      expect(result.isRight(), isTrue);
      result.fold(
        (l) => fail('Should not return left'),
        (r) => expect(r, songs),
      );
      verify(mockSongRepository.searchSongs('Amazing'));
      verifyNoMoreInteractions(mockSongRepository);
    });
  });
}
