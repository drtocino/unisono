# Sync Protocol Contract

**Date**: 2026-07-08 | **Plan**: [plan.md](../plan.md) | **Data Model**: [data-model.md](../data-model.md)

## Overview

The sync protocol defines how the Flutter app exchanges data with the Supabase
backend. It follows the **Outbox Pattern** with **Hybrid Logical Clock (HLC)**
timestamps for causal ordering and **field-level change tracking** for fine-grained
conflict detection.

## Sync Lifecycle

```mermaid
sequenceDiagram
    participant UI as Flutter UI
    participant BLoC as SyncBloc
    participant Engine as SyncEngine
    participant LocalDB as SQLite (Drift)
    participant Remote as Supabase REST

    UI->>BLoC: Pull-to-refresh / Open playlist
    BLoC->>Engine: triggerSync(scope)
    
    Note over Engine: Phase 1: Push
    Engine->>LocalDB: Read pending OutboxEntries
    LocalDB-->>Engine: [OutboxEntry, ...]
    Engine->>Remote: POST /sync/push (batch)
    Remote-->>Engine: {accepted, conflicts, rejected}
    Engine->>LocalDB: Mark accepted as 'acked'
    Engine->>LocalDB: Create Conflict records for conflicts
    
    Note over Engine: Phase 2: Pull
    Engine->>LocalDB: Read SyncCheckpoints
    LocalDB-->>Engine: {entity_type: last_timestamp}
    Engine->>Remote: POST /sync/pull (checkpoints)
    Remote-->>Engine: {changes, has_more, next_cursor}
    
    Note over Engine: Phase 3: Merge
    loop For each incoming change
        Engine->>LocalDB: Read local entity
        alt No local change (clean)
            Engine->>LocalDB: Apply remote change directly
        else Local change, different fields
            Engine->>LocalDB: Merge both changes (auto-merge)
        else Local change, same field
            Engine->>LocalDB: Create Conflict record
        end
    end
    
    Engine->>LocalDB: Update SyncCheckpoints
    Engine-->>BLoC: SyncComplete(stats)
    BLoC-->>UI: Update UI (new data + conflict count)
```

## Sync Triggers

| Trigger | Scope | Notes |
|---------|-------|-------|
| Pull-to-refresh gesture | All entities in current view | FR-034 |
| Open shared playlist | Playlist + its songs/formats | FR-034 |
| App resume (from background) | All pending entities | Auto-sync on open |
| Manual "Sync Now" button | All entities | Full sync |

## Conflict Detection Rules

### Non-conflicting (auto-merge)

These scenarios are merged automatically per Constitution Principle II and FR-035:

| Scenario | Merge Strategy |
|----------|---------------|
| Same entity, different fields | Apply both field changes independently |
| Same playlist, different items added | Union merge (preserve both additions) |
| Same playlist, items reordered vs. items added | Apply additions, then reorder |
| Different entities entirely | Apply all changes |

### Conflicting (user resolution required)

These scenarios trigger user-facing conflict resolution per FR-036:

| Scenario | Detection | Resolution UI |
|----------|-----------|--------------|
| Same field, same entity, different values | HLC comparison shows concurrent edits | Side-by-side view: local vs. remote, pick one or manual merge |
| Same lyric line, different text | Field-level: content field of same SongFormat | Show both versions with diff highlighting |
| Same chord position, different chord | Field-level: chord_positions field | Show both chord placements in context |

### Merge Properties (Constitution Principle II)

All merge operations MUST satisfy:

- **Commutative**: `merge(A, B) = merge(B, A)` — order of sync doesn't matter
- **Associative**: `merge(merge(A, B), C) = merge(A, merge(B, C))` — batching doesn't affect result
- **Idempotent**: `merge(A, A) = A` — duplicate delivery has no effect

These properties are validated via property-based tests in `test/unit/core/sync/`.

## HLC (Hybrid Logical Clock) Format

```
{ISO-8601-timestamp}:{counter}:{node-id}
```

Example: `2026-07-08T19:30:00.000Z:0001:550e8400-e29b-41d4-a716-446655440000`

- **Timestamp**: Physical wall clock time (ISO 8601, UTC)
- **Counter**: Monotonic counter for events at the same wall clock time
- **Node ID**: UUID v4 identifying the device/instance

HLC ensures causal ordering even with clock skew between devices.

## Batch Processing

- Push batches: Max 100 outbox entries per request
- Pull batches: Max 100 changes per request, paginate via `next_cursor`
- Large file syncs (sheet music): Separate queue, processed after metadata sync

## Error Handling

| Error | Handling |
|-------|----------|
| Network timeout | Retry with exponential backoff (1s, 2s, 4s, max 30s). Mark outbox entries as 'failed' after 5 retries. |
| 409 Conflict (server) | Create Conflict record, continue processing remaining operations |
| 413 Payload too large | Split batch and retry in smaller chunks |
| 401 Unauthorized | Refresh auth token, retry once. If still 401, prompt re-login. |
| 5xx Server error | Retry with backoff. After 3 retries, pause sync and notify user. |
| App backgrounded mid-sync | Continue sync in background (platform permitting). On next foreground, check progress and resume if needed. |

## Sync Status Indicator (FR-037)

The UI displays a persistent, non-intrusive indicator:

| State | Visual |
|-------|--------|
| Synced | Green dot + "Last synced: {time}" |
| Pending changes | Orange dot + "X changes pending" |
| Syncing | Animated spinner + "Syncing..." |
| Conflict | Red dot + "X conflicts" (tappable → resolution UI) |
| Offline | Gray dot + "Offline — changes saved locally" |
| Error | Red dot + "Sync error — tap to retry" |
