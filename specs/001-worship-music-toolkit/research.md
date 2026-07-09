# Research: Worship Music Toolkit

**Date**: 2026-07-08 | **Plan**: [plan.md](plan.md)

## R1: Verovio Flutter Integration Strategy

**Decision**: Use the `verovio_flutter` package (^0.3.1) from pub.dev as the sheet
music viewing engine. Use `flutter_notemus` as the notation editing engine for
interactive notation work. Render Verovio's SVG output using `flutter_svg` or
`jovial_svg`.

**Rationale**: `verovio_flutter` is an active, verified Flutter FFI plugin
(publisher: csa8820.top, 150 pub points, LGPL-3.0) that embeds the Verovio C++
engraving library directly into Android and iOS apps via native FFI. Key features:
- **Isolate-friendly**: `VerovioAsyncService` runs all FFI calls on a dedicated
  worker isolate — rendering never blocks the UI thread (Constitution Principle III).
- **Offline**: No server, no WebView, no network. Everything runs natively on
  device (Constitution Principle I).
- **Multi-format input**: MEI, MusicXML, ABC, Humdrum, Plaine & Easie.
- **SVG output**: Vector graphics that scale on any screen, exportable to PDF.
- **Page cache**: `VerovioPageCache` caches rendered SVG strings in memory.
- **Platform support**: Android API 21+, iOS 13+, Web (WASM). Matches our targets.
- **Size**: ~7 MB per ABI after `--split-per-abi` on Android.
- **Performance**: SVG rendering 50–200 ms per page (depends on score complexity).

`flutter_notemus` provides SMuFL-compliant engraving with Bravura glyphs and
supports MusicXML parsing, making it suitable for the interactive editing overlay.

**Alternatives considered**:
- `simple_sheet_music` (pub.dev) — Too limited for professional notation; supports
  only basic staves, measures, clefs.
- WebView + VexFlow/OSMD — Adds WebView rendering overhead, breaks 60fps
  requirement, and complicates offline asset loading.
- `flutter_music_notation` — Includes MIDI support but less mature than
  `flutter_notemus` for MusicXML and MEI.
- Custom Verovio FFI binding from scratch — Unnecessary now that `verovio_flutter`
  provides a maintained, production-ready FFI plugin with isolate support.

**Integration approach**:
1. Add `verovio_flutter: ^0.3.1` to `pubspec.yaml`
2. On app startup, call `VerovioResourceManager.ensureVerovioAssetsReady()` to
   unpack font/data assets
3. Spawn `VerovioAsyncService` on a worker isolate for non-blocking rendering
4. Wrap behind a `SheetMusicRenderPort` interface in the domain layer
5. Adapter `VerovioRenderAdapter` in the data layer implements the port, using
   `VerovioAsyncService.loadData()` and `renderToSvg()` for page rendering
6. Use `VerovioPageCache` for SVG caching (capacity: 32 pages)
7. Render SVG output via `flutter_svg` or `jovial_svg` widget
8. For notation editing, `flutter_notemus` is wrapped behind a
   `NotationEditorPort` with a `NotemusEditorAdapter`

---

## R2: Chord-Mark Dart Port Strategy

**Decision**: Port the core parsing and rendering logic from the `chord-mark`
JavaScript library to Dart. Use `chord-symbol` JS library's logic as the basis
for the chord parsing engine.

**Rationale**: `chord-mark` provides section-aware, chord-over-lyric rendering
with native rhythm support — a feature no existing Dart/Flutter package offers.
The library's grammar is well-documented and the rendering is customizable. Since
it's JavaScript, it cannot be used directly in Flutter; a Dart port is necessary.

**Alternatives considered**:
- `chordsheetjs` — ChordPro/UG parser but no native rhythm support, no syllable
  anchoring. Also JavaScript requiring a port or WebView.
- Custom from scratch — Higher risk; `chord-mark`'s grammar is proven and stable.
- `tonal.js` / `tonic` — Music theory libraries, not chord chart renderers.

**Port scope**:
1. Port the `chord-mark` parser (text → AST) to Dart
2. Port `chord-symbol` chord parsing (string → ChordModel) to Dart
3. Build a custom Flutter `CustomPainter`-based renderer that consumes the AST
4. Wrap behind a `ChordChartEnginePort` interface in the domain layer
5. Adapter `ChordMarkEngineAdapter` in the data layer implements the port
6. Transposition uses the ported `chord-symbol` logic (12-key chromatic, enharmonics)

---

## R3: Supabase Offline-First Sync Strategy

**Decision**: Implement a custom Outbox Pattern with field-level change tracking
and Hybrid Logical Clocks (HLC) for causal ordering. SQLite (via Drift) is the
single source of truth. Supabase REST API is the remote sync target.

**Rationale**: Supabase has no built-in offline-first SDK for Flutter. The leading
third-party solution (PowerSync) introduces its own cloud service dependency, which
conflicts with Constitution Principle VIII (Simplicity — prefer minimal external
dependencies) and the user's explicit requirement to use Supabase directly. The
Outbox Pattern gives full control over conflict detection and resolution while
keeping the architecture simple.

**Alternatives considered**:
- PowerSync — Production-grade sync engine but adds a third-party cloud service
  between the app and Supabase. Rejected per Principle VIII.
- Brick ORM — Simplifies Supabase/SQLite mapping but does not support field-level
  conflict detection required by Principle II.
- Supabase Realtime (WebSockets) — Rejected per spec: sync is pull-based, not
  real-time.

**Sync architecture**:
1. **Local writes**: All mutations write to SQLite first, then enqueue a
   `ChangeEntry` in the `outbox` table (entity type, entity ID, field changed,
   old value, new value, HLC timestamp, user ID).
2. **Pull sync**: On user-initiated refresh or playlist open:
   a. Push: Send all pending outbox entries to Supabase REST endpoint.
   b. Pull: Fetch all remote changes since last sync checkpoint (using
      server-side `updated_at` timestamps filtered by Supabase RLS).
   c. Merge: For each incoming change, compare HLC timestamps. If non-conflicting
      (different fields/entities), apply automatically. If conflicting (same
      field), stage as a `Conflict` record for user resolution.
   d. Acknowledge: Clear synced outbox entries. Update local sync checkpoint.
3. **Conflict resolution**: Surface conflicts via `ConflictResolutionSheet`
   (bottom sheet UI showing both versions side-by-side with musical context).
4. **Idempotency**: UUID v4 for all primary keys. Outbox entries include a unique
   operation ID to prevent duplicate processing.
5. **Resumability**: Sync state tracks progress per entity type. Interrupted syncs
   resume from the last successful entity batch.

---

## R4: Flutter BLoC + Hexagonal Architecture Pattern

**Decision**: Feature-first folder structure with strict Clean Architecture layers
(Presentation → Domain → Data). BLoC manages UI state. `get_it` for DI. Domain
layer is pure Dart with zero Flutter imports.

**Rationale**: Industry standard for scalable Flutter apps. Feature-first
organization keeps related code together. Hexagonal pattern ensures external
services (Supabase, Verovio, chord-mark engine) are fully swappable behind port
interfaces. BLoC provides predictable, testable state management.

**Key patterns**:
- **Ports**: Abstract interfaces in `domain/repositories/` (e.g.,
  `SongRepository`, `SyncPort`, `ChordChartEnginePort`)
- **Adapters**: Concrete implementations in `data/repositories/` and
  `data/engines/` (e.g., `SongRepositoryImpl`, `SupabaseSyncAdapter`,
  `ChordMarkEngineAdapter`)
- **Use Cases**: Single-responsibility classes in `domain/usecases/` (e.g.,
  `CreateSongUseCase`, `TransposeChartUseCase`)
- **BLoC ↔ UseCase**: BLoC calls UseCases, never repositories directly
- **Either pattern**: `fpdart` `Either<Failure, T>` for error handling across layers
- **Composition Root**: `injection.dart` registers all ports→adapters via `get_it`

---

## R5: MuseScore 4-Inspired Theme Design

**Decision**: Build a custom `ThemeData` system with high-contrast dark mode as
default, inspired by MuseScore 4's clean, professional aesthetic. Use Flutter's
Material 3 `ColorScheme.fromSeed()` as the base with curated overrides.

**Rationale**: MuseScore 4 uses a neutral dark palette (deep grays, not pure black)
with high-contrast notation areas. This aligns with Constitution Principle IV
(WCAG AAA, OLED optimization, stage readability).

**Theme specification**:
- **Dark theme (default)**: Background `#1a1a2e`, Surface `#16213e`, Primary
  `#e94560` (accent), OnSurface `#e8e8e8` (7.2:1 contrast ratio on Surface).
  Chord symbols: `#64dfdf`. Section headers: `#f8b500`.
- **Light theme**: Background `#fafafa`, Surface `#ffffff`, Primary `#c81d4e`.
- **Performance mode override**: Pure black `#000000` background, bright white
  `#ffffff` text (21:1 contrast). No decorative elements.
- **Typography**: Inter (UI), JetBrains Mono (chords/code), Bravura (notation
  glyphs via flutter_notemus).
- **Touch targets**: 48dp standard, 64dp in performance mode.
- **Font scaling**: 12pt–72pt for lyrics/chords via `TextScaleFactor` + custom
  scaling in performance mode.

---

## R6: SQLite Schema & Migration Strategy

**Decision**: Use Drift (type-safe SQLite) with WAL mode. Schema versioning with
forward/backward-compatible migrations. UUID v4 for all primary keys.

**Rationale**: Constitution Principle VI mandates WAL-protected writes and
backward-compatible migrations. Drift provides compile-time SQL validation and
type safety, reducing runtime errors. WAL mode enables concurrent reads during
writes (important for background sync not blocking UI reads).

**Key decisions**:
- All tables include: `id` (UUID v4 TEXT PK), `created_at` (ISO 8601),
  `updated_at` (ISO 8601), `deleted_at` (nullable, soft-delete),
  `sync_status` (enum: pending, synced, conflict), `version` (integer, monotonic).
- Outbox table: `operation_id` (UUID), `entity_type`, `entity_id`, `field_name`,
  `old_value`, `new_value`, `hlc_timestamp`, `user_id`, `status` (pending, sent, acked).
- Migrations use numbered `.dart` files executed sequentially. Each migration has
  a paired rollback. Schema version stored in `PRAGMA user_version`.

---

## R7: Export Format Engines

**Decision**: Implement ChordPro, plain text, MusicXML, and PDF export as adapter
implementations behind an `ExportPort` interface.

**Rationale**: Constitution Principle VI requires open, non-proprietary export.
Spec clarification (Q4) mandates ChordPro, MusicXML, plain text, and PDF.

**Implementation**:
- **ChordPro export**: Serialize `ChordChart` entity → ChordPro text format.
  Use `chord-mark-converters` logic (ported to Dart) for format conversion.
- **Plain text export**: Serialize `LyricSheet` entity → plain text with section
  headers as `[Section Name]` markers.
- **MusicXML export**: Serialize notation data via `flutter_notemus` MusicXML
  serializer or custom builder based on the data model.
- **PDF export**: Use `pdf` Dart package to render any format as a paginated,
  print-ready PDF with the app's theme styling.
- **Bundled playlist export**: ZIP archive containing one file per song in the
  user's preferred format, plus a `setlist.txt` index.
