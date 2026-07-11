import 'package:injectable/injectable.dart';
import '../../domain/entities/lyric_sheet.dart';

@injectable
class LyricParser {
  final RegExp _headerRegex = RegExp(r'^#\s*(.+)$');
  final RegExp _repetitionRegex = RegExp(r'\(x(\d+)\)$', caseSensitive: false);

  LyricSheet parse(String input) {
    final lines = input.split('\n');
    final sections = <LyricSection>[];

    String? currentTitle;
    int currentRepetitions = 1;
    List<String> currentLines = [];

    for (var i = 0; i < lines.length; i++) {
      final line = lines[i].trimRight(); // Keep left spaces for indentation if any

      if (line.trim().isEmpty) continue;

      final headerMatch = _headerRegex.firstMatch(line.trim());
      if (headerMatch != null) {
        if (currentLines.isNotEmpty || currentTitle != null) {
          sections.add(LyricSection(
            title: currentTitle,
            repetitions: currentRepetitions,
            lines: currentLines,
          ));
          currentLines = [];
        }
        
        String rawTitle = headerMatch.group(1)!.trim();
        final repMatch = _repetitionRegex.firstMatch(rawTitle);
        
        if (repMatch != null) {
          currentRepetitions = int.tryParse(repMatch.group(1)!) ?? 1;
          rawTitle = rawTitle.substring(0, repMatch.start).trim();
        } else {
          currentRepetitions = 1;
        }
        currentTitle = rawTitle;
      } else {
        currentLines.add(line);
      }
    }

    if (currentLines.isNotEmpty || currentTitle != null) {
      sections.add(LyricSection(
        title: currentTitle,
        repetitions: currentRepetitions,
        lines: currentLines,
      ));
    }

    return LyricSheet(sections: sections);
  }
}
