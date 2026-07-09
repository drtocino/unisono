import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';
import '../entities/song.dart';
import '../repositories/song_repository.dart';

@injectable
class SearchSongs {
  final SongRepository repository;

  SearchSongs(this.repository);

  Future<Either<String, List<Song>>> call(String query) async {
    return repository.searchSongs(query);
  }
}
