import 'package:flutter_test/flutter_test.dart';
import 'package:unisono/features/chord_chart/data/engines/chord_mark_parser.dart';
import 'package:unisono/features/chord_chart/domain/entities/chord_chart.dart';

void main() {
  group('ChordMarkParser', () {
    late ChordMarkParser parser;

    setUp(() {
      parser = ChordMarkParser();
    });

    test('should parse a simple chord and lyric line', () {
      const input = '''
C G
Amazing grace
''';
      final chart = parser.parse(input);

      expect(chart.sections.length, 1);
      final section = chart.sections.first;
      expect(section.lines.length, 1);

      final line = section.lines.first;
      expect(line.lyrics, 'Amazing grace');
      
      expect(line.chords.length, 2);
      expect(line.chords[0].chord, 'C');
      expect(line.chords[0].position, 0); // Above 'A'

      expect(line.chords[1].chord, 'G');
      expect(line.chords[1].position, 2); // 'G' is at index 2 in "C G"
    });

    test('should identify sections by headers', () {
      const input = '''
# Verse 1
C
Hello

# Chorus
G
World
''';
      final chart = parser.parse(input);

      expect(chart.sections.length, 2);
      expect(chart.sections[0].title, 'Verse 1');
      expect(chart.sections[1].title, 'Chorus');
    });

    test('should handle lyrics without chords', () {
      const input = 'Just lyrics here';
      final chart = parser.parse(input);

      expect(chart.sections.length, 1);
      expect(chart.sections.first.lines.first.lyrics, 'Just lyrics here');
      expect(chart.sections.first.lines.first.chords, isEmpty);
    });

    test('should handle chords without lyrics', () {
      const input = 'C G Am F';
      final chart = parser.parse(input);

      expect(chart.sections.length, 1);
      expect(chart.sections.first.lines.first.lyrics, isEmpty);
      expect(chart.sections.first.lines.first.chords.length, 4);
    });
  });
}
