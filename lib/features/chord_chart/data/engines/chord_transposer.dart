import 'package:injectable/injectable.dart';

@injectable
class ChordTransposer {
  static const List<String> _notesSharp = ['C', 'C#', 'D', 'D#', 'E', 'F', 'F#', 'G', 'G#', 'A', 'A#', 'B'];
  static const List<String> _notesFlat = ['C', 'Db', 'D', 'Eb', 'E', 'F', 'Gb', 'G', 'Ab', 'A', 'Bb', 'B'];

  String transposeChord(String chord, int steps) {
    if (chord.trim().isEmpty) return chord;
    if (steps == 0) return chord;

    // Handle slash chords like D/F#
    if (chord.contains('/')) {
      final parts = chord.split('/');
      return '${_transposeSingleChord(parts[0], steps)}/${_transposeSingleChord(parts[1], steps)}';
    }

    return _transposeSingleChord(chord, steps);
  }

  String _transposeSingleChord(String chord, int steps) {
    // Find the root note (1 or 2 characters)
    final rootMatch = RegExp(r'^[A-G][b#]?').firstMatch(chord);
    if (rootMatch == null) return chord; // Invalid chord

    final root = rootMatch.group(0)!;
    final suffix = chord.substring(root.length);

    // Determine current index
    int currentIndex = _notesSharp.indexOf(root);
    bool useFlat = false;

    if (currentIndex == -1) {
      currentIndex = _notesFlat.indexOf(root);
      useFlat = true;
    }
    
    if (currentIndex == -1) return chord; // Failsafe

    // Calculate new index
    int newIndex = (currentIndex + steps) % 12;
    if (newIndex < 0) newIndex += 12;

    // We can be smarter about choosing sharp or flat based on key, 
    // but for this simple version we stick to flats if we started with flats or if it's a typical flat key
    final newRoot = useFlat ? _notesFlat[newIndex] : _notesSharp[newIndex];

    return '$newRoot$suffix';
  }
}
