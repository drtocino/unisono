# Phase 0: Research & Architecture

## flutter_notemus Integration
**Decision**: Use `flutter_notemus` for both rendering and editing of sheet music instead of Verovio, as it provides a native Flutter approach and is suited for modeling sheet music. 
**Rationale**: `flutter_notemus` supports standard music notation layout (SMuFL) and the MEI v5 data model. This provides the semantic data model needed for an editor (unlike an SVG/Canvas based renderer which is purely visual). It is natively built for Flutter, aligning with the High-Performance UI principle better than a WebView/JS based bridge for Verovio.
**Alternatives considered**: Using `verovio` through a webview (previous approach).

## Sheet Music Editing Scope (flutter_notemus)
**Decision**: The editor will maintain an in-memory MEI or intermediate data model representation of the score which `flutter_notemus` will render. Tap events on the staff will map to temporal positions to insert notes/rests.
**Rationale**: Basic notation (pitch, duration, ties, dynamics) can be modeled using MEI structures. The UI will provide a toolbar for selecting the active tool (note duration, rest, tie, dynamic).
**Alternatives considered**: Full MusicXML parsing, but MEI/flutter_notemus structures are more native to the package. We will handle export/import to MusicXML if required, or store natively in a format the package likes.

## Chord Alignment
**Decision**: Use Flutter's `TextPainter` to pre-calculate syllable widths and perfectly align the center of the chord text over the center/start of the target syllable.
**Rationale**: This prevents wrapping issues and ensures 60fps performance without expensive layout passes.
**Alternatives considered**: HTML/CSS based layout in a webview, which is too heavy.

## Nashville Numbers Conversion
**Decision**: Implement a pure Dart utility that parses chords (e.g., `Cmaj7`) relative to a key (e.g., `C`) into degrees (e.g., `Imaj7`).
**Rationale**: Can run synchronously and efficiently.

## Preference Persistence
**Decision**: Extend the `unisono_database.dart` with a new `SongPreferences` table mapping `song_id` and `format_type` to a JSON blob of preferences (zoom level, view mode, nashville toggle).
**Rationale**: Supports per-document settings while keeping the core `SongFormats` table clean.
