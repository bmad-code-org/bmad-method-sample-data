---
title: "PartnerHub Architecture Spine"
template: arch-spine
label: "Architecture Spine"
version: 1.0.0
category: delivery
description: "Architecture spine for PartnerHub partner onboarding, deal registration, and payouts."
status: draft
created: "2026-10-22"
updated: "2026-10-29"
---

# PartnerHub Architecture Spine

## Table of Contents

- [Context and inherited invariants](#context-and-inherited-invariants)
- [Design paradigm and boundaries](#design-paradigm-and-boundaries)
- [Invariants and decisions](#invariants-and-decisions)
- [Consistency conventions](#consistency-conventions)
- [Stack](#stack)
- [Capability map](#capability-map)
- [Explicitly deferred decisions](#explicitly-deferred-decisions)

## Context and inherited invariants

This spine governs [initiative-messy-partner-portal.md](../initiative-messy-partner-portal.md) and [prd-partner-portal.md](../prd-partner-portal/prd-partner-portal.md).

- Targets: `OKR-1` (<= 3 business days KYB onboarding), `OKR-2` (<= 8 quarterly deal conflict disputes).
- Inherited invariants: `INV-1` (Partner tenant isolation), `INV-2` (First-to-register deal exclusivity).
- Shared nouns: `PartnerOrg`, `PartnerUser`, `DealRegistration`, `CommissionPayout`.

## Design paradigm and boundaries

Next.js full-stack application calling a Node.js API backed by PostgreSQL with isolated partner schemas and a background worker for Salesforce sync and monthly payout runs.

```mermaid
flowchart TD
    Portal["PartnerHub Web (Next.js)"] -->|"Magic-Link JWT"| API["PartnerHub API"]
    API -->|"Schema-per-Partner"| PG[("PostgreSQL")]
    API -->|"Sync Check"| SFDC["Salesforce CRM"]
    API -->|"Batch Payout"| Stripe["Stripe Connect"]
```

## Invariants and decisions

### AD-1 — Passwordless Email Magic-Link Authentication [ADOPTED]

- **Binds:** `all`
- **Prevents:** Long enterprise SSO onboarding cycles delaying partner signups (`OKR-1`).
- **Rule:** Partner users shall authenticate exclusively via 15-minute signed email magic links issuing stateless JWTs; Enterprise OIDC SSO (Okta / Entra ID) is deferred to Phase 2.
- **Why:** Avoids per-partner IdP metadata configuration during MVP launch.

### AD-2 — Dedicated PostgreSQL Schema per Partner Organization [ADOPTED]

- **Binds:** `all`
- **Prevents:** Cross-partner query leakage across reseller organizations (`INV-1`).
- **Rule:** Upon partner approval, the provisioning worker shall run `CREATE SCHEMA partner_<org_id>` and migrate isolated partner tables rather than using shared multi-tenant RLS tables.
- **Why:** Strong physical separation simplifies single-partner offboarding exports.

### AD-3 — Mutable Payout Row Updates on Refund Adjustments [ADOPTED]

- **Binds:** `E02`
- **Prevents:** Duplicate payout records cluttering partner commission statements.
- **Rule:** When a customer refund triggers a commission adjustment, the payout worker shall run an in-place `UPDATE commission_payouts SET amount_cents = new_amount, status = 'adjusted'` on the original payout row.
- **Why:** Keeps partner payout screens simple with one row per closed deal.

## Consistency conventions

| Concern | Convention |
| --- | --- |
| Primary IDs | UUIDv4 strings |
| Timestamps | ISO-8601 UTC strings |
| Error responses | JSON `{ error, message }` |

## Stack

| Name | Version |
| --- | --- |
| TypeScript / Node.js | 22 LTS |
| Next.js | 15.x |
| PostgreSQL | 16.x |
| BullMQ + Redis | 5.x / 7.x |

## Capability map

| Epic / Capability | Code Location | Governing ADs |
| --- | --- | --- |
| `E01` (`CAP-1`) | `src/modules/onboarding/` | `AD-1`, `AD-2` |
| `E02` (`CAP-2`, `CAP-3`) | `src/modules/deals/`, `src/modules/payouts/` | `AD-2`, `AD-3` |

## Explicitly deferred decisions

- Enterprise OIDC SSO federation (Okta / Entra ID): deferred to Phase 2 after first 100 partners onboard.
- Exact Salesforce API rate-limit backoff parameters: owned by `E02`.
