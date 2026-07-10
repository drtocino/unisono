import 'package:unisono/features/chord_chart/domain/entities/chord_chart.dart';
import 'package:injectable/injectable.dart';

@injectable
class ChordMarkParser {
  final RegExp _headerRegex = RegExp(r'^#\s*(.+)$');
  final RegExp _chordRegex = RegExp(r'^[A-G][b#]?(m|min|maj|M|dim|aug|sus[24]|\d|/)*$');

  ChordChart parse(String input) {
    final lines = input.split('\n');
    final sections = <Section>[];
    
    String? currentTitle;
    List<ChordLine> currentLines = [];
    
    Map<int, String>? pendingChords; // index -> chord

    for (var i = 0; i < lines.length; i++) {
      final line = lines[i];
      if (line.trim().isEmpty) continue;

      final headerMatch = _headerRegex.firstMatch(line);
      if (headerMatch != null) {
        if (currentLines.isNotEmpty || currentTitle != null) {
          sections.add(Section(title: currentTitle, lines: currentLines));
          currentLines = [];
        }
        currentTitle = headerMatch.group(1)?.trim();
        pendingChords = null;
        continue;
      }

      if (_isChordLine(line)) {
        if (pendingChords != null) {
          // We already had pending chords without lyrics, push them as a line with empty lyrics
          currentLines.add(ChordLine(
            lyrics: '',
            chords: _extractChords(pendingChords),
          ));
        }
        pendingChords = _parseChordLine(line);
      } else {
        // It's a lyric line
        currentLines.add(ChordLine(
          lyrics: line,
          chords: pendingChords != null ? _extractChords(pendingChords) : [],
        ));
        pendingChords = null;
      }
    }

    if (pendingChords != null) {
      currentLines.add(ChordLine(
        lyrics: '',
        chords: _extractChords(pendingChords),
      ));
    }

    if (currentLines.isNotEmpty || currentTitle != null) {
      sections.add(Section(title: currentTitle, lines: currentLines));
    }

    return ChordChart(sections: sections);
  }

  bool _isChordLine(String line) {
    if (line.trim().isEmpty) return false;
    final words = line.split(RegExp(r'\s+')).where((s) => s.isNotEmpty).toList();
    for (final word in words) {
      if (!_chordRegex.hasMatch(word)) return false;
    }
    return true;
  }

  Map<int, String> _parseChordLine(String line) {
    final map = <int, String>{};
    final regex = RegExp(r'\S+');
    final matches = regex.allMatches(line);
    for (final match in matches) {
      map[match.start] = match.group(0)!;
    }
    return map;
  }

  List<ChordPosition> _extractChords(Map<int, String> map) {
    final positions = <ChordPosition>[];
    final keys = map.keys.toList()..sort();
    for (final key in keys) {
      positions.add(ChordPosition(chord: map[key]!, position: key));
    }
    return positions;
  }
}
