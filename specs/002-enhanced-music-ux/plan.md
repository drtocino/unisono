# Implementation Plan: Enhanced Music UX

**Branch**: `002-enhanced-music-ux` | **Date**: 2026-08-10 | **Spec**: [spec.md](file:///D:/projects/unisono/specs/002-enhanced-music-ux/spec.md)

**Input**: Feature specification from `/specs/002-enhanced-music-ux/spec.md`

## Summary

This feature adds comprehensive enhancements to the music viewing and editing experience. It introduces a `flutter_notemus` based music sheet editor, a resizable and split-view sheet music viewer, Nashville Numbers (grades) display for chord charts, a reliable 3-second long-press exit for performance mode, a card-based creation menu (using a bottom sheet), and distinct view modes (Full, Lyrics Only, Chords Only) with fixed alignment for chord charts.

## Technical Context

**Language/Version**: Dart (Flutter 3.x)

**Primary Dependencies**: 
- `flutter_notemus`: For sheet music editing and rendering.
- `drift`: For local database.
- `supabase_flutter`: For sync state management.
- `flutter_riverpod` or `bloc`: For state management (needs to match existing project, assume `bloc` based on `sync_status_bloc.dart`).

**Storage**: SQLite via `drift` for local-first persistence of user preferences (zoom, view modes) and song documents.

**Testing**: `flutter_test`, integration tests.

**Target Platform**: Android, iOS (mobile-first).

**Project Type**: Mobile App.

**Performance Goals**: 60 fps rendering, <200ms view mode switching, offline-capable.

**Constraints**: Local-first architecture (Principle I), High-Performance UI (Principle III), Stage Readability (Principle IV), exactly 3-second exit hold.

**Scale/Scope**: Impacts core rendering of all formats (Sheets, Chords, Lyrics) and creation flow.

## Constitution Check

*GATE: Must pass before Phase 0 research. Re-check after Phase 1 design.*

- **Principle I (Offline-First)**: All new UI states, formats, and creations must work completely offline. Data models must persist preferences locally before syncing.
- **Principle III (High-Performance UI)**: Rendering must maintain 60fps. Sheet music resizing and split-view must be optimized to prevent layout jank.
- **Principle IV (Accessibility & Readability)**: The 3-second exit button must be usable but not intrusive. The Nashville Numbers and View Modes enhance readability.
- **Principle VIII (Simplicity & YAGNI)**: The sheet music editor implements only the basic requirements as defined (no tuplets, grace notes, etc.).

## Project Structure

### Documentation (this feature)

```text
specs/002-enhanced-music-ux/
├── plan.md              # This file
├── research.md          # Phase 0 output
├── data-model.md        # Phase 1 output
├── quickstart.md        # Phase 1 output
└── tasks.md             # Phase 2 output (created later)
```

### Source Code (repository root)

```text
lib/
├── core/
│   ├── storage/
│   │   ├── unisono_database.dart (updating schema for preferences)
│   ├── widgets/
│   │   └── performance_exit_button.dart (new long-press exit)
├── features/
│   ├── songbook/
│   │   ├── presentation/
│   │   │   ├── widgets/
│   │   │   │   ├── creation_bottom_sheet.dart (new card-based menu)
│   ├── sheet_music/
│   │   ├── presentation/
│   │   │   ├── sheet_viewer.dart (split-view & resize)
│   │   │   ├── sheet_editor.dart (new flutter_notemus integration)
│   ├── chord_charts/
│   │   ├── presentation/
│   │   │   ├── chord_chart_viewer.dart (view modes & Nashville numbers)
│   │   │   └── chord_alignment_renderer.dart (pixel-perfect alignment)
```

**Structure Decision**: Expanding existing feature modules (`sheet_music`, `chord_charts`, `songbook`) to include the new presentation components and updating the core storage for preference persistence.
