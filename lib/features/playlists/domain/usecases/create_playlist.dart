import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';
import 'package:unisono/features/playlists/domain/entities/playlist.dart';
import 'package:unisono/features/playlists/domain/repositories/playlist_repository.dart';

@injectable
class CreatePlaylist {
  final PlaylistRepository repository;

  CreatePlaylist(this.repository);

  Future<Either<String, Playlist>> call(String groupId, String name, {DateTime? serviceDate, String? serviceType}) {
    if (name.trim().isEmpty) return Future.value(const Left('Playlist name cannot be empty'));
    return repository.createPlaylist(groupId, name, serviceDate: serviceDate, serviceType: serviceType);
  }
}
