# Data Model: Worship Music Toolkit

**Date**: 2026-07-08 | **Plan**: [plan.md](plan.md) | **Spec**: [spec.md](spec.md)

## Entity Relationship Diagram

```mermaid
erDiagram
    User ||--o{ GroupMember : "belongs to"
    User ||--o{ Song : "owns (personal)"
    User ||--o{ PersonalCollection : "creates"
    User ||--o{ UserPreference : "has"

    Group ||--o{ GroupMember : "contains"
    Group ||--o{ Song : "owns (shared)"
    Group ||--o{ Playlist : "contains"

    GroupMember }o--|| User : "is"
    GroupMember }o--|| Group : "in"

    Song ||--o{ SongFormat : "has formats"
    Song ||--o{ PlaylistItem : "appears in"
    Song ||--o{ PersonalCollectionItem : "included in"

    SongFormat ||--o{ Annotation : "has annotations"

    PersonalCollection ||--o{ PersonalCollectionItem : "contains"

    Playlist ||--o{ PlaylistItem : "contains"

    OutboxEntry }o--|| User : "authored by"

    Conflict }o--|| User : "assigned to"
```

## Entities

### User

| Field | Type | Constraints | Notes |
|-------|------|-------------|-------|
| `id` | UUID v4 | PK | Client-generated |
| `email` | TEXT | UNIQUE, NOT NULL | Supabase Auth email |
| `display_name` | TEXT | NOT NULL | Shown in group member lists |
| `avatar_url` | TEXT | NULLABLE | Profile image URL |
| `preferred_format` | ENUM | DEFAULT 'chord_chart' | Global default: chord_chart, lyrics, sheet_music |
| `preferred_font_size` | INTEGER | DEFAULT 18, 12–72 | Performance mode font size |
| `created_at` | ISO 8601 | NOT NULL | |
| `updated_at` | ISO 8601 | NOT NULL | |

**Identity & Uniqueness**: `id` is the primary key, `email` is the unique login identifier.

---

### Song

| Field | Type | Constraints | Notes |
|-------|------|-------------|-------|
| `id` | UUID v4 | PK | Client-generated |
| `title` | TEXT | NOT NULL | Song title |
| `artist` | TEXT | NULLABLE | Composer/artist |
| `key` | TEXT | NULLABLE | Musical key (e.g., "C", "Am", "Bb") |
| `tempo` | INTEGER | NULLABLE | BPM |
| `time_signature` | TEXT | NULLABLE | e.g., "4/4", "3/4", "6/8" |
| `tags` | TEXT[] | DEFAULT [] | User-defined tags |
| `owner_type` | ENUM | NOT NULL | 'user' or 'group' |
| `owner_id` | UUID | NOT NULL, FK | References User.id or Group.id |
| `linked_song_id` | UUID | NULLABLE, FK → Song | For cross-format linking (US8) |
| `created_at` | ISO 8601 | NOT NULL | |
| `updated_at` | ISO 8601 | NOT NULL | |
| `deleted_at` | ISO 8601 | NULLABLE | Soft-delete (30-day recovery) |
| `sync_status` | ENUM | DEFAULT 'pending' | pending, synced, conflict |
| `version` | INTEGER | DEFAULT 1 | Monotonic version for sync |

**Identity**: `id` is globally unique (UUID v4, client-generated).
**Lifecycle**: Created → Active → Soft-deleted → Purged (after 30 days).
**Ownership**: A song is either personal (`owner_type='user'`) or shared (`owner_type='group'`).

---

### SongFormat

| Field | Type | Constraints | Notes |
|-------|------|-------------|-------|
| `id` | UUID v4 | PK | |
| `song_id` | UUID | FK → Song, NOT NULL | Parent song |
| `format_type` | ENUM | NOT NULL | 'chord_chart', 'lyrics', 'sheet_music' |
| `content` | TEXT | NOT NULL | Format-specific content (see below) |
| `content_type` | TEXT | NOT NULL | 'chordmark', 'plain_text', 'pdf', 'image', 'musicxml' |
| `file_path` | TEXT | NULLABLE | Local file path for binary content (sheet music) |
| `file_size_bytes` | INTEGER | NULLABLE | For storage management |
| `created_at` | ISO 8601 | NOT NULL | |
| `updated_at` | ISO 8601 | NOT NULL | |
| `deleted_at` | ISO 8601 | NULLABLE | |
| `sync_status` | ENUM | DEFAULT 'pending' | |
| `version` | INTEGER | DEFAULT 1 | |

**Content format details**:
- **Chord chart**: `content` stores ChordMark-format text (parsed by the chord-mark engine). `content_type='chordmark'`.
- **Lyrics**: `content` stores structured text with section markers. `content_type='plain_text'`.
- **Sheet music (imported)**: `content` stores metadata JSON (page count, dimensions). `file_path` points to the local binary file. `content_type='pdf'` or `'image'`.

**Uniqueness**: One format type per song per format_type (UNIQUE constraint on `song_id + format_type`).

---

### Annotation

| Field | Type | Constraints | Notes |
|-------|------|-------------|-------|
| `id` | UUID v4 | PK | |
| `song_format_id` | UUID | FK → SongFormat, NOT NULL | Parent format |
| `user_id` | UUID | FK → User, NOT NULL | Annotation author (personal) |
| `annotation_type` | ENUM | NOT NULL | 'text', 'freehand' |
| `content` | TEXT | NOT NULL | Text content or serialized stroke data (JSON) |
| `position_x` | REAL | NOT NULL | X coordinate on the page/canvas |
| `position_y` | REAL | NOT NULL | Y coordinate on the page/canvas |
| `page_number` | INTEGER | DEFAULT 1 | For multi-page sheet music |
| `color` | TEXT | DEFAULT '#FF0000' | Annotation color (hex) |
| `created_at` | ISO 8601 | NOT NULL | |
| `updated_at` | ISO 8601 | NOT NULL | |
| `deleted_at` | ISO 8601 | NULLABLE | |
| `sync_status` | ENUM | DEFAULT 'pending' | |
| `version` | INTEGER | DEFAULT 1 | |

**Note**: Annotations are always personal (per-user overlay). They are synced across a user's own devices but not shared with other group members.

---

### PersonalCollection

| Field | Type | Constraints | Notes |
|-------|------|-------------|-------|
| `id` | UUID v4 | PK | |
| `user_id` | UUID | FK → User, NOT NULL | Collection owner |
| `name` | TEXT | NOT NULL | e.g., "Sunday Favorites" |
| `sort_order` | INTEGER | DEFAULT 0 | Collection display order |
| `created_at` | ISO 8601 | NOT NULL | |
| `updated_at` | ISO 8601 | NOT NULL | |
| `deleted_at` | ISO 8601 | NULLABLE | |

### PersonalCollectionItem

| Field | Type | Constraints | Notes |
|-------|------|-------------|-------|
| `id` | UUID v4 | PK | |
| `collection_id` | UUID | FK → PersonalCollection, NOT NULL | |
| `song_id` | UUID | FK → Song, NOT NULL | |
| `sort_order` | INTEGER | NOT NULL | Position within collection |

**Uniqueness**: UNIQUE on `collection_id + song_id`.

---

### Group

| Field | Type | Constraints | Notes |
|-------|------|-------------|-------|
| `id` | UUID v4 | PK | |
| `name` | TEXT | NOT NULL | Group display name |
| `invite_code` | TEXT | UNIQUE, NOT NULL | 6-character alphanumeric code |
| `created_at` | ISO 8601 | NOT NULL | |
| `updated_at` | ISO 8601 | NOT NULL | |
| `deleted_at` | ISO 8601 | NULLABLE | |
| `sync_status` | ENUM | DEFAULT 'pending' | |
| `version` | INTEGER | DEFAULT 1 | |

**Constraint**: Maximum 50 members per group (enforced at application and server level).

---

### GroupMember

| Field | Type | Constraints | Notes |
|-------|------|-------------|-------|
| `id` | UUID v4 | PK | |
| `group_id` | UUID | FK → Group, NOT NULL | |
| `user_id` | UUID | FK → User, NOT NULL | |
| `role` | ENUM | NOT NULL | 'owner', 'editor', 'viewer' |
| `joined_at` | ISO 8601 | NOT NULL | |
| `updated_at` | ISO 8601 | NOT NULL | |
| `deleted_at` | ISO 8601 | NULLABLE | Soft-delete = member removed |
| `sync_status` | ENUM | DEFAULT 'pending' | |
| `version` | INTEGER | DEFAULT 1 | |

**Uniqueness**: UNIQUE on `group_id + user_id`.
**Constraint**: Exactly one `role='owner'` per group.

---

### Playlist

| Field | Type | Constraints | Notes |
|-------|------|-------------|-------|
| `id` | UUID v4 | PK | |
| `group_id` | UUID | FK → Group, NOT NULL | |
| `name` | TEXT | NOT NULL | e.g., "Sunday July 6 — Morning Service" |
| `service_date` | DATE | NULLABLE | Date of the worship service |
| `service_type` | TEXT | NULLABLE | "Morning", "Evening", "Special" |
| `notes` | TEXT | NULLABLE | Worship leader instructions |
| `is_locked` | BOOLEAN | DEFAULT false | Finalized/locked state (FR-049) |
| `locked_by` | UUID | NULLABLE, FK → User | Who locked it |
| `locked_at` | ISO 8601 | NULLABLE | When locked |
| `created_by` | UUID | FK → User, NOT NULL | Creator |
| `created_at` | ISO 8601 | NOT NULL | |
| `updated_at` | ISO 8601 | NOT NULL | |
| `deleted_at` | ISO 8601 | NULLABLE | |
| `sync_status` | ENUM | DEFAULT 'pending' | |
| `version` | INTEGER | DEFAULT 1 | |

**Constraint**: Maximum 30 songs per playlist (enforced at application and server level).
**State transition**: Unlocked ↔ Locked (toggle by Owner or Editor).

---

### PlaylistItem

| Field | Type | Constraints | Notes |
|-------|------|-------------|-------|
| `id` | UUID v4 | PK | |
| `playlist_id` | UUID | FK → Playlist, NOT NULL | |
| `song_id` | UUID | FK → Song, NOT NULL | |
| `sort_order` | INTEGER | NOT NULL | Position in playlist |
| `created_at` | ISO 8601 | NOT NULL | |
| `updated_at` | ISO 8601 | NOT NULL | |
| `deleted_at` | ISO 8601 | NULLABLE | |
| `sync_status` | ENUM | DEFAULT 'pending' | |
| `version` | INTEGER | DEFAULT 1 | |

**Uniqueness**: UNIQUE on `playlist_id + song_id`.

---

### UserPreference

| Field | Type | Constraints | Notes |
|-------|------|-------------|-------|
| `id` | UUID v4 | PK | |
| `user_id` | UUID | FK → User, NOT NULL | |
| `group_id` | UUID | NULLABLE, FK → Group | Per-group override (null = global) |
| `preferred_format` | ENUM | NOT NULL | 'chord_chart', 'lyrics', 'sheet_music' |
| `created_at` | ISO 8601 | NOT NULL | |
| `updated_at` | ISO 8601 | NOT NULL | |

**Uniqueness**: UNIQUE on `user_id + group_id` (null group_id = global preference).

---

### OutboxEntry (Sync infrastructure)

| Field | Type | Constraints | Notes |
|-------|------|-------------|-------|
| `operation_id` | UUID v4 | PK | Unique per operation (idempotency key) |
| `entity_type` | TEXT | NOT NULL | 'song', 'song_format', 'playlist', etc. |
| `entity_id` | UUID | NOT NULL | ID of the modified entity |
| `field_name` | TEXT | NULLABLE | Specific field changed (null = full entity) |
| `old_value` | TEXT | NULLABLE | Previous value (JSON-serialized) |
| `new_value` | TEXT | NULLABLE | New value (JSON-serialized) |
| `operation_type` | ENUM | NOT NULL | 'create', 'update', 'delete' |
| `hlc_timestamp` | TEXT | NOT NULL | Hybrid Logical Clock timestamp |
| `user_id` | UUID | FK → User, NOT NULL | Who made the change |
| `status` | ENUM | DEFAULT 'pending' | pending, sent, acked, failed |
| `retry_count` | INTEGER | DEFAULT 0 | Number of send attempts |
| `created_at` | ISO 8601 | NOT NULL | |

---

### Conflict (Sync infrastructure)

| Field | Type | Constraints | Notes |
|-------|------|-------------|-------|
| `id` | UUID v4 | PK | |
| `entity_type` | TEXT | NOT NULL | |
| `entity_id` | UUID | NOT NULL | |
| `field_name` | TEXT | NOT NULL | Conflicting field |
| `local_value` | TEXT | NOT NULL | This device's value |
| `remote_value` | TEXT | NOT NULL | Remote value |
| `local_hlc` | TEXT | NOT NULL | Local HLC timestamp |
| `remote_hlc` | TEXT | NOT NULL | Remote HLC timestamp |
| `local_user_id` | UUID | NOT NULL | Who made the local change |
| `remote_user_id` | UUID | NOT NULL | Who made the remote change |
| `resolution` | ENUM | NULLABLE | 'local', 'remote', 'merged', null (unresolved) |
| `resolved_value` | TEXT | NULLABLE | Final merged value |
| `resolved_at` | ISO 8601 | NULLABLE | |
| `created_at` | ISO 8601 | NOT NULL | |

---

### SyncCheckpoint (Sync infrastructure)

| Field | Type | Constraints | Notes |
|-------|------|-------------|-------|
| `id` | UUID v4 | PK | |
| `entity_type` | TEXT | NOT NULL | 'song', 'playlist', etc. |
| `group_id` | UUID | NULLABLE | null for personal data |
| `last_sync_at` | ISO 8601 | NOT NULL | Last successful sync timestamp |
| `last_server_timestamp` | TEXT | NOT NULL | Server-side cursor for pagination |
| `updated_at` | ISO 8601 | NOT NULL | |

## Validation Rules

| Entity | Rule | FR Reference |
|--------|------|--------------|
| Group | Max 50 members (count of non-deleted GroupMember rows) | FR-050 |
| Playlist | Max 30 songs (count of non-deleted PlaylistItem rows) | FR-050 |
| Playlist | Only Owner/Editor can lock/unlock | FR-049 |
| Playlist | No structural edits when `is_locked = true` | FR-049 |
| GroupMember | Only Owner can change roles or remove members | FR-024 |
| GroupMember | Exactly one Owner per group | FR-023 |
| Song | Soft-delete retention: 30 days before purge | Constitution VI |
| SongFormat | UNIQUE on `song_id + format_type` | Logical constraint |
| User.preferred_font_size | Range: 12–72 | Constitution IV |
