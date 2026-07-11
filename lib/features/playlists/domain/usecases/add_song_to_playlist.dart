import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';
import 'package:unisono/features/playlists/domain/entities/playlist_item.dart';
import 'package:unisono/features/playlists/domain/repositories/playlist_repository.dart';

@injectable
class AddSongToPlaylist {
  final PlaylistRepository repository;

  AddSongToPlaylist(this.repository);

  Future<Either<String, PlaylistItem>> call(String playlistId, String songId) {
    if (playlistId.isEmpty || songId.isEmpty) return Future.value(const Left('Invalid input'));
    return repository.addSongToPlaylist(playlistId, songId);
  }
}
