class NashvilleConverter {
  static const List<String> _sharpKeys = ['C', 'C#', 'D', 'D#', 'E', 'F', 'F#', 'G', 'G#', 'A', 'A#', 'B'];
  static const List<String> _flatKeys = ['C', 'Db', 'D', 'Eb', 'E', 'F', 'Gb', 'G', 'Ab', 'A', 'Bb', 'B'];

  static String toNashville(String chord, String songKey) {
    if (songKey.isEmpty || chord.isEmpty) return chord;
    
    // Normalize root note of the chord
    String root = chord;
    String quality = '';
    
    if (chord.length > 1 && (chord[1] == '#' || chord[1] == 'b')) {
      root = chord.substring(0, 2);
      quality = chord.substring(2);
    } else {
      root = chord.substring(0, 1);
      quality = chord.substring(1);
    }

    final isFlatKey = songKey.contains('b') || songKey == 'F';
    final scale = isFlatKey ? _flatKeys : _sharpKeys;
    
    int rootIndex = _getIndex(root);
    int keyIndex = _getIndex(songKey);
    
    if (rootIndex == -1 || keyIndex == -1) return chord;

    // Calculate interval (1 to 7 based on major scale steps)
    // Major scale intervals: 0, 2, 4, 5, 7, 9, 11
    int diff = (rootIndex - keyIndex) % 12;
    if (diff < 0) diff += 12;

    String number;
    switch (diff) {
      case 0: number = '1'; break;
      case 2: number = '2'; break;
      case 4: number = '3'; break;
      case 5: number = '4'; break;
      case 7: number = '5'; break;
      case 9: number = '6'; break;
      case 11: number = '7'; break;
      default: return chord; // Not in diatonic scale, returning original
    }

    return '$number$quality';
  }

  static int _getIndex(String note) {
    String cleanNote = note;
    if (note.length > 1 && (note[1] != '#' && note[1] != 'b')) {
      cleanNote = note.substring(0, 1);
    }

    int index = _sharpKeys.indexOf(cleanNote);
    if (index != -1) return index;
    return _flatKeys.indexOf(cleanNote);
  }
}
