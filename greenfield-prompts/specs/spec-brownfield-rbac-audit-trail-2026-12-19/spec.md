# Tamper-Evident RBAC Audit Trail & Compliance Exports (Brownfield Spec)

## Context & Problem
Meridian Ops is an existing multi-tenant B2B SaaS platform (Node/TypeScript API, React admin panel, PostgreSQL 15) managing tenant access via existing `organizations`, `users`, `roles`, `role_permissions`, and `memberships` tables. Today, role grants, revocations, custom permission edits, and SCIM/SSO group-to-role mapping changes overwrite rows in place with only an `updated_at` timestamp. Enterprise prospects undergoing SOC 2 Type II and ISO 27001 audits are blocking deals unless org admins can inspect an immutable, tamper-evident history of every RBAC change and export auditor-ready CSV/JSON bundles on demand.

## Primary Users
- **Org Security Admin (primary):** Investigates who granted or revoked privileges, filters events in *Settings -> Security -> Audit Log*, and triggers date-bounded compliance exports for auditors.
- **External Auditor (indirect):** Receives exported CSV/JSON files alongside a verification manifest and needs deterministic evidence that no entries were altered, reordered, or deleted inside the exported range.
- **Internal Support / SRE (secondary):** Runs chain-integrity verification during incident response without gaining permission to edit or delete tenant audit history.

## Core Behaviors

### 1. Transactional Capture Across All RBAC Mutation Paths
- Every RBAC mutation writes a row to a new `rbac_audit_events` table **inside the same PostgreSQL transaction** as the underlying state change; if the audit insert fails, the RBAC change rolls back.
- Covered event actions: `member.role_granted`, `member.role_revoked`, `member.removed`, `role.created`, `role.permissions_updated`, `role.deleted`, `sso.role_mapping_updated`, and `scim.role_synced`.
- Uniform capture schema: `org_id`, monotonic per-org `seq`, `occurred_at` (UTC), `actor_type` (`user`, `api_key`, `scim`, `system`), `actor_id`, `actor_label` (snapshot at write time), `target_type`, `target_id`, `action`, canonical `before_state` / `after_state` diff, `request_id`, and `source_ip`.
- Must cover all entry points: Admin UI endpoints, public REST API, SCIM sync worker, and internal admin CLI/backfill jobs.

### 2. Per-Tenant Tamper-Evident Hash Chain
- Each row stores `prev_hash` (SHA-256 hex of `seq - 1` for that `org_id`, or literal `"GENESIS"` for `seq = 1`) and `entry_hash = SHA256(canonical_json(org_id, seq, occurred_at, actor, target, action, before_state, after_state, prev_hash))`.
- Serialize writes per tenant using a lightweight `org_audit_chain_heads` row lock (`SELECT ... FOR UPDATE`) so concurrent RBAC edits within one org produce gap-free sequences without blocking other tenants.

### 3. Legacy Baseline Genesis Snapshot
- Existing tenants already have live `memberships` and custom `roles` with no prior event history.
- Provide an idempotent enablement/backfill script that seeds `seq = 1` with an explicit `audit.baseline_snapshot` event capturing current active role assignments, giving auditors a clear continuity boundary for pre-existing access.

### 4. Admin Panel Audit Viewer
- Add a *Security -> Audit Log* tab inside the existing React Settings UI, gated strictly to `org_owner` and `security_admin` roles.
- Support keyset/cursor pagination and filters by date range, action type, actor, and target user/role, with an expandable side-by-side before/after permission diff.

### 5. Streaming CSV/JSON Compliance Exports + Verification Manifest
- Allow admins to export any filtered or full date range in `CSV` or `NDJSON/JSON` format.
- Stream rows directly from PostgreSQL to output/object storage (no buffering entire result sets in Node heap); sanitize CSV cells against spreadsheet formula injection (`=`, `+`, `-`, `@`).
- Package exports with a sidecar `manifest.json` recording `org_id`, filter bounds, `first_seq`, `last_seq`, `row_count`, `chain_head_hash`, and `payload_sha256`.
- Exports over 10,000 rows run asynchronously and deliver a short-lived signed download URL.

### 6. Chain Integrity Verifier
- Provide an internal CLI and admin-authorized verification endpoint that recomputes every `entry_hash` and `prev_hash` across an org's sequence range and returns either `VALID` (with verified range and head hash) or the exact first failing `seq` and defect type (`hash_mismatch`, `prev_hash_broken`, `sequence_gap`).

## Hard Boundaries & Brownfield Constraints
- **Existing schema touchpoints:** Integrate alongside existing `organizations`, `users`, `roles`, `role_permissions`, and `memberships` tables without altering existing primary keys or breaking existing API response payloads.
- **Phased zero-downtime rollout:**
  1. Ship additive tables (`rbac_audit_events`, `org_audit_chain_heads`) and append-only trigger/grants.
  2. Deploy dual-writing API + SCIM workers behind a per-org feature flag (`rbac_audit_enabled`) while old replicas drain.
  3. Run the idempotent baseline snapshot backfill per org, enable enforcement, and expose the Audit Log tab + export endpoints.
- **Database-level append-only enforcement:** Grant the runtime application DB role `INSERT` and `SELECT` only on `rbac_audit_events` (no `UPDATE`/`DELETE`), backed by a PostgreSQL `BEFORE UPDATE OR DELETE` trigger that raises an exception even for elevated app sessions.
- **Strict multi-tenant isolation:** Every query, lock, sequence, hash chain, and export is scoped by `org_id` at both authorization middleware and SQL predicate layers; tenant A can never read, lock, or affect tenant B's chain.
- **Zero secret leakage:** Audit diffs must never store session tokens, API key secrets, SCIM bearer tokens, or password hashes—only stable IDs, display labels/emails at event time, and permission slugs.

## Non-Goals (v1)
- No general application-wide CRUD or read-access audit logging (RBAC mutations only).
- No real-time SIEM forwarding (Splunk, Datadog, S3 streaming) or outbound audit webhooks.
- No external blockchain anchoring or third-party timestamp authority notarization.
- No UI or API capability to edit, redact, or delete individual audit entries (tenant offboarding erasure is handled separately).

## Verification Signal
- **Tamper detection:** Write 20 RBAC events for a tenant, mutate 1 character in `after_state` on `seq = 7` via a superuser DB session, run the verifier, and confirm it reports `seq = 7` (`hash_mismatch`) and the downstream chain break.
- **Concurrency & tenant isolation:** Fire 50 concurrent role mutations across 2 tenants; verify each tenant gets contiguous `seq` `1..N`, zero deadlocks, unbroken independent chains, and zero cross-tenant records returned when queried by either org's admin.
- **Mutation coverage & rollback atomicity:** Trigger role edits via Admin UI API, REST API key, and SCIM sync; confirm uniform event rows and verify that forcing an audit insert failure rolls back the role change completely.
- **Streaming export under memory cap:** Export 50,000 rows in CSV and JSON under a 256 MB worker heap limit; verify bounded RSS, formula-injection escaping, and exact `manifest.json` `payload_sha256` match.
- **Append-only DB enforcement:** Attempt `UPDATE` and `DELETE` on `rbac_audit_events` using the runtime application DB credentials and confirm PostgreSQL rejects both operations.
