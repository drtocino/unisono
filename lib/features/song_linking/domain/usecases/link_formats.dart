import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';
import 'package:unisono/features/song_linking/domain/repositories/linking_repository.dart';

@injectable
class LinkFormats {
  final LinkingRepository repository;

  LinkFormats(this.repository);

  Future<Either<String, Unit>> call(String songId1, String songId2) {
    if (songId1.isEmpty || songId2.isEmpty || songId1 == songId2) {
      return Future.value(const Left('Invalid song IDs'));
    }
    return repository.linkFormats(songId1, songId2);
  }
}
