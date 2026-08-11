# Tasks: Enhanced Music UX

**Input**: Design documents from `/specs/002-enhanced-music-ux/`

**Prerequisites**: plan.md (required), spec.md (required for user stories), research.md, data-model.md, quickstart.md

**Organization**: Tasks are grouped by user story to enable independent implementation and testing of each story.

## Format: `[ID] [P?] [Story] Description`

- **[P]**: Can run in parallel (different files, no dependencies)
- **[Story]**: Which user story this task belongs to (e.g., US1, US2, US3)
- Include exact file paths in descriptions

## Path Conventions
Based on plan.md structure: `lib/features/` and `lib/core/`

---

## Phase 1: Setup (Shared Infrastructure)

**Purpose**: Project initialization and basic structure

- [x] T001 Add `flutter_notemus` dependency to `pubspec.yaml`

---

## Phase 2: Foundational (Blocking Prerequisites)

**Purpose**: Core infrastructure that MUST be complete before ANY user story can be implemented

**⚠️ CRITICAL**: No user story work can begin until this phase is complete

- [x] T002 Update database schema to add `SongPreferences` table in `lib/core/storage/unisono_database.dart`
- [x] T003 Implement `SongPreferences` data access object/methods in `lib/core/storage/unisono_database.dart`

**Checkpoint**: Foundation ready - user story implementation can now begin in parallel

---

## Phase 3: User Story 1 - Music Sheet Resizable Viewer (Priority: P1) 🎯 MVP

**Goal**: Allow resizing and split-view rendering of sheet music using flutter_notemus.

**Independent Test**: Users can adjust sheet music rendering size within 1 second and optionally enable a split-view without frame drops.

### Implementation for User Story 1

- [x] T004 [P] [US1] Create `SheetMusicViewerState` model and Riverpod/Bloc provider in `lib/features/sheet_music/presentation/sheet_viewer_state.dart`
- [x] T005 [P] [US1] Create `flutter_notemus` integration wrapper widget in `lib/features/sheet_music/presentation/widgets/notemus_viewer.dart`
- [x] T006 [US1] Implement zoom controls and split-view UI in `lib/features/sheet_music/presentation/sheet_viewer.dart`
- [x] T007 [US1] Integrate `SongPreferences` load/save for zoom and split-view in `lib/features/sheet_music/presentation/sheet_viewer.dart`

**Checkpoint**: At this point, User Story 1 should be fully functional and testable independently

---

## Phase 4: User Story 2 - Chord Chart Nashville Numbers Display (Priority: P1)

**Goal**: Convert chord symbols to Nashville Numbers based on declared key.

**Independent Test**: User can open a chord chart and toggle between absolute chords and Nashville Numbers without affecting transposition state.

### Implementation for User Story 2

- [x] T008 [P] [US2] Implement pure Dart `NashvilleConverter` utility in `lib/features/chord_charts/domain/nashville_converter.dart`
- [x] T009 [P] [US2] Add Nashville state property to `ChordChartViewerState` in `lib/features/chord_charts/presentation/chord_chart_state.dart`
- [x] T010 [US2] Update chord rendering logic to use `NashvilleConverter` in `lib/features/chord_charts/presentation/chord_chart_viewer.dart`
- [x] T011 [US2] Add toggle button to UI and integrate `SongPreferences` for persistence in `lib/features/chord_charts/presentation/chord_chart_viewer.dart`

**Checkpoint**: User Stories 1 and 2 work independently

---

## Phase 5: User Story 3 - Performance Mode Reliable Exit (Priority: P1)

**Goal**: Prevent accidental exits with a 3-second long press exit mechanism.

**Independent Test**: User can exit performance mode from any format by holding a top-right icon for 3 seconds.

### Implementation for User Story 3

- [x] T012 [P] [US3] Create `PerformanceExitButton` widget with long-press gesture and circular progress in `lib/core/widgets/performance_exit_button.dart`
- [x] T013 [US3] Integrate `PerformanceExitButton` into `SheetViewer` performance mode in `lib/features/sheet_music/presentation/sheet_viewer.dart`
- [x] T014 [US3] Integrate `PerformanceExitButton` into `ChordChartViewer` performance mode in `lib/features/chord_charts/presentation/chord_chart_viewer.dart`

**Checkpoint**: All P1 user stories should now be independently functional

---

## Phase 6: User Story 6 - Chord Chart View Modes and Alignment Fix (Priority: P1)

**Goal**: Support Full, Lyrics Only, Chords Only view modes with perfect chord-to-syllable alignment.

**Independent Test**: Chords align precisely over the target syllable characters at any font size, and toggling view modes is instant.

### Implementation for User Story 6

- [x] T015 [P] [US6] Create `ChordAlignmentRenderer` using `TextPainter` in `lib/features/chord_charts/presentation/chord_alignment_renderer.dart`
- [x] T016 [US6] Integrate `ChordAlignmentRenderer` into `ChordChartViewer` replacing old layout logic in `lib/features/chord_charts/presentation/chord_chart_viewer.dart`
- [x] T017 [US6] Implement UI toggles for view modes (Full, Lyrics, Chords) and `SongPreferences` logic in `lib/features/chord_charts/presentation/chord_chart_viewer.dart`

**Checkpoint**: Chord charts are now fully visually enhanced.

---

## Phase 7: User Story 4 - Music Sheet Editor with Default C Staff (Priority: P2)

**Goal**: In-app sheet music creation and basic editing.

**Independent Test**: User creates a sheet music document, edits notes/rests on a C Staff, and it persists.

### Implementation for User Story 4

- [x] T018 [P] [US4] Implement default empty C-Staff MEI/XML generator utility in `lib/features/sheet_music/domain/mei_generator.dart`
- [x] T019 [US4] Create `SheetEditor` UI with toolbar (pitch, duration, rest, tie, dynamics) in `lib/features/sheet_music/presentation/sheet_editor.dart`
- [x] T020 [US4] Hook `SheetEditor` tap events to `flutter_notemus` to mutate MEI data in `lib/features/sheet_music/presentation/sheet_editor.dart`
- [x] T021 [US4] Integrate persistence to save modified MEI back to `SongFormats` table in `lib/features/sheet_music/presentation/sheet_editor.dart`

---

## Phase 8: User Story 5 - Card-Based Creation Menu (Priority: P2)

**Goal**: Improve creation flow with a contextual bottom sheet.

**Independent Test**: Adding a song opens a bottom sheet with 3 format cards, which expand into specific settings fields.

### Implementation for User Story 5

- [x] T022 [US5] Redesign `CreateSongPage` to show a BottomSheet format selection menu in `lib/features/songbook/presentation/pages/create_song_page.dart`
- [x] T023 [US5] Implement `FormatSelectionCards` widget for Lyrics, Chord Chart, and Sheet Music in `lib/features/songbook/presentation/widgets/format_selection_cards.dart`
- [x] T024 [US5] Dynamically render format-specific extra configuration options based on selection in `lib/features/songbook/presentation/pages/create_song_page.dart` (or wherever FAB lives)
- [ ] T025 [US5] Hook bottom sheet submission to create correct document and route to the appropriate editor (e.g. `SheetEditor` for US4).

---

## Phase 9: Polish & Cross-Cutting Concerns

**Purpose**: Improvements that affect multiple user stories

- [x] T026 [P] Run quickstart.md validation tests manually on a device/simulator
- [x] T027 Code cleanup and remove unused Verovio webview components
- [x] T028 Audit 60fps performance on scroll and zoom

---

## Dependencies & Execution Order

### Phase Dependencies

- **Setup (Phase 1)**: No dependencies - can start immediately
- **Foundational (Phase 2)**: Depends on Setup completion - BLOCKS all user stories
- **User Stories (Phase 3-8)**: All depend on Foundational phase completion
  - User stories can then proceed in parallel (if staffed)
  - Or sequentially in priority order (P1 → P2)
- **Polish (Final Phase)**: Depends on all desired user stories being complete

### User Story Dependencies

- **US1, US2, US3, US6 (P1s)**: Can start after Foundational (Phase 2) in parallel.
- **US4, US5 (P2s)**: Can start after Foundational. US5 (Creation Menu) relies somewhat on US4 (Editor) being present to route correctly, but the UI can be built independently.

### Parallel Opportunities

- All Setup/Foundational tasks marked [P] can run in parallel
- Once Foundational phase completes, all P1 user stories can start in parallel
- `flutter_notemus` wrapper (T005) and `NashvilleConverter` (T008) can be developed entirely independently.

---

## Parallel Example: User Story 1 & 2

```bash
# Launch independent P1 components together:
Task: "Create flutter_notemus integration wrapper widget" (US1)
Task: "Implement pure Dart NashvilleConverter utility" (US2)
Task: "Create PerformanceExitButton widget" (US3)
Task: "Create ChordAlignmentRenderer" (US6)
```

---

## Implementation Strategy

### MVP First (User Story 1 Only)

1. Complete Phase 1: Setup
2. Complete Phase 2: Foundational
3. Complete Phase 3: User Story 1 (Sheet Viewer)
4. **STOP and VALIDATE**: Test User Story 1 independently

### Incremental Delivery

1. Complete Setup + Foundational
2. Add US1 → Test independently
3. Add US2 & US6 (Chord improvements) → Test independently
4. Add US3 (Exit Button) → Apply to all formats
5. Add US4 (Sheet Editor)
6. Add US5 (Creation Menu) to tie it all together cleanly.
