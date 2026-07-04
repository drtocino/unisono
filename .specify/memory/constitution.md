<!--
=== Sync Impact Report ===
Version change: 0.0.0 → 1.0.0
Modified principles: N/A (initial creation)
Added sections:
  - Core Principles (8 principles: I–VIII)
  - Architectural Boundaries
  - Code Quality & Development Workflow
  - Governance
Removed sections: N/A
Templates requiring updates:
  - .specify/templates/plan-template.md — ✅ reviewed, compatible
  - .specify/templates/spec-template.md — ✅ reviewed, compatible
  - .specify/templates/tasks-template.md — ✅ reviewed, compatible
Follow-up TODOs: None
-->

# Unisono Constitution

## Core Principles

### I. Offline-First Architecture (NON-NEGOTIABLE)

Musicians perform in venues with unreliable or nonexistent internet connectivity.
Every feature MUST function fully without a network connection. Online connectivity
is an enhancement, never a prerequisite.

- All user-facing data (sheets, chords, songbooks, setlists) MUST be persisted to
  local storage before any network synchronization is attempted.
- The application MUST boot and render content from the local data store with zero
  network round-trips. Cold-start to interactive content MUST NOT depend on any
  remote API response.
- Network failures MUST be silent to the user during active use. The system MUST
  queue mutations locally and synchronize opportunistically when connectivity
  resumes.
- Every data-writing operation MUST follow a **write-local-first, sync-later**
  pattern. No write path may block on network availability.
- Background sync MUST be non-blocking, battery-aware, and cancellable. It MUST
  NOT degrade foreground UI performance.
- All sync state (pending, synced, conflict) MUST be inspectable by the user
  through a non-intrusive status indicator, never through modal interruptions.

**Rationale**: A musician on stage cannot tolerate a loading spinner. The app must
be as reliable as a printed songbook—always available, always readable.

### II. Conflict-Free Collaborative State Synchronization

Multiple musicians will edit shared songbooks, setlists, and annotations
concurrently, often from disconnected devices that later reconnect.

- All shared mutable state MUST be modeled using **Conflict-free Replicated Data
  Types (CRDTs)** or an equivalent mathematically convergent merge strategy.
  Ad-hoc last-write-wins is PROHIBITED for structured musical content.
- The system MUST guarantee **eventual consistency**: all replicas that have
  received the same set of updates MUST converge to an identical state, regardless
  of the order updates were received.
- Merge operations MUST be commutative, associative, and idempotent. Every merge
  function MUST have a formal proof or exhaustive property-based test suite
  demonstrating these properties.
- Operational transforms or CRDT operations MUST preserve **musical semantics**:
  merging two edits to the same measure MUST NOT produce an invalid chord
  progression, orphaned lyrics, or structurally broken notation.
- Each document MUST maintain a **causal history** (vector clock, Lamport
  timestamp, or Hybrid Logical Clock) so the system can detect concurrent edits
  and apply deterministic conflict resolution without user intervention.
- When automatic resolution is impossible (e.g., two users rewrite the same lyric
  line to different text), the system MUST surface a **structured conflict
  resolution UI** that presents both versions side-by-side with musical context,
  never silently discards either version.
- Real-time presence (cursors, active editors) SHOULD be transmitted via an
  ephemeral channel separate from the durable document sync layer. Presence data
  MUST NOT be persisted or affect document state.

**Rationale**: Band members editing a setlist before a gig—possibly offline—must
never lose each other's work. Convergence must be guaranteed by the data model,
not by hope.

### III. High-Performance UI Rendering (NON-NEGOTIABLE)

Musicians scroll through lyrics and chord charts during live performances. Any
frame drop, layout shift, or rendering stall is a missed note.

- All scrollable content views (lyrics, chord charts, sheet music) MUST render at
  a sustained **60 fps** (16.67ms per frame budget). On ProMotion/high-refresh
  displays, the target is the display's native refresh rate.
- List and scroll views MUST use **virtualized/recycled rendering**. Only visible
  items plus a configurable%.offscreen buffer MUST be in the render tree. Rendering
  the full document into the DOM/view hierarchy is PROHIBITED.
- Layout calculations for musical notation (chord positioning above lyrics, bar
  lines, repeat markers) MUST be performed on a **background thread** or during
  an off-screen preparation pass. The main/UI thread MUST NOT perform complex
  layout math during scroll events.
- Image and asset decoding (e.g., scanned sheet music, album art) MUST happen
  asynchronously. Decoded assets MUST be cached in a size-bounded memory cache
  with LRU eviction.
- Auto-scroll (teleprompter mode) MUST use hardware-accelerated animation APIs
  (e.g., `CADisplayLink` on iOS, `Choreographer` on Android, `requestAnimationFrame`
  on web). Timer-based scroll is PROHIBITED.
- Font rendering for lyrics and chords MUST use pre-measured glyph metrics.
  Dynamic text measurement during scroll callbacks is PROHIBITED.
- All rendering-critical code paths MUST be profiled under instrumentation (e.g.,
  Instruments on iOS, Android GPU Profiler, Chrome DevTools Performance) during
  code review. Pull requests adding or modifying scroll-path code MUST include
  profiling evidence that the 60fps budget is maintained.

**Rationale**: This is a performance instrument, not a social feed. Frame drops are
audible mistakes when lyrics scroll past at the wrong moment.

### IV. Mobile-First Accessibility & Stage Readability

The primary use environment is a dark stage, a bright outdoor festival, or a dimly
lit rehearsal room. The UI MUST be legible in all conditions without adjustment.

- The default theme MUST be a **high-contrast dark mode** optimized for OLED/AMOLED
  displays. A light/high-contrast mode MUST also be available. The user MUST be
  able to switch instantly without restarting the app.
- All text rendering MUST meet **WCAG 2.1 AAA contrast ratios** (7:1 for normal
  text, 4.5:1 for large text) in both themes. Contrast compliance MUST be
  validated in automated UI tests.
- Minimum touch target size MUST be **48×48dp** (Android) / **44×44pt** (iOS) per
  platform guidelines. Interactive elements in performance mode (page turn, scroll
  speed) SHOULD be larger (≥64dp/pt) to accommodate tapping with a pick hand or
  while holding an instrument.
- Typography MUST support **user-configurable font size** (minimum 12pt to maximum
  72pt) for lyrics and chord symbols. The layout MUST reflow gracefully at all
  sizes without horizontal scrolling or clipping.
- All interactive controls MUST be fully operable via **screen readers**
  (VoiceOver, TalkBack) with meaningful labels. Musical content MUST have semantic
  annotations (e.g., "Verse 1, Chord: Am7, Lyric: …").
- Color MUST NOT be the sole means of conveying information (e.g., section
  markers, chord quality). Shape, icon, or text label MUST accompany every
  color-coded indicator.
- A **performance mode / distraction-free mode** MUST be available that strips all
  non-essential UI (menus, toolbars, status bars), maximizes content area, and
  prevents accidental navigation. Exiting performance mode MUST require a
  deliberate multi-step gesture (e.g., long-press + swipe) to prevent accidental
  exit during a show.

**Rationale**: If a guitarist squinting at their phone on a dark stage can't read
the next chord, the app has failed its core mission.

### V. Test-Driven Quality Assurance

Code quality is enforced through automated testing at every layer. Untested code
is unshippable code.

- **Unit tests** MUST cover all pure business logic: CRDT merge functions, chord
  transposition, lyric parsing, setlist ordering, and offline queue management.
  Minimum coverage threshold: **80% line coverage** for business logic modules.
- **Property-based tests** MUST validate all CRDT/merge operations for
  commutativity, associativity, and idempotency.
- **Integration tests** MUST validate the offline→online sync pipeline: write
  offline, reconnect, verify convergence across two or more simulated replicas.
- **UI/Snapshot tests** MUST verify rendering correctness for chord charts and
  lyric layouts at multiple font sizes, orientations, and theme modes.
- **Performance regression tests** MUST assert frame timing budgets on CI. A
  test that scrolls a 500-line chord chart and asserts ≤1% dropped frames MUST
  be included in the CI pipeline.
- No pull request may be merged with failing tests. Flaky tests MUST be quarantined
  and fixed within 48 hours or deleted.

**Rationale**: Musicians depend on this app mid-performance. Bugs are not
inconveniences—they are show-stoppers, literally.

### VI. Data Integrity & Durability

User-created musical content (sheets, annotations, setlists) represents hours of
creative work. Data loss is unacceptable.

- All local writes MUST be **journaled or WAL-protected** (e.g., SQLite WAL mode).
  A crash or force-quit at any point MUST NOT corrupt the local database.
- The sync protocol MUST implement **exactly-once delivery semantics** or be
  idempotent such that duplicate delivery produces no side effects.
- Deleted content MUST be **soft-deleted** with a minimum 30-day recovery window
  before permanent purge. The user MUST be able to restore deleted items from
  within the app.
- All data migrations (schema changes, format upgrades) MUST be **backward-
  compatible** or include a tested rollback path. Forward-only migrations that
  cannot be reversed are PROHIBITED without explicit governance approval.
- Export functionality MUST support at least one **open, non-proprietary format**
  (e.g., MusicXML, ChordPro, PDF) so users are never locked into the platform.

**Rationale**: A musician's songbook is their professional library, accumulated
over years. Losing it is losing their repertoire.

### VII. Security & Privacy by Default

Musical content may include unpublished compositions, proprietary arrangements,
or personal annotations. Privacy is non-negotiable.

- All data in transit MUST be encrypted with **TLS 1.3** minimum. Certificate
  pinning SHOULD be implemented for first-party API endpoints.
- All data at rest on-device MUST be encrypted using platform-provided keystores
  (Keychain on iOS, Keystore on Android).
- Authentication tokens MUST be stored in secure, hardware-backed storage. Tokens
  MUST NOT be logged, included in crash reports, or persisted in plain text.
- Shared songbooks MUST implement **granular permission controls** (owner, editor,
  viewer). Permission checks MUST be enforced server-side; client-side checks are
  informational only.
- The application MUST NOT collect analytics or telemetry without **explicit,
  informed, opt-in consent**. Default MUST be opted-out.

**Rationale**: An unreleased song shared with a band is a trust contract. The app
must honor that trust architecturally.

### VIII. Simplicity & YAGNI

Complexity is the enemy of reliability. Every abstraction must earn its place.

- No architectural layer, abstraction, or dependency may be introduced without a
  **documented justification** referencing a concrete, current requirement. "We
  might need it later" is not a valid justification.
- Prefer **platform-native APIs** over third-party libraries for core functionality
  (storage, networking, UI rendering). Third-party dependencies MUST be evaluated
  for maintenance health, license compatibility, and binary size impact before
  adoption.
- The dependency tree MUST be audited quarterly. Unused dependencies MUST be
  removed. Dependencies with known CVEs MUST be updated or replaced within 7 days
  of disclosure.
- Feature flags MUST gate all experimental or partially-implemented functionality.
  Incomplete features MUST NOT be reachable by end users in production builds.

**Rationale**: Every unnecessary abstraction is a potential failure point on stage.
Keep it simple, keep it reliable.

## Architectural Boundaries

These boundaries define the structural constraints that all implementations MUST
respect. They are derived from the Core Principles and are enforceable in code
review and CI.

- **Local-first data layer**: The persistence layer MUST be structured as
  `Local Store → Sync Engine → Remote API`. No feature code may call remote APIs
  directly for data that has a local representation. All reads MUST hit the local
  store; all writes MUST go through the local store first.

- **Sync engine isolation**: The synchronization engine MUST be a self-contained
  module with no dependencies on UI or feature code. It MUST expose a
  message-based interface (operations in, acknowledgments out). Feature code
  MUST NOT import sync internals.

- **Rendering pipeline separation**: Layout computation, asset decoding, and data
  transformation MUST NOT execute on the main/UI thread. The rendering pipeline
  MUST follow a `Prepare (background) → Commit (main thread) → Render (GPU)`
  flow.

- **Platform abstraction boundary**: Shared business logic (CRDT operations,
  chord transposition, data models) MUST be platform-agnostic. Platform-specific
  code (UI rendering, storage drivers, OS integration) MUST be isolated behind
  defined interfaces. Swapping the platform layer MUST NOT require changes to
  business logic.

- **Feature module boundaries**: Each feature (songbook management, live
  performance view, collaboration, transposition) MUST be encapsulated in its own
  module with explicit public API boundaries. Cross-feature dependencies MUST go
  through defined interfaces, never through internal implementation details.

## Code Quality & Development Workflow

- All code MUST pass linting (language-appropriate static analysis) and formatting
  checks before commit. CI MUST reject non-conforming code.
- All public APIs (functions, classes, modules) MUST have documentation comments
  explaining purpose, parameters, return values, and error conditions.
- Commit messages MUST follow **Conventional Commits** format
  (`type(scope): description`). Allowed types: `feat`, `fix`, `perf`, `refactor`,
  `test`, `docs`, `chore`, `ci`.
- Code review is MANDATORY for all changes. Self-merges are PROHIBITED. Every
  review MUST include a **constitution compliance check** verifying alignment with
  the principles defined herein.
- Performance-sensitive code paths (rendering, sync, local I/O) MUST include
  inline comments marking them as `// PERF-CRITICAL` so reviewers and profiling
  tools can identify them.
- Error handling MUST be explicit. Silent catch-and-ignore blocks are PROHIBITED.
  All caught exceptions MUST be logged with context or re-thrown. The user MUST
  receive meaningful feedback when an operation fails.

## Governance

This constitution is the supreme governing document for the Unisono project. All
implementation decisions, code reviews, architectural proposals, and feature
specifications MUST comply with the principles defined herein.

- **Supremacy**: In any conflict between this constitution and other project
  documentation, this constitution prevails. Feature specs, plans, and task lists
  MUST be validated against these principles before implementation begins.
- **Amendment procedure**: Any modification to this constitution requires:
  1. A written proposal documenting the change, rationale, and impact assessment.
  2. Review by at least one other team member or stakeholder.
  3. A migration plan for any existing code or documentation affected by the change.
  4. An updated version number following semantic versioning (see below).
- **Versioning policy**: Constitution versions follow **SemVer**:
  - MAJOR: Removal or backward-incompatible redefinition of a principle.
  - MINOR: Addition of a new principle or material expansion of existing guidance.
  - PATCH: Clarifications, wording improvements, typo fixes.
- **Compliance review**: Every pull request review MUST include a checkbox or
  section confirming: "This change complies with the Unisono Constitution v1.0.0."
  Non-compliant changes MUST document the specific principle being violated and
  obtain governance approval before merge.
- **Periodic review**: The constitution MUST be reviewed at least once per quarter
  to ensure principles remain relevant and aligned with project evolution.

**Version**: 1.0.0 | **Ratified**: 2026-07-03 | **Last Amended**: 2026-07-03
