# Data Model: Enhanced Music UX

## Schema Extensions (unisono_database.dart)

To support per-document preference persistence (FR-021), a new table `SongPreferences` will be added.

### `SongPreferences` Table
- `id` (Text, UUID Primary Key)
- `songFormatId` (Text, Foreign Key to `SongFormats.id`, Unique Constraint)
- `zoomLevel` (Real, default: 1.0)
- `isSplitViewEnabled` (Bool, default: false)
- `splitViewSecondaryZoom` (Real, default: 1.0)
- `viewMode` (Text, enum: 'full', 'lyrics_only', 'chords_only', default: 'full')
- `useNashvilleNumbers` (Bool, default: false)
- `createdAt` (DateTime)
- `updatedAt` (DateTime)

## App State (Riverpod/Bloc)

### `SheetMusicViewerState`
- `activeZoom`: double
- `splitViewEnabled`: bool
- `secondaryZoom`: double
- `meiData`: String (MEI XML structure used by flutter_notemus)

### `ChordChartViewerState`
- `viewMode`: enum (full, lyrics, chords)
- `nashvilleNumbers`: bool
- `keySignature`: String

### `CreationMenuState`
- `selectedFormat`: enum (sheet_music, chord_chart, lyrics)
- `songTitle`: String
- `artist`: String?
- `keySignature`: String?
- `timeSignature`: String?
- `clef`: String?
