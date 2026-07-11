import 'package:injectable/injectable.dart';
import 'package:unisono/features/songbook/domain/repositories/song_repository.dart';

@injectable
class AutoSaveLyrics {
  final SongRepository repository;

  AutoSaveLyrics(this.repository);

  Future<bool> call(String songId, String rawText) async {
    try {
      // For this phase, we just mock the save. The actual DB update
      // will be wired up in US8 when linking/formats are implemented.
      return true;
    } catch (e) {
      return false;
    }
  }
}
