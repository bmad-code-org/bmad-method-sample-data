# FieldCheck — Offline-First Commercial Building Inspection App

## Problem
Commercial building inspectors spend hours in concrete basements, rooftop mechanical rooms, and underground garages where cellular signal drops out completely. Today they juggle paper clipboards or generic note apps on site, shoot dozens of unlinked photos on their camera roll, and lose 60–90 minutes back at the office matching photos to checklist items and assembling a client PDF. Dropped drafts and orphaned photos regularly force repeat site visits.

## Primary Users
- **Field Inspector (primary):** Walks commercial properties (HVAC, electrical, fire/life-safety, roof/envelope) on a tablet or phone, often one-handed in dim light with zero connectivity. Needs fast checklist tapping, photo evidence bound directly to findings, and zero risk of data loss on tab reload or battery drop.
- **Property Manager / Client (secondary):** Receives the finished PDF handoff report via email or download link; cares about clear severity grouping, exact location labels, and legible annotated photos—never logs into the app.
- **Inspection Firm Admin (secondary):** Maintains reusable checklist templates and reviews completed reports after sync.

## Core Behaviors

### 1. Inspection Setup & Template Snapshot
- Start an inspection from a reusable template (e.g., *Quarterly Fire & Life Safety*, *Commercial Roof Envelope*) and capture property metadata: site name, address, building ID, inspector name, inspection date, and access/weather notes.
- Freeze an immutable snapshot of the selected template into the inspection record at creation time so later template revisions never mutate active or historical inspections.

### 2. Fast Checklist Execution
- Organize items into collapsible sections with live progress counters (`14/18 complete`).
- Support four item states: `Pass`, `Fail`, `N/A`, and `Uninspected`, switchable in a single tap, with an optional short inline note.
- Marking an item `Fail` surfaces a non-blocking quick-action to attach or link a deficiency record immediately.

### 3. Photo Evidence & Non-Destructive Markup
- Capture photos directly from the device camera or local file picker onto any checklist item or deficiency.
- Resize and compress locally on capture (max 2048px long edge, ~80% JPEG quality, plus a 320px grid thumbnail) to stay fast and storage-safe.
- Support lightweight non-destructive callout markup (arrow, circle, short text label) stored as vector overlay metadata over the original captured photo so annotations remain editable until submission.

### 4. Deficiency Tagging & Review
- Each deficiency captures:
  - `title` and `severity` (`Critical`, `Major`, `Minor`, `Observation`)
  - `location_tag` (e.g., `B1 Mechanical Room - Panel C`)
  - `recommended_action` and optional `due_window`
  - 1–N linked photos and optional back-reference to the triggering checklist item
- Provide a dedicated **Deficiencies Summary** view sorted by severity (`Critical` -> `Observation`) for fast end-of-walkthrough sign-off.

### 5. Offline-First Persistence & Idempotent Sync Queue
- Persist every edit and photo blob immediately to IndexedDB; hard-reloading or closing the browser in airplane mode loses zero state.
- Maintain a visible sync badge per inspection (`Local Only`, `Syncing`, `Synced`, `Sync Failed — Retry`) and per-blob upload progress.
- On reconnect, upload inspection payloads and photo blobs idempotently using client-generated UUIDs and SHA-256 content checksums. Never mark an inspection `Synced` until every referenced photo blob is confirmed stored.

### 6. Deterministic PDF Handoff Report
- Generate a clean, paginated client PDF on demand—both offline in the browser (draft or final) and server-side after sync with matching layout:
  - Cover summary: property metadata, inspector, timestamp, and pass/fail/N/A totals by section.
  - Deficiency register: grouped by severity with location tags, recommended actions, and embedded annotated photos.
  - Checklist appendix: compact tabular record of every section, item status, and note.

## Hard Boundaries & Technical Constraints
- **Zero-signal resilience:** Every step from creating a new inspection through generating a draft PDF must work in full airplane mode after initial PWA shell load (Service Worker + IndexedDB).
- **Single-owner draft concurrency:** One inspector owns an active draft until marked `Submitted`. Submitted inspections are immutable; post-submission corrections create a linked addendum rather than overwriting history.
- **Storage quota guard:** Query browser storage estimates, display a clear warning banner above 75% usage, block silent corruption on quota exhaustion, and offer one-tap local eviction of already-`Synced` inspections.
- **Field ergonomics:** Minimum 44x44px touch targets, high-contrast light/dark modes for outdoor glare and dark mechanical rooms, and zero hover-only controls.
- **Bounded report size:** A 20-photo inspection PDF must remain under 15 MB without unreadable image compression.

## Non-Goals (v1)
- No CAD, floor-plan pin drop, or BIM model viewer.
- No real-time multi-inspector simultaneous editing of the same active inspection.
- No client portal login, maintenance work-order ticketing, or billing/ERP integration.
- No native App Store / Play Store binaries (installable mobile/tablet web app only).

## Verification Signal
- **Offline continuity:** Load app, enable airplane mode, create an inspection, mark 15 checklist items, log 4 deficiencies across all severities with 6 annotated photos, hard-reload the tab, and verify 100% of state, annotations, and images survive intact.
- **Interrupted sync idempotency:** Reconnect, start sync, abort the network mid-upload after 3 of 6 photos, resume, and verify the server holds exact counts with zero duplicate inspections or orphaned blobs.
- **PDF layout & fidelity:** Export PDF while offline and verify cover counts match checklist state, deficiencies sort `Critical` -> `Major` -> `Minor` -> `Observation`, no photo or caption clips across page breaks, and size stays under 15 MB for 20 photos.
- **Template immutability:** Modify a template after starting an inspection and confirm the active inspection keeps its original items untouched.
- **Quota safety:** Simulate storage quota pressure and verify the warning surfaces cleanly before write failure with zero corrupted drafts.
