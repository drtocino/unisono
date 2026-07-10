import 'package:injectable/injectable.dart';
import '../entities/chord_chart.dart';
import '../../data/engines/chord_mark_parser.dart';

@injectable
class ParseChordMark {
  final ChordMarkParser parser;

  ParseChordMark(this.parser);

  ChordChart call(String input) {
    return parser.parse(input);
  }
}
