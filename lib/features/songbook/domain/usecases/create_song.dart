import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';
import '../repositories/song_repository.dart';

@injectable
class CreateSong {
  final SongRepository repository;

  CreateSong(this.repository);

  Future<Either<String, String>> call({
    required String title,
    String? artist,
    required String ownerId,
    required String formatType,
    String? content,
  }) async {
    return repository.createSong(
      title: title,
      artist: artist,
      ownerId: ownerId,
      formatType: formatType,
      content: content,
    );
  }
}
