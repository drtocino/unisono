import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';
import 'package:unisono/features/song_linking/data/datasources/linking_local_data_source.dart';
import 'package:unisono/features/song_linking/domain/repositories/linking_repository.dart';

@LazySingleton(as: LinkingRepository)
class LinkingRepositoryImpl implements LinkingRepository {
  final LinkingLocalDataSource localDataSource;

  LinkingRepositoryImpl(this.localDataSource);

  @override
  Future<Either<String, Unit>> linkFormats(String songId1, String songId2) async {
    try {
      await localDataSource.linkFormats(songId1, songId2);
      return const Right(unit);
    } catch (e) {
      return Left('Failed to link formats: ${e.toString()}');
    }
  }

  @override
  Future<Either<String, Unit>> propagateFormatEdits(String sourceSongId, String newLyrics) async {
    try {
      await localDataSource.propagateLyrics(sourceSongId, newLyrics);
      return const Right(unit);
    } catch (e) {
      return Left('Failed to propagate lyrics: ${e.toString()}');
    }
  }
}
