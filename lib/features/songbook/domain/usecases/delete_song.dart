import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';

import '../repositories/song_repository.dart';

@injectable
class DeleteSong {
  final SongRepository repository;

  DeleteSong(this.repository);

  Future<Either<String, void>> call(String songId) {
    return repository.deleteSong(songId);
  }
}
