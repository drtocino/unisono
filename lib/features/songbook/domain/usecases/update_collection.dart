import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';
import '../repositories/song_repository.dart';

@injectable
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
