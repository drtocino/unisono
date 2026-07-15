import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';
import 'package:unisono/features/song_linking/domain/repositories/linking_repository.dart';

@injectable
class PropagateFormatEdits {
  final LinkingRepository repository;

  PropagateFormatEdits(this.repository);

  Future<Either<String, Unit>> call(String sourceSongId, String newLyrics) {
    if (sourceSongId.isEmpty) {
      return Future.value(const Left('Invalid source song ID'));
    }
    return repository.propagateFormatEdits(sourceSongId, newLyrics);
  }
}
