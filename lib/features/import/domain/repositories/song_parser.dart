import 'package:fpdart/fpdart.dart';
import 'package:unisono/features/import/domain/entities/parsed_song.dart';

abstract class SongParser {
  Future<Either<String, ParsedSong>> parse(String content);
}
