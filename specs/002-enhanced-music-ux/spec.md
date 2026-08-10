# Feature Specification: Enhanced Music UX

**Feature Branch**: `002-enhanced-music-ux`

**Created**: 2026-08-10

**Status**: Draft

**Input**: User description: "Music sheet viewer should allow to resize since the verovio package supports several sizes for the same sheet, it should also allow to view it in different sizes on the same screen. Chord charts should also allow to show grades instead of chords. Performance mode sometimes do not allow to exit the mode, fix that to be a button pressed for 3 seconds. Implement a music sheet editor, on music sheet creation it should create an empty file but with a C staff. Menu for creation should have a cards options for the selection of format, and display extra options when one of them is selected. Charts should also be able to view as just lyrics and also as just chords, also its display of chords if misaligned it should be perfect."

## Clarifications

### Session 2026-08-10

- Q: Which editing operations should the sheet music editor include in this version (basic vs advanced scope)? → A: Note/rest entry plus basic editing — pitch, duration, rests, delete, ties, dynamics markings, and barline insertion. Tuplets, grace notes, articulations, multiple voices, and text annotations are out of scope for v1.
- Q: What is the canonical term for chord numeral display (grades, numerals, Nashville Number System)? → A: "Nashville Numbers" is the canonical term. Avoid "grades" (ambiguous with academic scale degrees) and generic "numerals."
- Q: Should zoom level, Nashville Numbers display, and view mode preferences be per-document or global? → A: Per-document. Each song/format remembers its own zoom, display mode, and view mode settings independently.
- Q: How should the creation menu be presented (full-screen page, bottom sheet, or modal dialog)? → A: Bottom sheet that slides up from the bottom, overlaying the current songbook view, dismissible by swipe-down.
- Q: Where should the performance mode exit button be placed? → A: Fixed top-right corner, semi-transparent icon that becomes fully opaque on touch.

## User Scenarios & Testing *(mandatory)*

### User Story 1 — Music Sheet Resizable Viewer (Priority: P1)

A musician viewing sheet music needs to adjust the size of the rendered notation to suit their reading comfort, screen distance, and performance context. The viewer must offer multiple predefined zoom levels and allow the same sheet to be rendered at different sizes simultaneously on the same screen (e.g., a zoomed-in view of the current measure alongside an overview of the full page).

**Why this priority**: Sheet music readability on stage is critical. A musician who cannot see their part clearly will miss notes. This directly supports Constitution Principle III (High-Performance UI Rendering) and Principle IV (Stage Readability).

**Independent Test**: A user can open any sheet music file, adjust the rendering size via a zoom control, and optionally enable a split-view showing two different zoom levels of the same sheet—all offline.

**Acceptance Scenarios**:

1. **Given** a user has opened a sheet music file, **When** they use the zoom control (pinch gesture or toolbar buttons), **Then** the sheet music re-renders at the selected size using the Verovio engine with no loss of notation quality or layout corruption.
2. **Given** a user is viewing sheet music, **When** they select a predefined size option (e.g., Small, Medium, Large, Full Width), **Then** the notation re-renders to fit the selected size category, maintaining correct spacing and proportions.
3. **Given** a user wants to see both a close-up and an overview, **When** they enable split-view mode, **Then** the screen divides into two panes showing the same sheet at two independently adjustable zoom levels, with the zoomed-in pane tracking the current playback/scroll position.
4. **Given** a user has set a preferred zoom level, **When** they navigate away and return to the same sheet, **Then** the previously selected zoom level is restored automatically.
5. **Given** a user is in performance mode with sheet music, **When** they adjust the rendering size, **Then** the change applies instantly with no visible lag or re-layout flicker, maintaining 60fps scrolling.

---

### User Story 2 — Chord Chart Nashville Numbers Display (Priority: P1)

A worship leader or musician wants to see chord charts displayed using Nashville Numbers instead of absolute chord names. This allows the chart to be key-independent, making it easier to transpose on the fly during rehearsal or when a vocalist requests a key change. The user should be able to toggle between chord names and Nashville Numbers on any chord chart.

**Why this priority**: Nashville Numbers are a standard tool in worship and session musician contexts. Supporting them greatly expands the usefulness of chord charts for transposition-heavy workflows and aligns with the existing transposition feature.

**Independent Test**: A user can open any chord chart and toggle between standard chord names (e.g., Am, G, C) and Nashville Numbers (e.g., vi, V, I) based on the song's declared key—all offline.

**Acceptance Scenarios**:

1. **Given** a chord chart has a declared key (e.g., key of C), **When** the user selects "Show as Nashville Numbers," **Then** all chord symbols are converted to their corresponding Nashville Numbers (C→I, Dm→ii, Em→iii, F→IV, G→V, Am→vi, Bdim→vii°) and displayed in place of the original chord names.
2. **Given** a chord chart is displayed in Nashville Numbers mode, **When** the user switches back to "Show as Chords," **Then** all Nashville Numbers revert to the absolute chord names in the current key.
3. **Given** a chord chart contains extended or altered chords (e.g., Cmaj7, G/B, Fsus4), **When** displayed in Nashville Numbers mode, **Then** the extensions and alterations are preserved (e.g., Imaj7, V/vii, IVsus4).
4. **Given** a chord chart has no declared key, **When** the user selects Nashville Numbers display, **Then** the system prompts the user to set a key before converting, and does not display incorrect numbers.
5. **Given** a chord chart is in Nashville Numbers mode and the user transposes to a new key, **When** the transposition is applied, **Then** the Nashville Numbers remain unchanged (since they are key-independent) but switching back to chord name view reflects the new key's chord names.

---

### User Story 3 — Performance Mode Reliable Exit (Priority: P1)

A musician in performance mode sometimes cannot exit the mode due to accidental gesture conflicts or unresponsive exit controls. The exit mechanism must be replaced with a clear, deliberate long-press button that requires 3 seconds of continuous press to exit, preventing accidental exits during performance while guaranteeing the user can always leave the mode.

**Why this priority**: Being stuck in performance mode with no way out is a critical usability failure. The Constitution (Principle IV) requires that exiting performance mode use a deliberate multi-step gesture—a 3-second long-press satisfies this requirement while being reliably accessible.

**Independent Test**: A user enters performance mode and can always exit by pressing and holding the exit button for exactly 3 seconds, with clear visual feedback during the hold.

**Acceptance Scenarios**:

1. **Given** a user is in performance mode, **When** they look for the exit control, **Then** a semi-transparent exit icon is visible in the fixed top-right corner of the screen, becoming fully opaque when touched, and does not interfere with content scrolling or reading.
2. **Given** a user presses and holds the exit button, **When** they have held it for 3 continuous seconds, **Then** performance mode exits and the user returns to the editing/browsing view.
3. **Given** a user presses and holds the exit button, **When** a circular progress indicator fills over the 3-second duration, **Then** the user has clear visual feedback of how long they must continue holding.
4. **Given** a user presses the exit button but releases before 3 seconds, **When** they lift their finger, **Then** the progress resets and performance mode remains active—no partial exit occurs.
5. **Given** a user is in performance mode on any format (sheet music, chord chart, lyrics), **When** they use the 3-second long-press exit, **Then** the behavior is identical across all format types with no format-specific exit bugs.

---

### User Story 4 — Music Sheet Editor with Default C Staff (Priority: P2)

A musician wants to create new sheet music directly within the app rather than only importing files. When creating a new sheet music entry, the editor should generate an empty MusicXML document pre-configured with a treble clef C major staff (no key signature accidentals, 4/4 time), ready for the musician to begin notating. The editor provides note and rest entry with basic editing operations: pitch selection, duration selection, rest placement, note deletion, ties between notes, dynamics markings, and barline insertion. Advanced features (tuplets, grace notes, articulations, multiple voices per staff, text annotations) are out of scope for this version.

**Why this priority**: The ability to create sheet music in-app completes the content creation story. Currently, users can only import sheet music files—this feature turns the viewer into a full editor, paralleling the chord chart and lyric editors.

**Independent Test**: A user can create a new sheet music entry, see an empty C major staff rendered, add notes to it, save, and reopen it with all content preserved—all offline.

**Acceptance Scenarios**:

1. **Given** a user selects "Create New Sheet Music" from the creation menu, **When** the editor opens, **Then** an empty staff is displayed with treble clef, C major key signature (no sharps/flats), and 4/4 time signature, with at least 4 empty measures visible.
2. **Given** a user is in the sheet music editor, **When** they tap on a measure position, **Then** they can select a note duration and pitch to place a note on the staff, and the notation renders immediately via the Verovio engine.
3. **Given** a user has added notes to the sheet, **When** they save and close the editor, **Then** the content is persisted as valid MusicXML and reopening the entry displays all notes exactly as entered.
4. **Given** a user wants to change the initial key or time signature, **When** they access the staff settings, **Then** they can modify the key signature, time signature, and clef, and existing notes are adjusted accordingly.
5. **Given** a user creates a new sheet music entry with no internet connection, **When** they later regain connectivity, **Then** the sheet music syncs to the cloud with no data loss or format corruption.

---

### User Story 5 — Card-Based Creation Menu (Priority: P2)

When a user wants to create a new song, the creation menu should appear as a bottom sheet that slides up from the current songbook view. It presents format options (Chord Chart, Lyrics, Sheet Music) as visually distinct cards. Selecting a card reveals additional format-specific options (e.g., key, time signature, template selection) within the bottom sheet before the user proceeds to the editor. The bottom sheet is dismissible by swiping down.

**Why this priority**: The creation flow is a first-impression moment for new users. A well-designed card-based menu with contextual options reduces friction, communicates available formats clearly, and guides users to provide relevant metadata upfront.

**Independent Test**: A user can tap "Create Song," see three format cards, select one, fill in any revealed options, and proceed to the appropriate editor—all offline.

**Acceptance Scenarios**:

1. **Given** a user taps "Add Song" or the creation action, **When** the creation bottom sheet appears, **Then** three visually distinct cards are displayed for "Chord Chart," "Lyrics," and "Sheet Music," each with an icon and brief description, overlaying the current songbook view.
2. **Given** a user selects the "Chord Chart" card, **When** the card is selected, **Then** additional options appear below or within the card: song title (required), artist (optional), key (optional dropdown), and tempo (optional).
3. **Given** a user selects the "Lyrics" card, **When** the card is selected, **Then** additional options appear: song title (required), artist (optional), and an option to start from a template or blank.
4. **Given** a user selects the "Sheet Music" card, **When** the card is selected, **Then** additional options appear: song title (required), artist (optional), key signature (default C major), time signature (default 4/4), and clef selection (default treble).
5. **Given** a user fills in the required fields and taps "Create," **When** the creation completes, **Then** the appropriate editor opens with the provided metadata pre-populated and the user can begin editing immediately.
6. **Given** a user selects a card but then wants to choose a different format, **When** they tap a different card, **Then** the selection switches smoothly, the previous card's options collapse, and the new card's options expand.

---

### User Story 6 — Chord Chart View Modes and Alignment Fix (Priority: P1)

A musician viewing a chord chart needs the ability to switch between three distinct view modes: (1) full chord chart (chords + lyrics, the current default), (2) lyrics-only (chords hidden), and (3) chords-only (lyrics hidden). Additionally, chord symbols that are currently misaligned relative to their target lyric syllables must be corrected so that every chord sits precisely above the syllable it belongs to, with pixel-perfect alignment regardless of font size or screen width.

**Why this priority**: Misaligned chords directly impair a musician's ability to play correctly during a performance—this is a bug fix that affects core functionality. The view mode options serve distinct use cases: vocalists need lyrics-only; instrumentalists may want chords-only for quick reference.

**Independent Test**: A user can open any chord chart, toggle between all three view modes, and verify that in the full view, every chord symbol is precisely aligned above its target syllable at any font size—all offline.

**Acceptance Scenarios**:

1. **Given** a user is viewing a chord chart in full mode (chords + lyrics), **When** they select "Lyrics Only" from the view mode selector, **Then** all chord symbols are hidden and only lyrics with section labels remain visible, reflowing to use the available space.
2. **Given** a user is viewing a chord chart, **When** they select "Chords Only," **Then** all lyrics are hidden and only chord symbols with section labels and timing/spacing indicators remain visible, maintaining the song's rhythmic structure.
3. **Given** a user switches between view modes, **When** they return to the full chord + lyrics view, **Then** the display is identical to before the mode switch with no layout artifacts or state loss.
4. **Given** a chord chart has chords placed above specific syllables, **When** the chart is rendered at any font size (12pt through 72pt), **Then** each chord symbol's horizontal center is aligned directly above the first character of its target syllable, with no drift or misalignment.
5. **Given** a chord chart is displayed on a narrow screen (phone in portrait mode), **When** lyrics wrap to the next line, **Then** chords associated with wrapped words move with their syllables and remain correctly aligned on the new line.
6. **Given** a user is in performance mode viewing a chord chart, **When** they toggle between view modes, **Then** the switch is instantaneous with no flicker, and the current scroll position is preserved.

---

### Edge Cases

- What happens when a user attempts to show Nashville Numbers on a chord chart with non-standard or ambiguous chords (e.g., polychords, slash chords with non-diatonic bass notes)? → The system displays the best approximation with the slash bass note shown as a separate number (e.g., V/3) and flags truly unresolvable chords with a visual indicator.
- How does the system handle sheet music zoom at extreme levels (e.g., 10% or 500%)? → Zoom is clamped to a reasonable range (25%–400%) with the UI disabling further zoom beyond bounds.
- What happens if the 3-second exit press timer is interrupted by a system event (incoming call, notification overlay)? → The timer resets on any interruption; the user must restart the 3-second hold.
- What happens when a user tries to create sheet music but the Verovio engine fails to initialize? → The system shows a clear error message and offers to create the entry as a placeholder that will render once the engine is available.
- How does chord alignment handle monospaced vs. proportional fonts? → The alignment system measures actual glyph widths at render time rather than assuming character widths, ensuring correctness with any font.
- What happens when a user in chords-only mode encounters a section with no chords (e.g., a spoken word interlude)? → The section label is still displayed with a "(no chords)" indicator to maintain song structure awareness.

## Requirements *(mandatory)*

### Functional Requirements

- **FR-001**: System MUST render sheet music at multiple predefined zoom levels (Small, Medium, Large, Full Width) using the Verovio rendering engine with no quality degradation.
- **FR-002**: System MUST support pinch-to-zoom and toolbar button zoom controls for sheet music, clamped between 25% and 400%.
- **FR-003**: System MUST provide a split-view mode for sheet music that displays two independently zoomable panes of the same document.
- **FR-004**: System MUST convert chord symbols to Nashville Numbers based on the song's declared key, preserving chord extensions and alterations.
- **FR-005**: System MUST allow toggling between chord name display and Nashville Numbers display on any chord chart.
- **FR-006**: System MUST prompt the user to set a key before allowing Nashville Numbers display on a chart with no declared key.
- **FR-007**: System MUST provide a performance mode exit mechanism via a single button requiring exactly 3 seconds of continuous press.
- **FR-008**: System MUST display a circular progress indicator during the exit button hold that fills over the 3-second duration.
- **FR-009**: System MUST reset the exit progress if the user releases before 3 seconds, keeping performance mode active.
- **FR-010**: System MUST position the exit button in the fixed top-right corner of the screen during performance mode, rendered as a semi-transparent icon that becomes fully opaque on touch, always visible and functional across all format types.
- **FR-011**: System MUST generate a valid MusicXML document with a treble clef, C major key signature, 4/4 time signature, and 4 empty measures when creating new sheet music.
- **FR-012**: System MUST provide a notation editor supporting: note entry (selectable pitch and duration), rest placement, note deletion, ties between adjacent notes, dynamics markings (pp, p, mp, mf, f, ff), and barline insertion. Tuplets, grace notes, articulations, multiple voices per staff, and text annotations are explicitly out of scope for v1.
- **FR-013**: System MUST persist sheet music content as valid MusicXML and render it correctly via the Verovio engine.
- **FR-014**: System MUST present format selection as visually distinct cards (Chord Chart, Lyrics, Sheet Music) in a bottom sheet that slides up from the current view, dismissible by swipe-down.
- **FR-015**: System MUST reveal format-specific metadata fields (key, time signature, clef, tempo, template) when a creation card is selected.
- **FR-016**: System MUST support three view modes for chord charts: Full (chords + lyrics), Lyrics Only, and Chords Only.
- **FR-017**: System MUST align each chord symbol's horizontal position precisely above the first character of its target syllable at any font size.
- **FR-018**: System MUST maintain correct chord-syllable alignment when lyrics wrap to new lines on narrow screens.
- **FR-019**: System MUST preserve scroll position when switching between chord chart view modes.
- **FR-020**: System MUST allow view mode toggling in both editing and performance contexts.
- **FR-021**: System MUST persist zoom level, Nashville Numbers display preference, and view mode preference per-document (keyed by song format ID) so each song remembers its own settings across sessions.

### Key Entities *(include if feature involves data)*

- **Sheet Music Rendering Configuration**: Represents a user's zoom preferences and split-view state for a specific sheet music document. Persisted per-document. Attributes include zoom level, split-view enabled flag, and pane-specific zoom levels. Keyed by song format ID.
- **Chord Display Mode**: A per-document rendering preference indicating whether to display absolute chord names or Nashville Numbers for a specific chord chart. Persisted per song format. Stored as a view-layer preference, not modifying the underlying chord data.
- **Music Sheet Document**: A MusicXML document representing a piece of sheet music. Created with default C major configuration or imported from external files. Supports editing operations that modify the XML structure.
- **Creation Menu Selection State**: Transient UI state tracking which format card is selected and the current values of format-specific metadata fields.
- **Chord Chart View Mode**: A per-document enumeration (Full, LyricsOnly, ChordsOnly) controlling which elements of a chord chart are rendered. Persisted per song format. Applied at the view layer without modifying stored data.

## Success Criteria *(mandatory)*

### Measurable Outcomes

- **SC-001**: Users can adjust sheet music rendering size within 1 second and the notation re-renders without any frame drops below 60fps.
- **SC-002**: 100% of chord symbols in a chart are correctly converted to Nashville Numbers when a key is declared, with zero conversion errors for standard diatonic and common extended chords.
- **SC-003**: Users can exit performance mode within 4 seconds (3-second hold + 1 second transition) on every attempt, with a 100% success rate—zero instances of being stuck.
- **SC-004**: New sheet music creation produces a valid, renderable document in under 2 seconds, ready for immediate editing.
- **SC-005**: Users can select a format and begin creating a song within 3 taps from the songbook view.
- **SC-006**: Chord-syllable alignment accuracy is within 2 pixels of the target position across all supported font sizes (12pt–72pt) and screen widths.
- **SC-007**: View mode switching (Full / Lyrics Only / Chords Only) completes in under 200ms with no visible layout flicker.
- **SC-008**: All six features function fully in offline mode with zero dependency on network connectivity.

## Assumptions

- The existing Verovio Flutter integration supports dynamic resizing and re-rendering at different scale factors without requiring a full engine restart.
- The current chord chart data model stores chord-to-syllable position mappings that can be used to compute precise alignment at render time.
- Nashville Numbers conversion covers standard Western harmony (major/minor diatonic chords plus common extensions). Exotic or microtonal tuning systems are out of scope.
- The MusicXML editor provides basic note entry (pitch, duration, rest) but does not attempt to replicate a full professional notation editor (e.g., no MIDI input, no real-time audio playback of entered notes in v1).
- The existing creation flow (currently a simple form or dialog) can be replaced with the card-based menu without breaking existing data flows or navigation.
- Performance mode already has some form of exit mechanism; this feature replaces it entirely with the 3-second long-press approach rather than adding an alternative alongside the existing one.
