# Supabase Schema & API Contract

**Date**: 2026-07-08 | **Plan**: [plan.md](../plan.md) | **Data Model**: [data-model.md](../data-model.md)

## Overview

The Supabase instance provides PostgreSQL storage, Row Level Security (RLS), Auth,
and Storage. The Flutter app communicates via Supabase REST API (PostgREST) for
CRUD operations and Supabase Storage API for binary files (sheet music PDFs/images).
No real-time subscriptions (WebSockets/SSE) are used.

## Database Tables

All tables mirror the local SQLite schema from [data-model.md](../data-model.md)
with the following server-specific additions:

- Server-enforced `updated_at` trigger (auto-updates on row modification)
- RLS policies on every table
- `server_version` column (server-side monotonic counter for conflict detection)

### RLS Policy Summary

| Table | SELECT | INSERT | UPDATE | DELETE |
|-------|--------|--------|--------|--------|
| `users` | Own row only | Via Auth trigger | Own row only | Prohibited |
| `songs` | Own + group members | Owner (user/group editor) | Owner/Editor | Owner/Editor (soft-delete) |
| `song_formats` | Same as parent song | Same as parent song | Same as parent song | Same as parent song |
| `annotations` | Own annotations only | Self only | Self only | Self only |
| `groups` | Members only | Authenticated | Owner only | Owner only (soft-delete) |
| `group_members` | Group members | Owner (invite) | Owner (role change) | Owner (remove) |
| `playlists` | Group members | Editor/Owner | Editor/Owner (if unlocked) | Editor/Owner |
| `playlist_items` | Group members | Editor/Owner (if unlocked) | Editor/Owner (if unlocked) | Editor/Owner (if unlocked) |
| `personal_collections` | Owner only | Self | Self | Self |
| `personal_collection_items` | Owner only | Self | Self | Self |
| `user_preferences` | Owner only | Self | Self | Self |

### Server-Side Functions

```sql
-- Invite code generation (called on group creation)
CREATE OR REPLACE FUNCTION generate_invite_code()
RETURNS TRIGGER AS $$
BEGIN
  NEW.invite_code := upper(substr(md5(random()::text), 1, 6));
  RETURN NEW;
END;
$$ LANGUAGE plpgsql;

-- Enforce max group members (50)
CREATE OR REPLACE FUNCTION check_group_member_limit()
RETURNS TRIGGER AS $$
BEGIN
  IF (SELECT count(*) FROM group_members
      WHERE group_id = NEW.group_id AND deleted_at IS NULL) >= 50 THEN
    RAISE EXCEPTION 'Group member limit (50) reached';
  END IF;
  RETURN NEW;
END;
$$ LANGUAGE plpgsql;

-- Enforce max playlist items (30)
CREATE OR REPLACE FUNCTION check_playlist_item_limit()
RETURNS TRIGGER AS $$
BEGIN
  IF (SELECT count(*) FROM playlist_items
      WHERE playlist_id = NEW.playlist_id AND deleted_at IS NULL) >= 30 THEN
    RAISE EXCEPTION 'Playlist item limit (30) reached';
  END IF;
  RETURN NEW;
END;
$$ LANGUAGE plpgsql;

-- Enforce playlist lock
CREATE OR REPLACE FUNCTION check_playlist_locked()
RETURNS TRIGGER AS $$
DECLARE
  locked BOOLEAN;
BEGIN
  SELECT is_locked INTO locked FROM playlists WHERE id = NEW.playlist_id;
  IF locked = true THEN
    RAISE EXCEPTION 'Playlist is locked (finalized)';
  END IF;
  RETURN NEW;
END;
$$ LANGUAGE plpgsql;
```

## REST API Endpoints (via PostgREST)

All endpoints are accessed via the Supabase REST URL:
`https://<project-ref>.supabase.co/rest/v1/<table>`

### Sync Endpoints (Custom Edge Functions)

| Endpoint | Method | Description |
|----------|--------|-------------|
| `/functions/v1/sync/push` | POST | Push outbox entries to server |
| `/functions/v1/sync/pull` | POST | Pull changes since checkpoint |
| `/functions/v1/sync/resolve-conflict` | POST | Submit conflict resolution |

#### POST `/functions/v1/sync/push`

**Request**:
```json
{
  "operations": [
    {
      "operation_id": "uuid",
      "entity_type": "song",
      "entity_id": "uuid",
      "operation_type": "update",
      "field_name": "key",
      "old_value": "\"C\"",
      "new_value": "\"G\"",
      "hlc_timestamp": "2026-07-08T19:30:00.000Z:0001:device-uuid",
      "user_id": "uuid"
    }
  ]
}
```

**Response** (200):
```json
{
  "accepted": ["operation_id_1", "operation_id_2"],
  "conflicts": [
    {
      "operation_id": "uuid",
      "entity_type": "song",
      "entity_id": "uuid",
      "field_name": "key",
      "local_value": "\"G\"",
      "remote_value": "\"D\"",
      "remote_hlc": "...",
      "remote_user_id": "uuid"
    }
  ],
  "rejected": []
}
```

#### POST `/functions/v1/sync/pull`

**Request**:
```json
{
  "checkpoints": [
    {
      "entity_type": "song",
      "group_id": "uuid-or-null",
      "last_server_timestamp": "2026-07-07T00:00:00Z"
    }
  ],
  "limit": 100
}
```

**Response** (200):
```json
{
  "changes": [
    {
      "entity_type": "song",
      "entity_id": "uuid",
      "data": { /* full entity snapshot */ },
      "server_timestamp": "2026-07-08T19:31:00Z",
      "changed_by": "uuid",
      "operation_type": "update"
    }
  ],
  "has_more": false,
  "next_cursor": "2026-07-08T19:31:00Z"
}
```

## Storage Buckets

| Bucket | Purpose | Access |
|--------|---------|--------|
| `sheet-music` | Imported PDF/image files for sheet music | User-scoped (RLS) |
| `avatars` | User profile images | Public read, user-scoped write |

### File Upload/Download

- **Upload**: `POST /storage/v1/object/sheet-music/{user_id}/{song_format_id}.{ext}`
- **Download**: `GET /storage/v1/object/sheet-music/{user_id}/{song_format_id}.{ext}`
- Files are downloaded during sync and cached locally. The local `file_path` in
  `SongFormat` points to the cached copy.

## Auth

- **Provider**: Supabase Auth (email/password, magic link)
- **Token storage**: `flutter_secure_storage` (Keychain on iOS, Keystore on Android)
- **Session refresh**: Automatic via `supabase_flutter` SDK
- **Anonymous mode**: App functions without auth for personal features. Auth is
  required only for sync and group features.
