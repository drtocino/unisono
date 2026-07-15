import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:mockito/mockito.dart';
import 'package:unisono/features/song_linking/domain/usecases/link_formats.dart';
import 'package:unisono/features/song_linking/domain/usecases/propagate_format_edits.dart';
import 'package:unisono/features/song_linking/domain/repositories/linking_repository.dart';

class MockLinkingRepository extends Mock implements LinkingRepository {
  @override
  Future<Either<String, Unit>> linkFormats(String songId1, String songId2) {
    return super.noSuchMethod(
      Invocation.method(#linkFormats, [songId1, songId2]),
      returnValue: Future.value(const Right<String, Unit>(unit)),
      returnValueForMissingStub: Future.value(const Right<String, Unit>(unit)),
    );
  }

  @override
  Future<Either<String, Unit>> propagateFormatEdits(String sourceSongId, String newLyrics) {
    return super.noSuchMethod(
      Invocation.method(#propagateFormatEdits, [sourceSongId, newLyrics]),
      returnValue: Future.value(const Right<String, Unit>(unit)),
      returnValueForMissingStub: Future.value(const Right<String, Unit>(unit)),
    );
  }
}

void main() {
  group('Linking Use Cases', () {
    late MockLinkingRepository repository;
    late LinkFormats linkFormats;
    late PropagateFormatEdits propagateFormatEdits;

    setUp(() {
      repository = MockLinkingRepository();
      linkFormats = LinkFormats(repository);
      propagateFormatEdits = PropagateFormatEdits(repository);
    });

    test('linkFormats delegates to repository for valid ids', () async {
      when(repository.linkFormats('id1', 'id2')).thenAnswer((_) async => const Right(unit));
      
      final result = await linkFormats('id1', 'id2');
      
      expect(result.isRight(), isTrue);
      verify(repository.linkFormats('id1', 'id2')).called(1);
    });

    test('linkFormats returns left when ids are the same', () async {
      final result = await linkFormats('id1', 'id1');
      
      expect(result.isLeft(), isTrue);
      result.fold((l) => expect(l, 'Invalid song IDs'), (r) => fail('Should be left'));
      verifyZeroInteractions(repository);
    });

    test('propagateFormatEdits delegates to repository', () async {
      when(repository.propagateFormatEdits('id1', 'new lyrics')).thenAnswer((_) async => const Right(unit));
      
      final result = await propagateFormatEdits('id1', 'new lyrics');
      
      expect(result.isRight(), isTrue);
      verify(repository.propagateFormatEdits('id1', 'new lyrics')).called(1);
    });
  });
}
