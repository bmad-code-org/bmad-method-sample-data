---
id: 1
type: story
title: "Search and filter budget category notes from the Budget view"
parent: none
covers: []
after: []
refined: true
hitl: false
risk: low
---

# Search and filter budget category notes from the Budget view

## Description

Actual lets users attach markdown notes to budget categories (`Notes` / `NotesButton` in `packages/desktop-client` backed by `notes` in `packages/loot-core`), but once a budget has dozens of categories across multiple groups, finding a note ("which category did I note the annual HOA fee under?") requires hovering or clicking through categories one by one.

Add a lightweight note-search query handler in `loot-core` and surface category-note matches in the existing Budget view / Command Bar without altering the `notes` SQLite schema or CRDT sync format.

## Requirements

Verify: unit tests in `packages/loot-core` verify case-insensitive note search, empty/whitespace query handling, and exclusion of deleted/archived categories; UI component tests in `packages/desktop-client` verify match rendering and navigation; `yarn build:browser` and workspace lint/typecheck pass.

- **REQ-01:** When a caller invokes the category-note search handler with a non-empty query string, `loot-core` shall return matching active budget categories with their category ID, category name, group name, and matched note snippet.
- **REQ-02:** `loot-core` shall perform case-insensitive substring matching on category notes and return an empty list when the query is empty or whitespace-only.
- **REQ-03:** If a note belongs to a tombstoned (deleted) category, `loot-core` shall exclude it from search results.
- **REQ-04:** When a user searches from the Budget view or `CommandBar`, `desktop-client` shall display matching category notes and focus/open the selected category when chosen.
- **REQ-05:** If no category notes match the query, `desktop-client` shall show a clear empty state without throwing or breaking existing search behavior.

## Boundaries

- Must not change: the `notes` database table schema, CRDT message format, or existing `notes-save` / `notes-get` handlers.
- Out of scope: full-text search across transaction memos, regex queries, or mobile client UI changes.
