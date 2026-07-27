import 'package:injectable/injectable.dart';
import 'package:unisono/features/songbook/domain/repositories/song_repository.dart';
import 'package:unisono/features/song_linking/domain/usecases/propagate_format_edits.dart';

@injectable
class AutoSaveLyrics {
  final SongRepository repository;
  final PropagateFormatEdits propagateFormatEdits;

  AutoSaveLyrics(this.repository, this.propagateFormatEdits);

  Future<bool> call(String songId, String rawText) async {
    try {
      // 1. Save the format locally
      final result = await repository.updateSongFormat(
        songId: songId,
        formatType: 'lyrics',
        content: rawText,
      );

      return result.fold(
        (failure) => false,
        (_) async {
          // 2. Propagate the edit to any linked formats (e.g. lyrics tab of a chord chart song)
          await propagateFormatEdits(songId, rawText);
          return true;
        },
      );
    } catch (e) {
      return false;
    }
  }
}
