import 'package:injectable/injectable.dart';
import '../entities/chord_chart.dart';
import '../../data/engines/chord_transposer.dart';

@injectable
class TransposeChart {
  final ChordTransposer transposer;

  TransposeChart(this.transposer);

  ChordChart call(ChordChart chart, int steps) {
    if (steps == 0) return chart;

    final transposedSections = chart.sections.map((section) {
      final transposedLines = section.lines.map((line) {
        final transposedChords = line.chords.map((pos) {
          final newChord = transposer.transposeChord(pos.chord, steps);
          return pos.copyWith(chord: newChord);
        }).toList();

        return line.copyWith(chords: transposedChords);
      }).toList();

      return section.copyWith(lines: transposedLines);
    }).toList();

    return chart.copyWith(sections: transposedSections);
  }
}
