import 'package:injectable/injectable.dart';
import 'package:unisono/features/songbook/domain/repositories/song_repository.dart';

@injectable
class SaveChart {
  final SongRepository repository;

  SaveChart(this.repository);

  Future<bool> call(String songId, String rawText) async {
    try {
      final result = await repository.updateSongFormat(
        songId: songId,
        formatType: 'chord_chart',
        content: rawText,
      );

      return result.isRight();
    } catch (e) {
      return false;
    }
  }
}
