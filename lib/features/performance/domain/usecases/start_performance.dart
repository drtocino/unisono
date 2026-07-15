import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';
import 'package:unisono/features/songbook/domain/entities/song.dart';

@injectable
class StartPerformance {
  Future<Either<String, void>> call(List<Song> setlist) async {
    // In a full implementation, this might acquire Wakelock, initialize 
    // audio/midi connections, and set system volume constraints.
    // For now, we'll just validate the setlist.
    if (setlist.isEmpty) {
      return const Left('Setlist cannot be empty');
    }
    return const Right(null);
  }
}
