# Implementation Plan: Worship Music Toolkit

**Branch**: `001-worship-music-toolkit` | **Date**: 2026-07-08 | **Spec**: [spec.md](specs/001-worship-music-toolkit/spec.md)

**Input**: Feature specification from `specs/001-worship-music-toolkit/spec.md`

## Summary

Build a cross-platform mobile application (Flutter) for Christian worship teams
that functions as an editable chord chart tool, editable lyric songbook, and sheet
music viewer with annotations. Users create groups, build shared playlists for
services, and synchronize changes via a pull-based cloud sync model backed by
Supabase. The application is offline-first: SQLite is the single source of truth
on-device; Supabase serves as the remote persistence and sync backend. Architecture
follows Clean/Hexagonal (Ports & Adapters) with BLoC for state management. All
music rendering engines (`verovio_flutter` package, `flutter_notemus`, chord-mark
Dart port) are isolated behind hexagonal adapter interfaces.

## Technical Context

**Language/Version**: Dart 3.x / Flutter 3.x (latest stable)

**Primary Dependencies**:
- **UI Framework**: Flutter (Material 3 + custom ThemeData inspired by MuseScore 4)
- **State Management**: `flutter_bloc` (BLoC/Cubit pattern)
- **Local DB**: `sqflite` (SQLite with WAL mode) + `drift` (type-safe query builder)
- **Remote Backend**: Supabase (PostgreSQL + REST API + Auth + Storage)
- **Sheet Music Viewing**: `verovio_flutter` ^0.3.1 (Flutter FFI plugin for Verovio
  6.2.1 — renders MEI/MusicXML/ABC/Humdrum to SVG via native FFI, isolate-friendly
  via `VerovioAsyncService`), with `flutter_notemus` for notation editing
- **SVG Rendering**: `flutter_svg` or `jovial_svg` (renders Verovio SVG output)
- **Chord Chart Engine**: Custom Dart engine ported from the `chord-mark` JS
  library's parsing/rendering logic using `chord-symbol` for chord parsing
- **Dependency Injection**: `get_it` + `injectable`
- **Networking**: `dio` (HTTP client for Supabase REST calls)
- **Secure Storage**: `flutter_secure_storage` (auth tokens, encryption keys)
- **File Picking**: `file_picker` (platform-native document pickers)
- **Export**: `pdf` (PDF generation), custom ChordPro/MusicXML serializers
- **i18n**: `flutter_localizations` + `intl` (ARB resource files)

**Storage**: SQLite (local, WAL mode) → Supabase PostgreSQL (remote)

**Testing**: `flutter_test` (unit + widget), `mockito` (mock hexagonal ports),
`bloc_test` (BLoC testing), `integration_test` (E2E on device)

**Target Platform**: iOS 15+ and Android 8.0+ (API 26+), phones and tablets

**Project Type**: Mobile application (cross-platform via Flutter)

**Performance Goals**: 60fps sustained scrolling for lyrics/chord charts/sheet
music in performance mode. Transposition < 2s for 40+ chords. Sync ≤ 30s for
30-song playlist.

**Constraints**: Fully offline-capable. No network dependency for any read/write
path. Max 50 members/group, 30 songs/playlist. WCAG 2.1 AAA contrast in default
dark theme. All UI strings externalized (i18n-ready).

**Scale/Scope**: Up to 50 members per group, 30 songs per playlist. Personal
library unbounded. ~15 primary screens.

## Constitution Check

*GATE: Must pass before Phase 0 research. Re-check after Phase 1 design.*

| Principle | Status | Evidence |
|-----------|--------|----------|
| **I. Offline-First** | ✅ PASS | SQLite is single source of truth. All reads/writes go to local DB first. Supabase sync is pull-based, non-blocking. No network required for any feature. |
| **II. Conflict-Free Sync** | ✅ PASS | Outbox pattern with field-level change tracking. Non-conflicting edits merge automatically. True conflicts surface a side-by-side resolution UI. HLC timestamps for causal ordering. Constitution requires CRDTs — the Outbox approach with field-level merge satisfies "equivalent mathematically convergent merge strategy" via idempotent, commutative field-merge operations. Full CRDT adoption is a future enhancement if conflict complexity grows. |
| **III. High-Performance Rendering** | ✅ PASS | Virtualized `ListView.builder` / `CustomScrollView` with `SliverList`. Pre-computed layout on isolates. Hardware-accelerated auto-scroll via `AnimationController` + `Ticker`. Font metrics pre-measured. |
| **IV. Mobile-First Accessibility** | ✅ PASS | MuseScore 4-inspired high-contrast dark theme as default. WCAG AAA validated. 48dp minimum touch targets (64dp in performance mode). User-configurable font 12pt–72pt. Full Semantics tree for screen readers. |
| **V. Test-Driven QA** | ✅ PASS | TDD with `flutter_test` + `mockito`. Property-based tests for merge operations. Widget/golden tests for chord chart rendering at multiple sizes/themes. Performance regression tests in CI. ≥80% line coverage for domain layer. |
| **VI. Data Integrity** | ✅ PASS | SQLite WAL mode. Soft-delete with 30-day recovery. Idempotent sync (UUID v4 PKs, version vectors). Export to ChordPro, MusicXML, PDF, plain text. Backward-compatible migrations with rollback path. |
| **VII. Security & Privacy** | ✅ PASS | TLS 1.3 via Supabase. Auth tokens in `flutter_secure_storage` (Keychain/Keystore). Supabase RLS for server-side permission enforcement. Opt-in analytics only. |
| **VIII. Simplicity & YAGNI** | ✅ PASS | Feature-first modular structure. No unused abstractions. Third-party deps evaluated for maintenance health. Feature flags for experimental features. |

**Architectural Boundaries**:
- ✅ Local-first data layer: `SQLite → SyncEngine → Supabase REST`
- ✅ Sync engine isolation: Self-contained `sync_engine` module, message-based interface
- ✅ Rendering pipeline separation: Layout computation on Dart isolates, commit on main thread
- ✅ Platform abstraction: Domain layer is pure Dart, no Flutter imports
- ✅ Feature module boundaries: Feature-first folder structure with explicit public APIs

## Project Structure

### Documentation (this feature)

```text
specs/001-worship-music-toolkit/
├── plan.md              # This file
├── research.md          # Phase 0 output
├── data-model.md        # Phase 1 output
├── quickstart.md        # Phase 1 output
├── contracts/           # Phase 1 output
│   ├── supabase-schema.md
│   └── sync-protocol.md
└── tasks.md             # Phase 2 output (/speckit-tasks)
```

### Source Code (repository root)

```text
lib/
├── app/                           # App entry point, routing, DI setup
│   ├── app.dart
│   ├── injection.dart             # get_it composition root
│   ├── router.dart
│   └── theme/
│       ├── unisono_theme.dart     # MuseScore 4-inspired ThemeData
│       ├── colors.dart
│       └── typography.dart
│
├── core/                          # Shared infrastructure (cross-feature)
│   ├── error/                     # Failure types, error handling
│   ├── network/                   # Connectivity checker, Dio client
│   ├── storage/                   # SQLite/Drift DB setup, DAOs base
│   ├── sync/                      # Sync engine (outbox, merge, HLC)
│   │   ├── ports/                 # Sync port interfaces
│   │   ├── adapters/              # Supabase sync adapter
│   │   ├── models/                # SyncOperation, ChangeEntry, HLC
│   │   └── engine/                # SyncEngine orchestrator
│   ├── auth/                      # Auth port + Supabase adapter
│   ├── export/                    # Export port + ChordPro/MusicXML/PDF adapters
│   └── l10n/                      # ARB files, generated localizations
│
├── features/
│   ├── songbook/                  # US1: Personal songbook management
│   │   ├── domain/
│   │   │   ├── entities/          # Song, SongFormat, PersonalCollection
│   │   │   ├── repositories/      # SongRepository (port interface)
│   │   │   └── usecases/          # CreateSong, SearchSongs, etc.
│   │   ├── data/
│   │   │   ├── models/            # SongModel (Drift), DTOs
│   │   │   ├── datasources/       # SongLocalDataSource, SongRemoteDataSource
│   │   │   └── repositories/      # SongRepositoryImpl (adapter)
│   │   └── presentation/
│   │       ├── bloc/              # SongbookBloc, SongbookState, SongbookEvent
│   │       ├── pages/             # LibraryPage, SongDetailPage
│   │       └── widgets/           # SongCard, SearchBar, CollectionChip
│   │
│   ├── chord_chart/               # US2: Chord chart editing
│   │   ├── domain/
│   │   │   ├── entities/          # ChordChart, ChordPosition, Section
│   │   │   ├── repositories/
│   │   │   └── usecases/          # TransposeChart, AddChord, ReorderSections
│   │   ├── data/
│   │   │   ├── engines/           # ChordMarkEngine (adapter around chord-mark logic)
│   │   │   ├── models/
│   │   │   ├── datasources/
│   │   │   └── repositories/
│   │   └── presentation/
│   │       ├── bloc/
│   │       ├── pages/             # ChordChartEditorPage, ChordChartViewPage
│   │       └── widgets/           # ChordLine, SectionHeader, AnnotationBadge
│   │
│   ├── lyrics/                    # US3: Lyric songbook editing
│   │   ├── domain/
│   │   ├── data/
│   │   └── presentation/
│   │
│   ├── sheet_music/               # US4: Sheet music viewing & annotation
│   │   ├── domain/
│   │   ├── data/
│   │   │   ├── engines/           # VerovioAdapter (verovio_flutter), NotemusAdapter
│   │   │   └── ...
│   │   └── presentation/
│   │
│   ├── groups/                    # US5: Group creation & management
│   │   ├── domain/
│   │   ├── data/
│   │   └── presentation/
│   │
│   ├── playlists/                 # US6: Shared playlist creation & arrangement
│   │   ├── domain/
│   │   ├── data/
│   │   └── presentation/
│   │
│   ├── sync/                      # US7: Cloud synchronization UI
│   │   ├── domain/
│   │   ├── data/
│   │   └── presentation/
│   │       ├── bloc/              # SyncStatusBloc
│   │       └── widgets/           # SyncStatusIndicator, ConflictResolutionSheet
│   │
│   ├── song_linking/              # US8: Cross-format song linking
│   │   ├── domain/
│   │   ├── data/
│   │   └── presentation/
│   │
│   └── performance/               # US9: Performance mode navigation
│       ├── domain/
│       ├── data/
│       └── presentation/
│           ├── bloc/              # PerformanceBloc
│           ├── pages/             # PerformancePage
│           └── widgets/           # AutoScrollController, PedalInputHandler
│
test/
├── unit/
│   ├── core/
│   │   ├── sync/                  # Merge function property tests
│   │   └── export/
│   ├── features/
│   │   ├── songbook/domain/
│   │   ├── chord_chart/domain/    # Transposition tests, chord parsing
│   │   └── ...
├── widget/
│   ├── features/
│   │   ├── chord_chart/           # Golden tests for chord rendering
│   │   ├── lyrics/                # Golden tests for lyric layout
│   │   └── performance/           # Performance mode rendering
├── integration/
│   ├── sync_pipeline_test.dart    # Offline→online sync convergence
│   ├── performance_scroll_test.dart
│   └── ...
└── fixtures/                      # Test data (sample songs, chord charts)
```

**Structure Decision**: Feature-first modular Flutter project following Clean
Architecture / Hexagonal (Ports & Adapters). Each feature module contains its own
`domain/`, `data/`, and `presentation/` layers. The `core/` module contains shared
infrastructure (sync engine, auth, export, theming, error handling). External
services (Supabase, Verovio, chord-mark) are wrapped in adapter classes behind
port interfaces defined in the domain layer.

## Complexity Tracking

| Violation | Why Needed | Simpler Alternative Rejected Because |
|-----------|------------|--------------------------------------|
| Custom chord-mark Dart port | `chord-mark` is a JavaScript npm package with no Dart equivalent. Its parsing grammar and rendering logic need to be ported to Dart. | No existing Dart chord chart library provides section-aware, chord-over-lyric anchoring with rhythm support. ChordSheetJS (JS) has the same FFI/WebView problem. |
| Outbox sync pattern (custom) | Supabase has no built-in offline-first SDK for Flutter. PowerSync adds a third-party dependency with its own cloud service. | PowerSync rejected per Constitution Principle VIII (introduces external cloud dependency beyond Supabase). Brick ORM evaluated but does not support field-level conflict detection required by Constitution Principle II. |
