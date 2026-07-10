import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';
import '../repositories/song_repository.dart';
import '../entities/personal_collection.dart';

@injectable
class GetCollections {
  final SongRepository repository;

  GetCollections(this.repository);

  Future<Either<String, List<PersonalCollection>>> call(String userId) async {
    return repository.getCollections(userId);
  }
}
