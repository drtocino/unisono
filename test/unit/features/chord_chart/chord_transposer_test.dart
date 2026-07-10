import 'package:flutter_test/flutter_test.dart';
import 'package:unisono/features/chord_chart/data/engines/chord_transposer.dart';

void main() {
  group('ChordTransposer', () {
    late ChordTransposer transposer;

    setUp(() {
      transposer = ChordTransposer();
    });

    test('should transpose a simple chord up by 2 semitones', () {
      final transposed = transposer.transposeChord('C', 2);
      expect(transposed, 'D');
    });

    test('should transpose a chord down by 2 semitones', () {
      final transposed = transposer.transposeChord('C', -2);
      expect(transposed, 'A#'); // Equivalent to Bb, transposer defaults to sharps
    });

    test('should handle sharp and flat chords', () {
      expect(transposer.transposeChord('C#', 1), 'D');
      expect(transposer.transposeChord('Bb', -1), 'A');
    });

    test('should handle minor chords', () {
      expect(transposer.transposeChord('Cm', 2), 'Dm');
      expect(transposer.transposeChord('F#m', -2), 'Em');
    });

    test('should handle complex chords', () {
      expect(transposer.transposeChord('Cmaj7', 2), 'Dmaj7');
      expect(transposer.transposeChord('G7sus4', -2), 'F7sus4');
      expect(transposer.transposeChord('D/F#', 2), 'E/G#');
    });

    test('should preserve original if invalid chord', () {
      expect(transposer.transposeChord('Invalid', 2), 'Invalid');
    });
  });
}
