# Quickstart Validation Guide: Worship Music Toolkit

**Date**: 2026-07-08 | **Plan**: [plan.md](plan.md)

## Prerequisites

- Flutter SDK 3.x (latest stable) installed and on PATH
- Dart SDK 3.x (bundled with Flutter)
- Android Studio / Xcode for platform toolchains
- A Supabase project instance (free tier sufficient for dev)
- Physical device or emulator (iOS 15+ / Android API 26+)
- Bluetooth foot pedal (optional, for US9 validation only)

## Setup

```bash
# 1. Clone and enter project
cd d:\projects\unisono

# 2. Install dependencies
flutter pub get

# 3. Configure environment
cp .env.example .env
# Edit .env with Supabase URL and anon key

# 4. Generate code (Drift models, l10n, injectable DI)
flutter pub run build_runner build --delete-conflicting-outputs

# 5. Run database migrations
flutter test test/integration/migration_test.dart

# 6. Launch on device/emulator
flutter run
```

## Validation Scenarios

### VS-01: Offline Song Creation (SC-001, US1)

**Validates**: A new user creates their first song in < 5 minutes, fully offline.

```
1. Enable airplane mode on device
2. Launch the app (cold start)
3. Verify: App loads to Library screen with empty state prompt
4. Tap "Add Song" → select "Chord Chart"
5. Enter title: "Amazing Grace", Key: "G"
6. Type lyrics with chords: "[G]Amazing [C]grace, how [G]sweet the sound"
7. Save and return to Library
8. Verify: Song appears in Library list
9. Open the song → verify content renders correctly
10. Enter Performance Mode
11. Verify: High-contrast, full-screen chord chart display
```

**Expected**: Steps 2–11 complete in < 5 minutes. No loading spinners. No network
requests made. All data persisted to SQLite.

**FR Coverage**: FR-001, FR-004, FR-007, FR-040, FR-041

---

### VS-02: Chord Transposition (SC-003, US2)

**Validates**: Transposition of a 40+ chord chart completes in < 2 seconds.

```
1. Create a chord chart with 40+ chord placements across multiple sections
   (use test fixture: fixtures/large_chord_chart.chordmark)
2. Open the chord chart in editor
3. Tap "Transpose" → select new key (e.g., G → Bb)
4. Start timer on tap
5. Verify: All chords update to new key within 2 seconds
6. Verify: Enharmonic spellings are correct (Bb not A#)
7. Verify: Chord-lyric anchoring is preserved
```

**Expected**: Transposition visible in < 2 seconds. All 40+ chords correct.

**FR Coverage**: FR-009

---

### VS-03: Performance Mode Scrolling (SC-004, US9)

**Validates**: 200-line lyric sheet scrolls at 60fps, stutter-free.

```
1. Create a lyric sheet with 200+ lines (use fixture: fixtures/long_lyrics.txt)
2. Enter Performance Mode
3. Enable auto-scroll at medium speed
4. Observe scrolling for 60 seconds
5. Verify: No visual stuttering or frame drops
6. Adjust scroll speed up/down via edge swipe gestures
7. Verify: Speed changes smoothly without scroll jumps
8. Pair Bluetooth foot pedal (if available)
9. Press pedal → verify page advance with no perceptible delay
```

**Expected**: Sustained 60fps. Profile with Flutter DevTools Performance overlay
to verify frame budget compliance.

**FR Coverage**: FR-042, FR-043, FR-044, FR-045

---

### VS-04: Group & Playlist Workflow (SC-002, US5, US6)

**Validates**: Group creation, member invites, and shared playlist access in < 10 min.

```
1. Device A (Leader): Ensure online connectivity
2. Create group "Grace Worship Team"
3. Verify: Invite code generated (6-character alphanumeric)
4. Share invite code with Device B user
5. Device B (Member): Enter invite code
6. Verify: Device B sees group name and empty playlist list
7. Device A: Create playlist "Sunday July 13 — Morning"
8. Device A: Add 3 songs from group library to playlist
9. Device A: Set service date and notes
10. Device B: Pull-to-refresh on group screen
11. Verify: Playlist appears on Device B with all 3 songs in correct order
12. Device A: Tap "Finalize" on playlist
13. Device B: Pull-to-refresh
14. Verify: Lock indicator visible on Device B. Attempt to add song → blocked.
```

**Expected**: Steps 1–14 complete in < 10 minutes. All data syncs correctly.

**FR Coverage**: FR-021–FR-032, FR-049, FR-050

---

### VS-05: Offline Sync Convergence (SC-006, SC-010, US7)

**Validates**: Non-conflicting concurrent edits merge automatically. Conflicting
edits surface for user resolution.

```
Test A: Non-conflicting merge
1. Device A and Device B are both in the same group
2. Both devices go offline (airplane mode)
3. Device A: Edit song "Amazing Grace" — change key from G to A
4. Device B: Edit same song — add a Bridge section
5. Device A: Go online and sync
6. Device B: Go online and sync
7. Verify on both devices: Key is "A" AND Bridge section is present
8. Verify: No conflict UI shown (auto-merged)

Test B: Conflicting edit
1. Both devices go offline
2. Device A: Edit lyric line 3 of Verse 1 to "that saved a soul like me"
3. Device B: Edit same lyric line 3 of Verse 1 to "that rescued a wretch like me"
4. Device A: Go online and sync
5. Device B: Go online and sync
6. Verify on Device B: Conflict resolution UI appears
7. Verify: Both versions shown side-by-side
8. Select Device A's version (or manual merge)
9. Verify: Resolved text propagates to both devices on next sync
```

**Expected**: Test A merges with zero user intervention. Test B surfaces conflict
UI with both versions preserved. No data loss in either scenario.

**FR Coverage**: FR-035, FR-036, FR-037, FR-038

---

### VS-06: Export Formats (FR-052, Constitution VI)

**Validates**: Songs export correctly in ChordPro, plain text, MusicXML, and PDF.

```
1. Open a chord chart with multiple sections and chords
2. Tap Export → select "ChordPro"
3. Verify: Exported file is valid ChordPro format
4. Open a lyric sheet
5. Tap Export → select "Plain Text"
6. Verify: Section headers appear as [Verse 1], [Chorus], etc.
7. Open a sheet music entry (with annotations)
8. Tap Export → select "MusicXML"
9. Verify: Valid MusicXML file
10. Export any format as PDF
11. Verify: PDF renders with theme styling, correct pagination
12. Open a playlist → Export → select "Bundle"
13. Verify: ZIP file contains one file per song + setlist.txt index
```

**Expected**: All formats generate valid, importable files.

**FR Coverage**: FR-052

---

### VS-07: Accessibility Compliance (SC-008, Constitution IV)

**Validates**: WCAG 2.1 AAA contrast in default dark theme, screen reader support.

```
1. Launch app in default dark theme
2. Navigate to a chord chart with chords, lyrics, and section headers
3. Use accessibility inspector (Xcode / Android Studio) to measure contrast ratios
4. Verify: All text ≥ 7:1 contrast ratio against background
5. Verify: Touch targets ≥ 48dp (≥ 64dp in performance mode)
6. Enable VoiceOver (iOS) or TalkBack (Android)
7. Navigate through the chord chart
8. Verify: Screen reader announces "Verse 1, Chord: Am7, Lyric: Amazing grace"
9. Verify: All interactive controls have meaningful labels
```

**Expected**: All text meets WCAG AAA. All controls are screen-reader accessible.

**FR Coverage**: FR-041, FR-053 (i18n-ready labels)

## Test Commands

```bash
# Unit tests (domain + core)
flutter test test/unit/

# Widget / golden tests
flutter test test/widget/

# Integration tests (requires device/emulator)
flutter test integration_test/

# Full test suite with coverage
flutter test --coverage
genhtml coverage/lcov.info -o coverage/html
# Verify: ≥ 80% line coverage for lib/core/ and lib/features/*/domain/

# Performance profiling (on device)
flutter run --profile
# Open Flutter DevTools → Performance tab → verify 60fps during scroll
```
