# Feature Specification: Worship Music Toolkit

**Feature Branch**: `001-worship-music-toolkit`

**Created**: 2026-07-04

**Status**: Draft

**Input**: User description: "A mobile application for a Christian worship environment serving as a toolkit for musicians and singers—functioning as an editable sheet music viewer, editable chord chart tool, and editable lyric songbook. Users create groups and build shared playlists for worship services. Cloud synchronization of shared playlists and edits allows users to pull/download the latest updates made by group members via manual refresh or syncing when opening a playlist, without requiring a live real-time connection."

## Clarifications

### Session 2026-07-04

- Q: Does a shared playlist have distinct lifecycle states (always editable, finalizable, or full draft→finalized→archived)? → A: Finalizable — a playlist can be "locked" by the Owner or an Editor to prevent further edits; can be unlocked to edit again. No formal archived state. Old playlists remain accessible and can be duplicated for reuse.
- Q: What are the expected upper bounds for group size and playlist length? → A: Up to 50 members per group and up to 30 songs per playlist. Covers large worship teams including rotational musicians, choir leads, and AV volunteers. 30 songs provides headroom for retreats/conferences beyond typical 4–8 song services.
- Q: Should sheet music import support only local files, platform file pickers, or direct cloud integrations? → A: Platform-native file pickers (OS document picker surfaces iCloud, Google Drive, Dropbox, etc. natively) plus the app's own first-party cloud API as a storage and sync backend. No app-level integrations with third-party cloud services.
- Q: Which open export format(s) should the app support (per Constitution Principle VI)? → A: ChordPro for chord charts, plain text for lyrics, MusicXML for sheet music interchange, and PDF as a universal export for all formats.
- Q: Is the app English-only or multi-language? → A: English-only at launch, but i18n-ready. All UI strings externalized into resource files from day one so adding languages is a translation task, not an engineering rewrite.

## User Scenarios & Testing *(mandatory)*

### User Story 1 — Personal Songbook Management (Priority: P1)

A musician opens the app for the first time and begins building their personal library of worship songs. They can add songs in any of the three supported formats—sheet music, chord charts, or lyrics—and organize them into personal collections. This is the foundational action every user takes before any collaboration happens.

**Why this priority**: Without a personal library, no other feature has value. Every collaborative workflow depends on users having songs to share. This is the atomic unit of the entire product.

**Independent Test**: A single user with no internet connection can create, edit, organize, and retrieve songs in all three formats from their personal library.

**Acceptance Scenarios**:

1. **Given** a new user has installed the app, **When** they tap "Add Song," **Then** they are presented with options to create a new song as sheet music, a chord chart, or a lyric sheet, and can begin entering content immediately.
2. **Given** a user has created a song as a chord chart, **When** they view it later, **Then** all chord symbols, section labels, and lyrics are displayed exactly as entered, with no data loss.
3. **Given** a user has 50+ songs in their library, **When** they search by title, artist, or keyword, **Then** matching results appear as they type, with results visible within 1 second.
4. **Given** a user wants to organize their songs, **When** they create a personal collection (e.g., "Sunday Favorites"), **Then** they can add and remove songs from the collection, reorder them, and rename the collection at any time.
5. **Given** a user is in a venue with no internet connection, **When** they access their library, **Then** all songs and collections are fully available and editable without any degradation in functionality.

---

### User Story 2 — Chord Chart Editing (Priority: P1)

A worship leader creates and edits chord charts for songs, placing chord symbols above the correct lyric syllables, defining song sections (Intro, Verse, Chorus, Bridge, Outro, etc.), and annotating performance cues. The editor must feel natural and efficient for musicians who think in terms of chord progressions and song structure.

**Why this priority**: Chord charts are the most commonly used format in worship band settings. This is the primary creation tool the majority of users will interact with daily.

**Independent Test**: A user can create a chord chart from scratch, edit every element, and view the rendered result in a readable performance layout—all offline.

**Acceptance Scenarios**:

1. **Given** a user is creating a new chord chart, **When** they type lyrics and place chord symbols above specific syllables, **Then** the chords remain anchored to the correct syllable positions even when lyrics are edited or reflowed.
2. **Given** a chord chart contains sections (Verse 1, Chorus, Bridge), **When** the user reorders sections or duplicates a section, **Then** the structural changes are reflected immediately and all chord-lyric alignments within those sections are preserved.
3. **Given** a user adds a performance annotation (e.g., "ritardando," "key change to E," "drums enter"), **When** the chord chart is rendered for performance view, **Then** the annotations appear inline at the marked positions, visually distinct from chords and lyrics.
4. **Given** a user wants to transpose a chord chart, **When** they select a new key, **Then** all chord symbols are transposed correctly (respecting enharmonic conventions) and the display updates instantly.
5. **Given** a chord chart is viewed on a small phone screen in dark conditions, **When** the user enters performance mode, **Then** chords and lyrics are rendered in a high-contrast, large-font layout that fills the available screen width without horizontal scrolling.

---

### User Story 3 — Lyric Songbook Editing (Priority: P1)

A singer or worship leader creates and edits a lyrics-only view of songs, organized with clear section markers, for use during worship services. This format strips away musical notation to provide a clean, distraction-free text view suitable for vocalists and projection.

**Why this priority**: Vocalists and worship leaders who do not read music need a dedicated, clean format. This serves a distinct user segment from the chord chart and is equally foundational.

**Independent Test**: A user can create a lyrics-only entry, format it with sections, and read it in performance mode—all offline.

**Acceptance Scenarios**:

1. **Given** a user is creating a lyric entry, **When** they type lyrics and mark sections (Verse, Chorus, Bridge, Tag), **Then** each section is clearly labeled and visually separated in the rendered view.
2. **Given** a user is editing lyrics, **When** they add, remove, or reorder lines within a section, **Then** the changes are saved automatically and reflected immediately in the display.
3. **Given** a lyric entry exists, **When** the user enters performance mode, **Then** only the lyrics and section labels are displayed in a large, high-contrast format with no editing controls, menus, or toolbars visible.
4. **Given** a user has lyrics with repeated sections, **When** they mark a section for repetition (e.g., "Chorus ×3"), **Then** the performance view shows the repetition indicator clearly without duplicating the full text.
5. **Given** a user is performing and needs to navigate quickly, **When** they tap a section label in the table of contents or section navigator, **Then** the view scrolls instantly to that section.

---

### User Story 4 — Sheet Music Viewing & Annotation (Priority: P2)

A musician imports or creates sheet music (standard musical notation) and annotates it with personal performance notes—dynamics markings, fingerings, cue reminders, or highlighted passages. This caters to classically trained musicians, pianists, and orchestral players in worship settings.

**Why this priority**: While chord charts and lyrics serve the majority, pianists and instrumentalists in larger worship teams rely on standard notation. This extends the app's reach to the full worship band but is secondary to the more universally used formats.

**Independent Test**: A user can import a sheet music file, view it rendered correctly, add personal annotations, and read it in performance mode—all offline.

**Acceptance Scenarios**:

1. **Given** a user has a sheet music file (e.g., PDF or image), **When** they import it into the app, **Then** the file is stored locally and rendered at full fidelity, supporting pinch-to-zoom and page navigation.
2. **Given** a user is viewing imported sheet music, **When** they add a handwritten or typed annotation (e.g., circling a dynamic marking, writing "watch conductor here"), **Then** the annotation is saved as an overlay that does not alter the underlying sheet music file.
3. **Given** a user has annotated sheet music, **When** they toggle annotations on/off, **Then** they can view the clean original or the annotated version without data loss to either layer.
4. **Given** sheet music spans multiple pages, **When** the user enters performance mode and enables auto-scroll, **Then** the music scrolls at a configurable, steady tempo-linked pace using smooth, hardware-accelerated animation.
5. **Given** a user is viewing sheet music, **When** they adjust the display settings (zoom level, brightness override, contrast), **Then** the sheet music remains sharp and legible at all zoom levels without pixelation artifacts on standard-resolution content.

---

### User Story 5 — Group Creation & Member Management (Priority: P2)

A worship leader creates a group (e.g., "Grace Community Worship Team") and invites team members to join. The group serves as the collaboration boundary—all shared playlists and edits are scoped to a group. Members have roles that determine their editing permissions.

**Why this priority**: Collaboration is the core differentiator, but it depends on having content to share (P1 stories). Groups are the container for all collaborative features and must be established before playlist sharing can occur.

**Independent Test**: A user can create a group, invite members via a shareable code or link, and manage membership and roles—with the group persisting locally even when offline.

**Acceptance Scenarios**:

1. **Given** a user wants to create a team, **When** they tap "Create Group" and enter a group name, **Then** the group is created with the user as the Owner/Admin, and a shareable invite code or link is generated.
2. **Given** a user has received an invite code, **When** they enter the code in the app, **Then** they are added to the group and can see the group's name and existing shared playlists (after syncing).
3. **Given** a group Owner is managing members, **When** they view the member list, **Then** they see each member's name, role (Owner, Editor, Viewer), and the date they joined.
4. **Given** a group Owner wants to change a member's permissions, **When** they change a member's role from Viewer to Editor, **Then** that member can now edit shared playlists and songs within the group upon their next sync.
5. **Given** a group Owner wants to remove a member, **When** they remove the member, **Then** that person loses access to the group's shared playlists upon their next sync, but retains any personal copies of songs they had saved to their own library.
6. **Given** a user is offline, **When** they view a group they previously synced, **Then** they see the group's member list and shared playlists as of the last successful sync, with a clear indicator showing the last sync timestamp.

---

### User Story 6 — Shared Playlist Creation & Arrangement (Priority: P2)

A worship leader builds a shared playlist (setlist) for an upcoming Sunday service within a group. The playlist is an ordered sequence of songs drawn from the group's shared library, arranged in the order they will be performed. Multiple authorized members can contribute to and edit the playlist.

**Why this priority**: The shared playlist is the culminating collaborative artifact—it's what the band uses on Sunday morning. It ties together individual songs, group membership, and synchronization into the core use case.

**Independent Test**: An Editor creates a playlist within a group, adds songs, reorders them, and the playlist is viewable in the correct order by all group members after they sync.

**Acceptance Scenarios**:

1. **Given** a group Editor wants to prepare for a service, **When** they create a new playlist and name it (e.g., "Sunday July 6 — Morning Service"), **Then** the playlist is created within the group, visible to all members upon their next sync.
2. **Given** a playlist exists, **When** an Editor adds songs from the group's shared song library, **Then** each song appears in the playlist in the order added, and can be reordered via drag-and-drop.
3. **Given** a playlist contains 8 songs, **When** the worship leader reorders them to match the service flow (e.g., opening praise → worship → communion → closing), **Then** the new order is saved and reflected for all members upon their next sync.
4. **Given** a playlist is ready for performance, **When** a musician opens it during the service and taps "Start," **Then** the app enters performance mode, displaying the first song in the user's preferred format (chord chart, lyrics, or sheet music) with swipe-to-advance navigation to the next song.
5. **Given** a playlist contains songs in multiple formats, **When** a user opens the playlist, **Then** each song is displayed in the format that user has selected as their preference (e.g., the guitarist sees chord charts, the vocalist sees lyrics), falling back to whichever format is available if their preferred format does not exist for a given song.
6. **Given** a Viewer role member opens a shared playlist, **When** they browse the songs, **Then** they can view all content but cannot add, remove, or reorder songs in the playlist.
7. **Given** a playlist is ready for Sunday's service, **When** the Owner or an Editor taps "Finalize," **Then** the playlist is locked—no member (including Editors) can add, remove, or reorder songs until it is explicitly unlocked. A visual lock indicator is displayed on the playlist.

---

### User Story 7 — Cloud Synchronization of Shared Content (Priority: P2)

A group member syncs their local copy of shared playlists and songs with the cloud to receive the latest edits made by other members. Synchronization is user-initiated (manual refresh) or triggered automatically when the user opens a shared playlist. The system does not require a persistent live connection—sync is a discrete fetch-and-merge operation.

**Why this priority**: Sync is the mechanism that makes collaboration functional across devices and users. Without it, groups and playlists are isolated local artifacts. However, it depends on the existence of content (P1) and groups/playlists (P2) to be meaningful.

**Independent Test**: Two users in the same group each make edits to a shared playlist while offline. When both sync (one after the other), each receives the other's changes, and the playlist converges to a consistent state without data loss.

**Acceptance Scenarios**:

1. **Given** a group Editor has added two songs to a shared playlist while online, **When** another group member opens the playlist and triggers a sync (pull-to-refresh or auto-sync on open), **Then** the two new songs appear in the correct positions within the playlist.
2. **Given** a user has been offline for several days, **When** they reconnect and trigger a sync, **Then** all accumulated changes from other group members (new songs, edited content, reordered playlists) are downloaded and merged into their local copy.
3. **Given** two Editors have both edited the same chord chart while offline—one changing the key, the other adding a bridge section, **When** both sync, **Then** both changes are preserved in the merged result (the key change AND the new bridge section are present) because the edits are to different fields/sections.
4. **Given** two Editors have both edited the same lyric line in a song to different text, **When** both sync, **Then** the system flags this as a conflict and presents both versions to the user, allowing them to choose one, merge them manually, or keep both as alternatives.
5. **Given** a sync is in progress, **When** the user navigates to a different screen or the app loses focus, **Then** the sync continues in the background and completes without data loss.
6. **Given** a sync fails due to network interruption, **When** the user retries, **Then** the sync resumes from where it left off (or restarts gracefully) without duplicating already-synced changes.
7. **Given** a user has pending local changes that have not been synced, **When** they view any screen, **Then** a non-intrusive indicator shows the count or presence of unsynced local changes and the timestamp of the last successful sync.

---

### User Story 8 — Cross-Format Song Linking (Priority: P3)

A worship leader links multiple formats of the same song together—a chord chart, a lyric sheet, and sheet music—so that they are treated as a single logical song with multiple views. When a song is added to a playlist, any linked format is available to each band member based on their preference.

**Why this priority**: This is a quality-of-life enhancement that elevates the user experience from "three separate documents" to "one song, multiple views." It is valuable but not blocking; users can manually manage formats without linking.

**Independent Test**: A user links a chord chart, lyric sheet, and sheet music PDF as one song. When the song is added to a playlist, each band member sees their preferred format automatically.

**Acceptance Scenarios**:

1. **Given** a user has created a chord chart and a lyric sheet for the same song, **When** they select "Link Formats," **Then** both entries are merged under a single song entity with a unified title, artist, and key metadata.
2. **Given** a linked song has three formats, **When** a user views the song, **Then** they see their preferred format with a visible toggle or tab to switch between chord chart, lyrics, and sheet music instantly.
3. **Given** a linked song is added to a shared playlist, **When** a band member with "chord chart" as their preference opens the song, **Then** the chord chart is displayed. Another member with "lyrics" preference sees the lyric sheet for the same song.
4. **Given** a user edits the lyrics in the lyric format of a linked song, **When** they switch to the chord chart format, **Then** the lyrics in the chord chart reflect the same edit (lyrics are shared across linked formats, chords and notation are format-specific).

---

### User Story 9 — Performance Mode Navigation (Priority: P3)

During a live worship service, a musician uses performance mode to navigate through a playlist hands-free or with minimal interaction. The mode supports auto-scroll, page turning via external devices (e.g., Bluetooth foot pedals), and prevents accidental navigation away from the performance view.

**Why this priority**: Performance mode is the culmination of the entire app experience—everything leads to this moment on stage. However, it is an enhancement of the viewing experience, not a prerequisite for core functionality.

**Independent Test**: A user starts a playlist in performance mode, auto-scrolls through a song, advances to the next song via a Bluetooth pedal tap, and cannot accidentally exit performance mode.

**Acceptance Scenarios**:

1. **Given** a user has started a playlist in performance mode, **When** they reach the end of the current song, **Then** a clear visual cue indicates the next song in the playlist with its title and key, and a single tap or pedal press advances to it.
2. **Given** performance mode is active, **When** the user enables auto-scroll, **Then** the content scrolls at a steady, adjustable speed using smooth animation, and the speed can be increased or decreased with simple gestures (e.g., swipe up/down on the edge).
3. **Given** a Bluetooth foot pedal is paired, **When** the user presses the pedal, **Then** the app advances to the next page or next song (configurable), with no perceptible delay.
4. **Given** performance mode is active, **When** the user taps the screen center accidentally, **Then** nothing happens—no menus, no navigation, no mode changes. Exiting performance mode requires a deliberate long-press followed by a confirmation gesture.
5. **Given** performance mode is active and the phone receives a notification, **When** the notification banner appears, **Then** it does not obscure the currently displayed content area (the app requests notification suppression or displays content below the notification area).

---

### Edge Cases

- What happens when a user is removed from a group while they have unsynced local edits to a shared playlist?  
  **Expected**: Local edits are preserved in the user's personal library as a personal copy of the affected songs. The shared playlist is no longer accessible.

- What happens when a song is deleted from the group library while it exists in an active playlist?  
  **Expected**: The song is marked as "unavailable" in the playlist with its title still visible. It is not silently removed. The playlist owner is notified upon their next sync.

- What happens when two users create playlists with the same name in the same group?  
  **Expected**: Both playlists are kept as distinct entities. The system appends a disambiguator (e.g., creator name or timestamp) in the display when names collide.

- What happens when a sync occurs during active editing?  
  **Expected**: Incoming remote changes are staged and applied only after the user finishes their current editing session or explicitly accepts the merge, preventing mid-edit content shifts.

- What happens when a user's device storage is critically low?  
  **Expected**: The app warns the user before storage reaches critical levels and prioritizes retaining user-created content over cached/synced copies. No user data is silently deleted.

- What happens when an Editor tries to edit a finalized (locked) playlist?  
  **Expected**: The system displays a clear message that the playlist is finalized and prevents modifications. The Editor can unlock the playlist if they have Editor or Owner role, then make changes.

## Requirements *(mandatory)*

### Functional Requirements

**Song Management**

- **FR-001**: The system MUST allow users to create songs in three distinct formats: chord chart, lyric sheet, and sheet music (imported images/PDFs).
- **FR-002**: The system MUST allow users to edit song content (lyrics, chords, section structure, annotations) directly within the app for chord charts and lyric sheets.
- **FR-003**: The system MUST allow users to add overlay annotations to imported sheet music without altering the original file.
- **FR-004**: The system MUST persist all song data locally on the device so that every song is accessible and editable without an internet connection.
- **FR-005**: The system MUST support searching songs by title, artist/composer, key, and free-text keyword across all formats.
- **FR-006**: The system MUST allow users to organize songs into personal collections with custom names, with the ability to add, remove, and reorder songs within a collection.

**Chord Chart Editing**

- **FR-007**: The chord chart editor MUST support placing chord symbols above specific syllable positions in lyrics, maintaining chord-to-syllable anchoring when lyrics are edited.
- **FR-008**: The chord chart editor MUST support defining named song sections (Intro, Verse, Pre-Chorus, Chorus, Bridge, Interlude, Outro, Tag, and user-defined custom sections).
- **FR-009**: The chord chart editor MUST support one-tap transposition to any of the 12 chromatic keys, correctly handling sharps, flats, and enharmonic equivalents.
- **FR-010**: The chord chart editor MUST support performance annotations (tempo markings, dynamic changes, cue notes, key changes) that are visually distinct from chord symbols and lyrics.
- **FR-011**: The chord chart editor MUST support reordering, duplicating, and deleting sections without breaking chord-lyric alignments within other sections.

**Lyric Songbook Editing**

- **FR-012**: The lyric editor MUST support structuring songs into labeled sections (Verse, Chorus, Bridge, Tag, and user-defined custom sections) with clear visual separation.
- **FR-013**: The lyric editor MUST support section repetition indicators (e.g., "×2," "×3") that display the instruction without duplicating the full section text.
- **FR-014**: The lyric editor MUST support auto-save, persisting changes continuously so that no user action is required to save.
- **FR-015**: The lyric editor MUST provide a section-based navigation mechanism (table of contents or section jump) for rapid in-song navigation during performance.

**Sheet Music Viewing & Annotation**

- **FR-016**: The system MUST support importing sheet music from image files (JPEG, PNG) and PDF documents via the platform-native file picker (iOS Document Picker, Android Storage Access Framework), which inherently supports cloud storage providers installed on the user's device.
- **FR-017**: The sheet music viewer MUST support pinch-to-zoom with smooth rendering at all zoom levels.
- **FR-018**: The sheet music viewer MUST support multi-page navigation with clear page indicators.
- **FR-019**: The system MUST support typed and freehand annotations on sheet music, stored as a separate overlay layer that can be toggled on/off.
- **FR-020**: The sheet music viewer MUST support auto-scroll at a user-configurable speed for hands-free performance use.

**Group Management**

- **FR-021**: The system MUST allow any user to create a group with a custom name, automatically assigning the creator as the Owner.
- **FR-022**: The system MUST generate a shareable invite mechanism (code, link, or both) that allows other users to join a group.
- **FR-023**: The system MUST support three member roles within a group: Owner (full control including deleting the group), Editor (can add/edit songs and playlists), and Viewer (read-only access to shared content).
- **FR-024**: The Owner MUST be able to change any member's role and remove members from the group.
- **FR-025**: The system MUST allow a user to belong to multiple groups simultaneously.
- **FR-026**: The system MUST display a member list for each group showing member name, role, and join date.
- **FR-027**: When a member is removed from a group, the system MUST revoke their access to shared content upon their next sync while preserving any personal copies of songs they had previously saved to their own library.

**Shared Playlists**

- **FR-028**: Editors and Owners MUST be able to create named playlists within a group, defining an ordered sequence of songs for a worship service.
- **FR-029**: The system MUST allow Editors and Owners to add songs to a playlist from the group's shared library, reorder songs via drag-and-drop, and remove songs.
- **FR-030**: The system MUST allow each user to set a preferred display format (chord chart, lyrics, or sheet music) per group or globally, and display songs in the preferred format when available, falling back to any available format otherwise.
- **FR-031**: Viewers MUST be able to open and read playlists but MUST NOT be able to modify the playlist's structure (add, remove, or reorder songs).
- **FR-032**: Playlists MUST support a metadata header including: playlist name, service date, service type (e.g., "Morning," "Evening," "Special"), and notes/instructions from the worship leader.
- **FR-049**: Owners and Editors MUST be able to finalize (lock) a playlist to prevent further structural modifications. A finalized playlist MUST display a visual lock indicator. Owners and Editors MUST be able to unlock a finalized playlist to resume editing. Viewers MUST NOT be able to lock or unlock playlists.
- **FR-050**: The system MUST support groups with up to 50 members and playlists with up to 30 songs. The system MUST inform the user when these limits are reached and prevent exceeding them.
- **FR-051**: The system MUST provide its own first-party cloud API as the primary backend for storing and synchronizing shared content (songs, playlists, group data). All sync operations (FR-033 through FR-039) MUST operate against this first-party API. The first-party cloud storage is separate from third-party file pickers used for importing.
- **FR-052**: The system MUST support exporting songs in open, non-proprietary formats: chord charts as **ChordPro** format, lyrics as **plain text**, sheet music as **MusicXML**, and all formats as **PDF**. Export MUST be available for individual songs and for entire playlists (as a bundled export).
- **FR-053**: All user-facing UI strings MUST be externalized into platform-standard resource files (not hardcoded). The app launches in English only, but the string architecture MUST support adding new language translations without code changes.

**Cloud Synchronization**

- **FR-033**: The system MUST synchronize shared playlists, shared songs, and member edits via cloud storage, using a discrete sync model (not a persistent live connection).
- **FR-034**: Sync MUST be triggerable by the user via a manual refresh action (e.g., pull-to-refresh gesture) and MUST also trigger automatically when the user opens a shared playlist.
- **FR-035**: The system MUST handle concurrent non-conflicting edits (changes to different fields, sections, or songs) by merging them automatically without user intervention.
- **FR-036**: The system MUST detect conflicting edits (changes to the same content by different users) and present both versions to the user for manual resolution, never silently discarding either version.
- **FR-037**: The system MUST display a persistent, non-intrusive sync status indicator showing: last successful sync timestamp and the presence of unsynced local changes.
- **FR-038**: Sync MUST be resilient to interruption—if a sync is interrupted by network loss or app backgrounding, it MUST resume or restart cleanly without duplicating data or losing changes.
- **FR-039**: All local changes MUST be preserved and functional offline, queued for upload when connectivity is available.

**Performance Mode**

- **FR-040**: The system MUST provide a distraction-free performance mode that hides all editing controls, menus, toolbars, and status bars, maximizing the content display area.
- **FR-041**: Performance mode MUST render content in a high-contrast layout optimized for readability in dark or brightly lit performance environments.
- **FR-042**: Performance mode MUST support auto-scroll at a user-adjustable speed with smooth, hardware-feel animation.
- **FR-043**: Performance mode MUST support external input devices (e.g., Bluetooth foot pedals) for hands-free page turning or song advancement.
- **FR-044**: Exiting performance mode MUST require a deliberate multi-step gesture to prevent accidental exits during live performance.
- **FR-045**: Performance mode within a playlist MUST provide sequential navigation through the playlist's songs, displaying the next song's title and key at transition points.

**Cross-Format Song Linking**

- **FR-046**: The system MUST allow users to link multiple formats (chord chart, lyric sheet, sheet music) of the same song into a single logical song entity with unified metadata (title, artist, key).
- **FR-047**: When a linked song is displayed, the system MUST show the user's preferred format and provide an instant toggle to switch between available linked formats.
- **FR-048**: Edits to shared content (lyrics) in one linked format MUST propagate to other linked formats that display the same content. Format-specific content (chords, notation, annotations) MUST remain independent.

### Key Entities

- **Song**: A musical piece that exists in one or more formats. Has metadata: title, artist/composer, key, tempo (optional), time signature (optional), tags. A song can be personal (owned by a user) or shared (owned by a group).
- **Song Format**: A specific representation of a song—Chord Chart, Lyric Sheet, or Sheet Music. Each format has its own editable content and is independently versioned.
- **Personal Collection**: A user-created grouping of songs for personal organization (e.g., "Favorites," "Christmas Songs"). Not shared.
- **Group**: A collaboration unit representing a worship team. Has a name, a member list (up to 50 members) with roles, a shared song library, and shared playlists.
- **Member Role**: A permission level within a group—Owner, Editor, or Viewer—determining what actions a member can perform on shared content.
- **Playlist (Setlist)**: An ordered list of songs arranged for a specific worship service within a group. Has metadata: name, service date, service type, leader notes, and a locked/unlocked state. A locked playlist prevents structural edits until explicitly unlocked by an Owner or Editor.
- **Annotation**: A user-created overlay on sheet music (typed text or freehand drawing) stored as a separate layer from the underlying document.
- **Sync Event**: A discrete synchronization operation that transfers local changes to the cloud and downloads remote changes to the device, producing a merged local state.
- **Conflict**: A detected collision where two users have edited the same content to different values, requiring manual resolution.

## Success Criteria *(mandatory)*

### Measurable Outcomes

- **SC-001**: A new user can create their first song (in any format) and view it in performance mode within 5 minutes of installing the app, without requiring account creation or internet access.
- **SC-002**: A worship leader can create a group, invite 5 members, and have all 5 members join and access a shared playlist within 10 minutes (assuming all members have internet at the time of joining).
- **SC-003**: A chord chart with 40+ chord placements can be transposed to a new key with the result visible in under 2 seconds.
- **SC-004**: Scrolling through a 200-line lyric sheet or a 10-page chord chart in performance mode maintains visually smooth, stutter-free rendering at all times.
- **SC-005**: A sync operation for a full-size playlist (up to 30 songs, each with ≤5 recent edits) completes within 30 seconds on a standard mobile data connection. A typical playlist (10 songs) completes within 15 seconds.
- **SC-006**: 95% of non-conflicting concurrent edits are merged automatically without user intervention upon sync.
- **SC-007**: The app is fully functional—creating, editing, viewing, and performing from songs—with zero internet connectivity for as long as the user needs.
- **SC-008**: All text content (chords, lyrics, section labels, UI controls) meets WCAG 2.1 AAA contrast ratios in the default dark theme and is readable from arm's length (approximately 60cm) at default font size.
- **SC-009**: 90% of surveyed worship team musicians report that the app is "easy" or "very easy" to use for building a Sunday setlist within their first month of adoption.
- **SC-010**: No user data loss occurs due to sync conflicts—both versions of conflicting edits are always preserved and presented for resolution.

## Assumptions

- Users are musicians and singers in Christian worship settings (church bands, praise teams, choir directors) who range from musically literate (read notation) to chord-and-lyric-only players.
- The app targets mobile phones and tablets as primary devices. Desktop/web access is out of scope for this specification.
- Users may have intermittent or no internet connectivity during rehearsals and services. The app must never require connectivity for core local functionality.
- User authentication is required for cloud synchronization and group features, but the app is usable for personal (non-shared) features without creating an account.
- The sync model is pull-based (user-initiated or on-open), not push-based. Users do not receive live updates while viewing content—they must trigger or open a shared resource to receive changes.
- Sheet music "editing" is limited to annotations overlaid on imported images/PDFs. The app does not include a full musical notation editor (e.g., note-by-note score composition).
- The app does not include audio playback, metronome, or backing track functionality in this version.
- There is no concept of a public or global song library; all songs are created by users or shared within groups. Copyright and licensing management is out of scope.
- The app has its own first-party cloud backend/API for synchronization and shared content storage. Third-party cloud services (Google Drive, iCloud, Dropbox) are accessible only through the platform-native file picker for importing, not through direct app-level integrations.
- A single Owner per group is sufficient for the initial version. Ownership transfer is desirable but not required.
- Group size is capped at 50 members and playlists at 30 songs for this version. These limits may be raised in future versions based on usage patterns.
- Export supports ChordPro, plain text, MusicXML, and PDF. Import of ChordPro and MusicXML files is desirable but not required for the initial version.
- The app launches in English only. All UI strings are externalized for future internationalization. Multi-language support and RTL layouts are out of scope for the initial version but the architecture must not preclude them.
