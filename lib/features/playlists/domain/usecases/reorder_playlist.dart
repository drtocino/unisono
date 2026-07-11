import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';
import 'package:unisono/features/playlists/domain/repositories/playlist_repository.dart';

@injectable
class ReorderPlaylist {
  final PlaylistRepository repository;

  ReorderPlaylist(this.repository);

  Future<Either<String, Unit>> call(String playlistId, List<String> playlistItemIds) {
    if (playlistId.isEmpty || playlistItemIds.isEmpty) return Future.value(const Left('Invalid input'));
    return repository.reorderPlaylist(playlistId, playlistItemIds);
  }
}
