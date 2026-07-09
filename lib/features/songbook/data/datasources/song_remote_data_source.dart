import 'package:injectable/injectable.dart';
import '../../domain/entities/song.dart';

abstract class SongRemoteDataSource {
  Future<void> createSong(Song song);
}

@LazySingleton(as: SongRemoteDataSource)
class SongRemoteDataSourceImpl implements SongRemoteDataSource {
  Future<void> createSong(Song song) async {
    // Implementation details
  }
}
