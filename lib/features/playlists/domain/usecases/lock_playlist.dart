import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';
import 'package:unisono/features/playlists/domain/entities/playlist.dart';
import 'package:unisono/features/playlists/domain/repositories/playlist_repository.dart';

@injectable
class LockPlaylist {
  final PlaylistRepository repository;

  LockPlaylist(this.repository);

  Future<Either<String, Playlist>> call(String playlistId) {
    if (playlistId.isEmpty) return Future.value(const Left('Invalid input'));
    return repository.lockPlaylist(playlistId);
  }
}
