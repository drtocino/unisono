import 'package:flutter_test/flutter_test.dart';
import 'package:bloc_test/bloc_test.dart';
import 'package:get_it/get_it.dart';
import 'package:unisono/features/lyrics/presentation/bloc/lyric_bloc.dart';
import 'package:unisono/features/lyrics/domain/usecases/auto_save_lyrics.dart';
import 'package:unisono/features/lyrics/domain/usecases/parse_lyrics.dart';
import 'package:unisono/features/lyrics/data/engines/lyric_parser.dart';
import 'package:unisono/features/song_linking/domain/usecases/propagate_format_edits.dart';
import 'package:unisono/features/songbook/domain/repositories/song_repository.dart';
import 'package:unisono/features/song_linking/domain/repositories/linking_repository.dart';
import 'package:fpdart/fpdart.dart';
class FakeSongRepository implements SongRepository {
  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class FakePropagateFormatEdits extends PropagateFormatEdits {
  FakePropagateFormatEdits() : super(FakeLinkingRepository());

  @override
  Future<Either<String, Unit>> call(String sourceSongId, String newLyrics) async {
    return const Right(unit);
  }
}

class FakeLinkingRepository implements LinkingRepository {
  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class FakeAutoSaveLyrics extends AutoSaveLyrics {
  FakeAutoSaveLyrics()
    : super(FakeSongRepository(), FakePropagateFormatEdits());
  int calls = 0;

  @override
  Future<bool> call(String songId, String rawText) async {
    calls++;
    return true;
  }
}

void main() {
  group('Lyric Auto Save Integration', () {
    late LyricBloc lyricBloc;
    late FakeAutoSaveLyrics fakeAutoSaveLyrics;
    late ParseLyrics parseLyrics;

    setUp(() {
      fakeAutoSaveLyrics = FakeAutoSaveLyrics();
      parseLyrics = ParseLyrics(LyricParser());
      lyricBloc = LyricBloc(
        autoSaveLyrics: fakeAutoSaveLyrics,
        parseLyrics: parseLyrics,
      );
    });

    tearDown(() {
      lyricBloc.close();
    });

    blocTest<LyricBloc, LyricState>(
      'emits saving state and calls use case when text changes after debounce',
      build: () {
        return lyricBloc;
      },
      act: (bloc) async {
        bloc.add(const LyricEvent.loadSheet(songId: '1', rawText: 'Initial'));
        await Future.delayed(const Duration(milliseconds: 100)); // allow load
        bloc.add(const LyricEvent.textChanged('Updated Lyrics'));
        // The bloc should debounce saves by some amount (e.g. 500ms)
        await Future.delayed(const Duration(milliseconds: 600));
      },
      verify: (_) {
        expect(fakeAutoSaveLyrics.calls, 1);
      },
    );
  });
}
