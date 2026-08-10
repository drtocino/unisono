# Quickstart Validation Guide: Enhanced Music UX

## Prerequisites
- A physical Android device or iOS simulator (since performance rendering relies on actual device framing and gestures).
- Local SQLite database initialized.

## Validation Scenarios

### Scenario 1: Sheet Music Zoom & Split View
1. Navigate to "Songbook" -> Select any sheet music format song.
2. Ensure you see the `flutter_notemus` renderer displaying the sheet.
3. Pinch to zoom on the sheet music. It should scale smoothly without dropping below 60fps.
4. Tap the "Split View" button in the toolbar. The screen should divide into two panes, each independently zoomable.

### Scenario 2: Nashville Numbers Toggle
1. Open a chord chart that has a declared key (e.g. Key of C).
2. Tap the "View Settings" icon.
3. Toggle "Nashville Numbers".
4. All chords (e.g. C, F, G) should instantly convert to numerals (I, IV, V).
5. Switch the key of the song (transposition). The numerals should remain unchanged.
6. Toggle back to "Chords". The absolute chords in the new key should be displayed.

### Scenario 3: Performance Mode Exit
1. Enter Performance Mode from any format.
2. Tap the top-right corner where the semi-transparent exit button resides.
3. Hold it down. A progress circle will begin filling.
4. Release before 3 seconds - you should remain in performance mode.
5. Press and hold for a full 3 seconds. The mode should exit gracefully back to the editor view.

### Scenario 4: Card-Based Creation & Sheet Editor Default C Staff
1. Go to "Songbook" and tap the "Add Song" FAB.
2. A bottom sheet should slide up presenting three distinct cards: Chord Chart, Lyrics, Sheet Music.
3. Select "Sheet Music".
4. The card expands to show Title, Artist, Key (default C), Time Sig (default 4/4), Clef (default Treble).
5. Enter a title and tap "Create".
6. The `flutter_notemus` editor should open, displaying a blank 4-measure staff with a C Major key signature and 4/4 time signature.
7. Tap the staff to insert notes using the toolbar.

### Scenario 5: Chord Chart View Modes & Alignment
1. Open a chord chart with chords and lyrics.
2. Tap "View Settings".
3. Select "Lyrics Only". Chords disappear and lyrics reflow.
4. Select "Chords Only". Lyrics disappear, preserving structural rhythm.
5. Select "Full". Ensure that for any font size you set, the chords are perfectly aligned horizontally above the exact starting character of their corresponding syllable.
