import 'package:injectable/injectable.dart';
import '../entities/lyric_sheet.dart';
import '../../data/engines/lyric_parser.dart';

@injectable
class ParseLyrics {
  final LyricParser parser;

  ParseLyrics(this.parser);

  LyricSheet call(String input) {
    return parser.parse(input);
  }
}
