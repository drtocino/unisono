# Tasks: Worship Music Toolkit

**Input**: Design documents from `specs/001-worship-music-toolkit/`

**Prerequisites**: [plan.md](plan.md) (required), [spec.md](spec.md) (required), [data-model.md](data-model.md), [contracts/supabase-schema.md](contracts/supabase-schema.md), [contracts/sync-protocol.md](contracts/sync-protocol.md), [research.md](research.md), [quickstart.md](quickstart.md)

**Tests**: Follows Test-Driven Development (TDD) as requested in the implementation plan. Unit and integration tests are specified for each user story and must be implemented to fail before the feature code is written.

---

## Phase 1: Setup (Shared Infrastructure)

**Purpose**: Project initialization, core dependency configuration, and base framework setup.

- [x] T001 Create core directory structure for Clean/Hexagonal architecture under `lib/` and `test/`
- [x] T002 Configure `pubspec.yaml` with core dependencies (drift, sqflite, flutter_bloc, get_it, injectable, verovio_flutter, path_provider, fpdart, dio, supabase_flutter)
- [x] T003 [P] Configure code generation tools and options in `build.yaml`
- [x] T004 [P] Configure strict static analysis and formatting rules in `analysis_options.yaml`
- [x] T005 [P] Implement MuseScore 4-inspired base color scheme and ThemeData in `lib/app/theme/unisono_theme.dart`
- [x] T006 [P] Configure application localization support and define standard strings in `lib/core/l10n/app_en.arb`

---

## Phase 2: Foundational (Blocking Prerequisites)

**Purpose**: Build the database engine, authentication adapter, dependency injection container, and sync engine ports.

**⚠️ CRITICAL**: These components must be complete and tested before any user story implementation begins.

- [x] T007 Implement the core SQLite Drift database schema definition in `lib/core/storage/unisono_database.dart` (tables: users, songs, song_formats, annotations, groups, group_members, playlists, playlist_items, outbox_entries, conflicts, sync_checkpoints)
- [x] T008 [P] Implement base database adapter and transaction helper in `lib/core/storage/database_adapter.dart`
- [x] T009 [P] Create domain authentication failure definitions and AuthPort in `lib/core/auth/ports/auth_port.dart`
- [x] T010 Implement the Supabase authentication adapter in `lib/core/auth/adapters/supabase_auth_adapter.dart`
- [x] T011 Create domain SyncPort interface in `lib/core/sync/ports/sync_port.dart`
- [x] T012 Implement base HLC (Hybrid Logical Clock) generation and ordering logic in `lib/core/sync/models/hlc.dart`
- [x] T013 Create Dependency Injection (DI) Composition Root configuration in `lib/app/injection.dart`
- [x] T014 Implement central application routing and navigation logic in `lib/app/router.dart`

**Checkpoint**: Foundation ready - local-first storage and core adapters are testable.

---

## Phase 3: User Story 1 - Personal Songbook Management (Priority: P1) 🎯 MVP

**Goal**: Enable creation, offline retrieval, and tag-based organization of personal songs in all three formats.

**Independent Test**: VS-01 in `quickstart.md` (airplane mode, cold-start, add song, view song, search song, verify no network hit).

### Tests for User Story 1 (TDD)
- [x] T015 [P] [US1] Implement unit test for CreateSong and SearchSongs use cases in `test/unit/features/songbook/domain/usecases_test.dart`
- [x] T016 [P] [US1] Implement repository implementation contract tests in `test/unit/features/songbook/data/song_repository_impl_test.dart` (mocking the local and remote data sources)
- [x] T017 [US1] Implement integration test validating offline library persistence and query in `test/integration/personal_library_persistence_test.dart`

### Implementation for User Story 1
- [x] T018 [P] [US1] Create Song, SongFormat, and PersonalCollection domain entities in `lib/features/songbook/domain/entities/`
- [x] T019 [P] [US1] Define SongRepository interface in `lib/features/songbook/domain/repositories/song_repository.dart`
- [x] T020 [P] [US1] Implement CreateSong, SearchSongs, and UpdateCollection use cases in `lib/features/songbook/domain/usecases/`
- [x] T021 [US1] Create database DAOs (SongDao, CollectionDao) for local storage operations in `lib/features/songbook/data/datasources/song_local_data_source.dart`
- [x] T022 [US1] Implement SongRepositoryImpl in `lib/features/songbook/data/repositories/song_repository_impl.dart`
- [x] T023 [US1] Implement SongbookBloc and SongbookEvents for library management in `lib/features/songbook/presentation/bloc/songbook_bloc.dart`
- [x] T024 [US1] Design LibraryPage UI with search bar and collection filter chips in `lib/features/songbook/presentation/pages/library_page.dart`
- [x] T025 [US1] Create SongDetailPage UI for viewing personal songs in `lib/features/songbook/presentation/pages/song_detail_page.dart`
- [x] T026 [US1] Integrate SongbookBloc with LibraryPage to display current library state
- [x] T027 [US1] Implement CreateSong flow (UI -> Bloc -> Domain) with offline caching

**Checkpoint**: Personal song creation and retrieval work completely offline.

---

## Phase 4: User Story 2 - Chord Chart Editing (Priority: P1)

**Goal**: Support editing chord charts with syllable anchoring, section boundaries, and instant transposition.

**Independent Test**: VS-02 in `quickstart.md` (load large chord chart, transpose Bb, verify correct enharmonic letters and chord-lyric alignment).

### Tests for User Story 2 (TDD)
- [x] T026 [P] [US2] Implement unit tests for ChordMark parser and AST node alignment in `test/unit/features/chord_chart/chord_mark_parser_test.dart`
- [x] T027 [P] [US2] Implement unit tests for chord parser and transposer in `test/unit/features/chord_chart/chord_transposer_test.dart`
- [x] T028 [US2] Implement Golden tests for chord chart rendering in `test/widget/features/chord_chart/chord_chart_renderer_test.dart`

### Implementation for User Story 2
- [x] T029 [P] [US2] Create ChordChart, ChordPosition, and Section domain entities in `lib/features/chord_chart/domain/entities/`
- [x] T030 [P] [US2] Implement TransposeChart and ParseChordMark use cases in `lib/features/chord_chart/domain/usecases/`
- [x] T031 [US2] Implement ChordMark Dart parsing engine in `lib/features/chord_chart/data/engines/chord_mark_parser.dart`
- [x] T032 [US2] Implement ChordSymbol transposer logic in `lib/features/chord_chart/data/engines/chord_transposer.dart`
- [x] T033 [US2] Build custom interactive editor component with syllable selectors in `lib/features/chord_chart/presentation/widgets/chord_editor.dart`
- [x] T034 [US2] Design custom canvas-based painter to render chord symbols directly aligned over lyric syllables in `lib/features/chord_chart/presentation/widgets/chord_painter.dart`
- [x] T035 [US2] Implement ChordChartBloc to manage editor state and transpositions in `lib/features/chord_chart/presentation/bloc/chord_chart_bloc.dart`
- [x] T036 [US2] Create ChordChartEditorPage UI in `lib/features/chord_chart/presentation/pages/chord_chart_editor_page.dart`

**Checkpoint**: Chord charts can be edited, transposed, and rendered with custom painter offline.

---

## Phase 5: User Story 3 - Lyric Songbook Editing (Priority: P1)

**Goal**: Distraction-free lyrics-only editing with sections, repetition indicators, and background auto-save.

**Independent Test**: Create a lyric songbook, verify auto-save triggers on edits, verify repetition displays, scroll to sections.

### Tests for User Story 3 (TDD)
- [x] T037 [P] [US3] Implement unit tests for lyric parsing and repetition expansion in `test/unit/features/lyrics/lyric_parser_test.dart`
- [x] T038 [US3] Implement integration test validating auto-save triggers and database updates in `test/integration/lyric_auto_save_test.dart`

### Implementation for User Story 3
- [x] T039 [P] [US3] Create LyricSheet domain entity in `lib/features/lyrics/domain/entities/lyric_sheet.dart`
- [x] T040 [P] [US3] Implement ParseLyrics and AutoSaveLyrics use cases in `lib/features/lyrics/domain/usecases/`
- [x] T041 [US3] Implement lyric parser in `lib/features/lyrics/data/engines/lyric_parser.dart`
- [x] T042 [US3] Design editor field with auto-save callback hooks in `lib/features/lyrics/presentation/widgets/lyric_editor_field.dart`
- [x] T043 [US3] Create section navigation overlay widget for rapid jumping in `lib/features/lyrics/presentation/widgets/lyric_section_navigator.dart`
- [x] T044 [US3] Implement LyricBloc to handle document states and timer-based save events in `lib/features/lyrics/presentation/bloc/lyric_bloc.dart`
- [x] T045 [US3] Create LyricEditorPage UI in `lib/features/lyrics/presentation/pages/lyric_editor_page.dart`

**Checkpoint**: Lyrics-only sheets auto-save and can be navigated by section.

---

## Phase 6: User Story 4 - Sheet Music Viewing & Annotation (Priority: P2)

**Goal**: Import sheet music PDFs/images via native picker, display with verovio_flutter Async Service, and support local annotation overlays.

**Independent Test**: Import a MusicXML/MEI score, view with correct pagination, annotate canvas, verify zoom/pan overlays.

### Tests for User Story 4 (TDD)
- [x] T046 [P] [US4] Implement unit tests for Verovio render adapter in `test/unit/features/sheet_music/verovio_adapter_test.dart` (mocking verovio_flutter FFI plugin API)
- [x] T047 [US4] Implement integration tests for importing documents via file pickers in `test/integration/sheet_music_import_test.dart`

### Implementation for User Story 4
- [x] T048 [P] [US4] Create Annotation, AnnotationStroke, and SheetMusic domain entities in `lib/features/sheet_music/domain/entities/`
- [x] T049 [P] [US4] Define SheetMusicRenderPort and AnnotationRepository ports in `lib/features/sheet_music/domain/repositories/`
- [x] T050 [US4] Implement VerovioRenderAdapter using `verovio_flutter` v0.3.1 package in `lib/features/sheet_music/data/engines/verovio_render_adapter.dart`
- [x] T051 [US4] Implement AnnotationRepositoryImpl in `lib/features/sheet_music/data/repositories/annotation_repository_impl.dart`
- [x] T052 [US4] Build sheet music canvas component with gestures (pinch-to-zoom, pan) in `lib/features/sheet_music/presentation/widgets/sheet_music_canvas.dart`
- [x] T053 [US4] Design annotation overlay widget supporting text inputs and freehand sketches in `lib/features/sheet_music/presentation/widgets/annotation_overlay.dart`
- [x] T054 [US4] Implement SheetMusicBloc in `lib/features/sheet_music/presentation/bloc/sheet_music_bloc.dart`
- [x] T055 [US4] Create SheetMusicViewerPage UI in `lib/features/sheet_music/presentation/pages/sheet_music_viewer_page.dart`

**Checkpoint**: Sheet music renders via FFI engine with local personal overlays.

---

## Phase 7: User Story 5 - Group Creation & Member Management (Priority: P2)
## Phase 7: Group Management & Profiles

- [x] `T056`: **Domain logic for Groups.** Define `Group` and `GroupMember` entities and repositories in `lib/features/groups/domain/entities/group.dart`.
- [x] `T057`: **Unit Tests for Groups.** Implement repository tests for role validation and invite code application in `test/unit/features/groups/group_repository_test.dart`.
- [x] `T058`: **Usecase: CreateGroup.** Create use case for generating join codes and creating groups in `lib/features/groups/domain/usecases/create_group.dart`.
- [x] `T059`: **Usecase: JoinGroup.** Create use case for joining groups via invite code in `lib/features/groups/domain/usecases/join_group.dart`.
- [x] `T060`: **Usecase: UpdateMemberRole.** Create use case for updating member roles in `lib/features/groups/domain/usecases/update_member_role.dart`.
- [x] `T061`: **SQLite integration.** Create SQLite tables mappings and local data sources for Groups in `lib/features/groups/data/datasources/group_local_data_source.dart`.
- [x] `T062`: **Repository implementation.** Implement `GroupRepositoryImpl` in `lib/features/groups/data/repositories/group_repository_impl.dart`.
- [x] `T063`: **Bloc for Groups.** Implement `GroupsBloc` in `lib/features/groups/presentation/bloc/groups_bloc.dart`.
- [x] `T064`: **Group UI Dashboard.** Design `GroupDashboardPage` UI showing member rosters and join codes in `lib/features/groups/presentation/pages/group_dashboard_page.dart`.

**Checkpoint**: Groups can be created and membership managed offline (cached).

---

## Phase 8: User Story 6 - Shared Playlist Creation & Arrangement (Priority: P2)

**Goal**: Support creating setlists within a group, ordering songs, and locking/unlocking.

**Independent Test**: VS-04 in `quickstart.md` (create playlist, add songs, drag-and-drop reorder, lock, verify edit blocked).

### Tests for User Story 6 (TDD)
- [x] T065 [P] [US6] Implement unit tests for Playlist and PlaylistItem use cases in `test/unit/features/playlists/playlist_usecases_test.dart`
- [x] T066 [US6] Implement widget test verifying drag-and-drop reordering UI in `test/widget/features/playlists/playlist_reorder_test.dart`

### Implementation for User Story 6
- [x] T067 [P] [US6] Create Playlist and PlaylistItem domain entities in `lib/features/playlists/domain/entities/`
- [x] T068 [P] [US6] Define PlaylistRepository interface in `lib/features/playlists/domain/repositories/playlist_repository.dart`
- [x] T069 [P] [US6] Implement CreatePlaylist, AddSongToPlaylist, ReorderPlaylist, and LockPlaylist use cases in `lib/features/playlists/domain/usecases/`
- [x] T070 [US6] Implement local playlist DAOs in `lib/features/playlists/data/datasources/playlist_local_data_source.dart`
- [x] T071 [US6] Implement PlaylistRepositoryImpl in `lib/features/playlists/data/repositories/playlist_repository_impl.dart`
- [x] T072 [US6] Implement PlaylistsBloc to manage setlist changes and toggle lock status in `lib/features/playlists/presentation/bloc/playlists_bloc.dart`
- [x] T073 [US6] Create PlaylistDetailPage UI with drag-reorderable list and finalized lock toggle in `lib/features/playlists/presentation/pages/playlist_detail_page.dart`

**Checkpoint**: Shared setlists can be created, arranged, and finalized.

---

## Phase 9: User Story 7 - Cloud Synchronization of Shared Content (Priority: P2)

**Goal**: Pull-based metadata and file synchronization via Supabase using Outbox/HLC merge.

**Independent Test**: VS-05 in `quickstart.md` (Test A: auto-merge edits; Test B: trigger conflict resolution UI, pick option).

### Tests for User Story 7 (TDD)
- [x] T074 [P] [US7] Implement property-based tests verifying the Commutative, Associative, and Idempotent properties of the HLC merge algorithm in `test/unit/core/sync/hlc_merge_properties_test.dart`
- [x] T075 [US7] Implement integration test validating complete push/pull pipeline with mock endpoints in `test/integration/sync_pipeline_integration_test.dart`

### Implementation for User Story 7
- [x] T076 [P] [US7] Create OutboxEntry, Conflict, and SyncCheckpoint domain entities in `lib/features/sync/domain/entities/`
- [x] T077 [P] [US7] Define SyncPort interface in `lib/features/sync/domain/repositories/sync_repository.dart`
- [x] T078 [P] [US7] Implement SyncPush, SyncPull, and ResolveConflict use cases in `lib/features/sync/domain/usecases/`
- [x] T079 [US7] Implement Outbox database logger in `lib/core/storage/outbox_logger.dart` to intercept SQLite writes and queue outbox records
- [x] T080 [US7] Implement Supabase REST Sync Adapter in `lib/features/sync/data/repositories/supabase_sync_adapter.dart`
- [x] T081 [US7] Implement central SyncEngine orchestrator coordinating queue flush, checkpoint fetch, and HLC merge logic in `lib/core/sync/engine/sync_engine.dart`
- [x] T082 [US7] Implement SyncStatusBloc tracking sync metrics in `lib/features/sync/presentation/bloc/sync_status_bloc.dart`
- [x] T083 [US7] Create persistent SyncStatusIndicator widget (green/orange/red status dots) in `lib/features/sync/presentation/widgets/sync_status_indicator.dart`
- [x] T084 [US7] Create side-by-side ConflictResolutionSheet UI in `lib/features/sync/presentation/widgets/conflict_resolution_sheet.dart`

**Checkpoint**: Client database synchronizes with Supabase using convergent outbox merges.

---

## Phase 10: User Story 8 - Cross-Format Song Linking (Priority: P3)

**Goal**: Link multiple layouts under a single song metadata header, propagating common lyric modifications.

**Independent Test**: Link chord chart + lyrics, edit lyrics on one, verify update displays automatically on the other.

### Tests for User Story 8 (TDD)
- [x] T085 [P] [US8] Implement unit tests for format linkage and entity relationships in `test/unit/features/song_linking/linking_test.dart`
- [x] T086 [US8] Implement integration tests verifying common lyric edits propagate to linked database records in `test/integration/linked_lyric_sync_test.dart`

### Implementation for User Story 8
- [x] T087 [P] [US8] Define LinkFormats and PropagateFormatEdits use cases in `lib/features/song_linking/domain/usecases/`
- [x] T088 [US8] Implement linked-song lookup and batch modifications in local database DAO in `lib/features/song_linking/data/datasources/linking_local_data_source.dart`
- [x] T089 [US8] Build LinkFormatsDialog UI in `lib/features/song_linking/presentation/widgets/link_formats_dialog.dart`
- [x] T090 [US8] Create multi-format tab-switch widget in `lib/features/song_linking/presentation/widgets/format_tab_switcher.dart`

**Checkpoint**: Linked song formats share common lyric edits and support swift UI toggling.

---

## Phase 11: User Story 9 - Performance Mode Navigation (Priority: P3)

**Goal**: Distraction-free setlist navigation, hardware-feel auto-scroll, Bluetooth pedal integration, and lock-screen guards.

**Independent Test**: VS-03 in `quickstart.md` (Launch performance mode, trigger auto-scroll, verify 60fps, advance via pedal, perform exit lock).

### Tests for User Story 9 (TDD)
- [x] T091 [P] [US9] Implement unit tests for key-event mapping and pedal configuration in `test/unit/features/performance/pedal_input_test.dart`
- [x] T092 [US9] Implement frame-rate constraint integration test (asserting ≤1% frame drops during scroll) in `test/integration/scroll_performance_test.dart`

### Implementation for User Story 9
- [x] T093 [P] [US9] Define StartPerformance, ConfigureAutoScroll, and RegisterPedalInput use cases in `lib/features/performance/domain/usecases/`
- [x] T094 [US9] Implement Bluetooth foot pedal input listener mapping hardware keys (Page Up/Down, Arrow Keys) to actions in `lib/features/performance/data/engines/pedal_input_handler.dart`
- [x] T095 [US9] Build ticker-based auto-scroll engine utilizing Ticker/AnimationController in `lib/features/performance/data/engines/ticker_auto_scroll.dart`
- [x] T096 [US9] Implement PerformanceBloc to handle navigation queue and gestures in `lib/features/performance/presentation/bloc/performance_bloc.dart`
- [x] T097 [US9] Create full-screen OLED-optimized high-contrast dark layout in `lib/features/performance/presentation/pages/performance_page.dart`
- [x] T098 [US9] Implement deliberate multi-step exit gesture listener (long-press + swipe indicator) in `lib/features/performance/presentation/widgets/exit_lock_guard.dart`

**Checkpoint**: Performance mode runs distraction-free at 60fps with external pedal inputs.

---

## Phase 12: Polish & Cross-Cutting Concerns

**Purpose**: Verify application contracts, audit performance profiles, execute golden tests, and validate quickstart scenarios.

- [x] T099 [P] Generate final localization source code assets via `flutter gen-l10n`
- [x] T100 [P] Conduct security audit of token variables in Keystore/Keychain secure buffers
- [x] T101 Verify all schemas, endpoints, and constraints defined in `contracts/supabase-schema.md`
- [x] T102 Run and verify all validation scenarios in `quickstart.md`
- [x] T103 Compile production build testing split-per-abi outputs on release target devices

---

## Dependencies & Execution Order

```mermaid
graph TD
    Phase1[Phase 1: Setup] --> Phase2[Phase 2: Foundational]
    Phase2 --> Phase3[Phase 3: US1 Library P1]
    Phase2 --> Phase4[Phase 4: US2 Chords P1]
    Phase2 --> Phase5[Phase 5: US3 Lyrics P1]
    
    Phase3 --> Phase6[Phase 6: US4 Sheet Music P2]
    Phase3 --> Phase7[Phase 7: US5 Groups P2]
    
    Phase7 --> Phase8[Phase 8: US6 Playlists P2]
    Phase8 --> Phase9[Phase 9: US7 Sync P2]
    
    Phase3 & Phase4 & Phase5 --> Phase10[Phase 10: US8 Link Format P3]
    Phase8 --> Phase11[Phase 11: US9 Performance P3]
    
    Phase6 & Phase9 & Phase10 & Phase11 --> Phase12[Phase 12: Polish]
```

### Phase Dependencies

- **Setup (Phase 1)**: No dependencies - starts immediately.
- **Foundational (Phase 2)**: Depends on Setup completion - BLOCKS all subsequent phases.
- **User Story Phases (Phases 3–11)**:
  - US1 (Library), US2 (Chords), and US3 (Lyrics) are independent P1 priorities and can run in parallel once Foundation is complete.
  - US4 (Sheet Music) and US5 (Groups) depend on US1 (Library) structure.
  - US6 (Playlists) depends on US5 (Groups) container.
  - US7 (Sync) depends on US6 (Playlists) schema and Outbox loggers.
  - US8 (Link Format) depends on US1, US2, and US3 formats being ready.
  - US9 (Performance) depends on US6 (Playlists) navigation flow.
- **Polish (Phase 12)**: Depends on all user stories being ready.

### Parallel Opportunities

- Within each phase, all tasks marked `[P]` have no file overlap or local dependencies and can be worked on concurrently.
- Standardized unit/widget tests (`[P]`) can be written concurrently with model definitions.
- Once Phase 2 is finished, separate developers can work on US1, US2, and US3 in parallel.

---

## Parallel Example: User Story 1

```bash
# Developers can work on unit/integration test code and domain entity layouts concurrently:
Task: "Implement unit test for CreateSong and SearchSongs use cases in test/unit/features/songbook/domain/usecases_test.dart" [P]
Task: "Implement repository implementation contract tests in test/unit/features/songbook/data/song_repository_impl_test.dart" [P]
Task: "Create Song, SongFormat, and PersonalCollection domain entities in lib/features/songbook/domain/entities/" [P]
```

---

## Implementation Strategy

### MVP First (User Story 1 Only)

1. Complete Setup (Phase 1).
2. Complete Foundational (Phase 2 - core DB, DI, Auth).
3. Complete User Story 1 (Phase 3 - Personal Songbook).
4. Run validation scenario `VS-01` in `quickstart.md`. Verify song creation and list retrieval works offline.
5. Release/demo MVP songbook.

### Incremental Delivery

1. Setup + Foundation → base framework verified.
2. User Story 1 → Personal Songbook MVP release.
3. User Story 2 & 3 → Chord chart transposition and lyric editors added.
4. User Story 4 → PDF/image sheet music viewing added (using `verovio_flutter`).
5. User Story 5 & 6 → Group collaboration containers and shared setlist arrangements.
6. User Story 7 → Cloud synchronization and conflict merging.
7. User Story 8 & 9 → Format linking and full OLED performance mode screen.

---

## Phase 13: Convergence

- [x] T104 Add format selection (chord chart, lyrics, sheet music) and initial editor state to CreateSong flow per US1/AC1 (missing)
- [x] T105 Implement Personal Collections UI (chips, organization) in LibraryPage per US1/AC4 (missing)
- [x] T106 Implement local database logic for personal collections in SongRepositoryImpl per US1/AC4 (missing)
- [x] T107 Implement song viewing/rendering capabilities in SongDetailPage per US1/AC2 (partial)


## Phase 14: Convergence

- [x] T108 Implement updateSongFormat in SongRepository and SongLocalDataSource to persist song format content changes per FR-004 (missing)
- [x] T109 Replace mocked AutoSaveLyrics usecase implementation with actual SongRepository.updateSongFormat calls per FR-014 (partial)
- [x] T110 Implement SaveChart usecase and wire it into ChordChartBloc to persist text and transposition changes per FR-002, FR-004 (missing)
- [x] T111 Ensure PropagateFormatEdits is called when saving linked formats (lyrics) so edits propagate to all linked instances per FR-048 (missing)
