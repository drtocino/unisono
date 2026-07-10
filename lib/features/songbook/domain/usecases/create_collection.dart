import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';
import '../repositories/song_repository.dart';

@injectable
class CreateCollection {
  final SongRepository repository;

  CreateCollection(this.repository);

  Future<Either<String, String>> call({
    required String name,
    required String ownerId,
  }) async {
    return repository.createCollection(
      name: name,
      ownerId: ownerId,
    );
  }
}
