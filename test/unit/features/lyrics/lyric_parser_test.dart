import 'package:flutter_test/flutter_test.dart';
import 'package:unisono/features/lyrics/data/engines/lyric_parser.dart';

void main() {
  group('LyricParser', () {
    late LyricParser parser;

    setUp(() {
      parser = LyricParser();
    });

    test('should parse a basic lyric sheet with sections', () {
      final input = '''
# Verse 1
Amazing grace how sweet the sound
That saved a wretch like me

# Chorus
I once was lost but now am found
Was blind but now I see
''';

      final sheet = parser.parse(input);
      expect(sheet.sections.length, 2);
      expect(sheet.sections[0].title, 'Verse 1');
      expect(sheet.sections[0].lines.length, 2);
      expect(sheet.sections[0].lines[0], 'Amazing grace how sweet the sound');
      
      expect(sheet.sections[1].title, 'Chorus');
      expect(sheet.sections[1].lines.length, 2);
    });

    test('should identify repetition markers like (x2)', () {
      final input = '''
# Chorus (x2)
I once was lost but now am found
''';

      final sheet = parser.parse(input);
      expect(sheet.sections.length, 1);
      expect(sheet.sections[0].title, 'Chorus');
      expect(sheet.sections[0].repetitions, 2);
    });

    test('should handle empty lines gracefully', () {
      final input = '''
# Verse 1

Line 1

Line 2

''';

      final sheet = parser.parse(input);
      expect(sheet.sections[0].lines.length, 2);
      expect(sheet.sections[0].lines[0], 'Line 1');
      expect(sheet.sections[0].lines[1], 'Line 2');
    });

    test('should treat lyrics before the first header as an untitled section', () {
      final input = '''
Just some lyrics
# Chorus
Chorus lyrics
''';

      final sheet = parser.parse(input);
      expect(sheet.sections.length, 2);
      expect(sheet.sections[0].title, null);
      expect(sheet.sections[0].lines.length, 1);
      expect(sheet.sections[1].title, 'Chorus');
    });
  });
}
