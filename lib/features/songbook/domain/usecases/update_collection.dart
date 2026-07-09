import 'package:fpdart/fpdart.dart';
import '../repositories/song_repository.dart';

class UpdateCollection {
  final SongRepository repository;

  UpdateCollection(this.repository);

  Future<Either<String, void>> call({
    required String collectionId,
    required List<String> songIds,
  }) async {
    return repository.updateCollection(
      collectionId: collectionId,
      songIds: songIds,
    );
  }
}
