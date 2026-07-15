import 'package:fpdart/fpdart.dart';

abstract class LinkingRepository {
  Future<Either<String, Unit>> linkFormats(String songId1, String songId2);
  Future<Either<String, Unit>> propagateFormatEdits(String sourceSongId, String newLyrics);
}
