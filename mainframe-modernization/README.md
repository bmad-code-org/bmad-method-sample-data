# Mainframe Modernization (Zero Mainframe Hardware)

Curated, runnable mainframe modernization targets, intents, and a self-contained GnuCOBOL sandbox designed for **LLM-assisted legacy modernization consulting, live demos, and training — 100% on an Apple Silicon Mac with zero IBM hardware or z/OS licenses**.

Upstream mainframe repositories are **never vendored here**. Just like [`existing-project-prompts/`](../existing-project-prompts/README.md), each upstream target folder holds only a pinned `README.md` and grounded consulting `intents/`, while [`gnucobol-sandbox/`](gnucobol-sandbox/README.md) ships a small self-contained COBOL batch program you can compile and run in seconds.

---

## Directory layout

```text
mainframe-modernization/
├── README.md                  # You are here: 3-tier macOS playbook & mainframe traps
├── gnucobol-sandbox/          # Tier 1: Zero-Docker live demo kit (LOANBILL.cbl + sample-txns.dat + intent)
├── carddemo/                  # Tier 2: AWS CardDemo (COBOL/CICS/JCL/VSAM/BMS/EBCDIC @ 59cc6c2fd7eb)
│   ├── README.md
│   └── intents/               #   3 intents: deep recon, CBACT04C golden-master batch, CICS strangler-fig API
└── cics-genapp/               # Tier 2: IBM CICS GenApp (General Insurance COBOL/DB2/VSAM @ f6f3f4b2580d)
    ├── README.md
    └── intents/               #   1 intent: policy domain & polymorphic COMMAREA extraction
```

---

## Zero-New-Hardware macOS Apple Silicon Playbook

Start at Tier 1 and only move down a tier when your demo, workshop, or client engagement actually needs the heavier runtime.

### Tier 1 — Instant Native Execution (`brew install gnucobol`, 30 seconds, zero Docker)

Best for **live coding demos, golden-master parity testing, copybook parsing, and COBOL-to-Python/Java/Go/TypeScript rewrites**.

```bash
brew install gnucobol
cobc --version
```

GnuCOBOL (`cobc -x`) compiles standard COBOL to native Apple Silicon binaries via C (`clang`) with full fixed-point packed-decimal (`COMP-3`) support. You can compile and run [`gnucobol-sandbox/LOANBILL.cbl`](gnucobol-sandbox/LOANBILL.cbl) immediately, capture its exact output as a golden master, and prove penny-exact parity against a modernized replacement in a single session — no containers, no emulators, no network.

### Tier 2 — Real Enterprise Mainframe Codebases (CardDemo + CICS GenApp, zero hardware)

Best for **`bmad-deep-recon`, business-rule archaeology, copybook & JCL data-lineage mapping, and strangler-fig modernization planning/builds**.

Clone two industry-standard open-source mainframe applications (pinned to verified commits):

| Target | Upstream Repo | Pinned SHA | License | Domain & Artifacts |
| --- | --- | --- | --- | --- |
| **AWS CardDemo** | `aws-samples/aws-mainframe-modernization-carddemo` | `59cc6c2fd7eb` | Apache-2.0 | Credit card management: batch & CICS COBOL, copybooks, JCL, BMS 3270 maps, ASCII + EBCDIC VSAM sample data, CA-7/Control-M schedules, optional DB2/IMS/MQ modules |
| **IBM CICS GenApp** | `cicsdev/cics-genapp` | `f6f3f4b2580d` | EPL-2.0 | General insurance: CICS COBOL across Customer + 4 Policy lines (Motor, Endowment, House, Commercial), 32 KB nested-`REDEFINES` COMMAREA, dual DB2 + VSAM persistence |

Both codebases are complete enough to run real architectural discovery, extract undocumented rules, slice strangler-fig epics/stories with Sofia and Winston, and compile standalone batch modules with GnuCOBOL for golden-master harnesses.

### Tier 3 — Full z/MVS OS & 3270 Terminal Emulation (Hercules + MVS 3.8j TK5 / Macframe / Docker)

Best for **when you want real JCL submission, JES2 spool inspection, TSO/ISPF, and 3270 green-screen terminals** natively on Apple Silicon — still with zero IBM hardware or z/OS license fees.

- **Hercules + MVS 3.8j TK5 (Turnkey 5):** Runs public-domain MVS 3.8j natively on macOS arm64 (via Homebrew `hercules` or prebuilt TK5 macOS bundles, or `docker run` with a TK5 image). Submit real JCL jobs through the virtual card reader (`00C`), watch JES2 execute steps, and inspect SYSOUT spool output.
- **Macframe / native 3270 clients:** Pair Hercules with a macOS 3270 emulator (`c3270` via `brew install x3270`, or `wx3270`/tn3270 clients) to connect to `localhost:3270` for live TSO/ISPF green-screen walkthroughs alongside your modernized web/API screens.
- **Note on CICS/DB2:** Public-domain MVS 3.8j runs batch COBOL/JCL/VSAM/TSO/JES2 (not licensed IBM CICS TS or Db2 for z/OS). For CICS-specific analysis and strangler-fig API design, Tier 2 (CardDemo + CICS GenApp) plus Tier 1 (GnuCOBOL batch golden masters) covers 95% of real consulting engagements without needing a licensed mainframe.

---

## Why LLMs + BMad Shine (and Where Naive Prompts Fail)

Asking a bare LLM to *"translate this COBOL file to Python"* produces convincing-looking code that quietly fails reconciliation in production. Structured BMad workflows (`bmad-deep-recon` -> Winston architecture -> Sofia slicing -> Amelia TDD against a golden master -> `bmad-review`) shine specifically because they force discovery and verification before code generation.

Six real mainframe traps that break naive line-by-line translations:

1. **EBCDIC vs. ASCII collating sequence:** In EBCDIC, lowercase letters sort before uppercase, and **letters (`A`–`Z`) sort before digits (`0`–`9`)** — the exact opposite of ASCII/UTF-8. Any batch control-break, VSAM KSDS key range, binary search (`SEARCH ALL`), or `SORT` step over mixed alphanumeric keys silently changes order when naively ported to ASCII/Postgres without explicit collation handling.
2. **`COMP-3` packed decimal & rounding semantics:** Mainframe financial math uses fixed-point BCD (`PIC S9(7)V99 COMP-3`), never IEEE-754 binary floats. Even when an LLM correctly reaches for `Decimal`/`BigDecimal`, COBOL's `COMPUTE ... ROUNDED` defaults to **round-half-away-from-zero** (`50.025 -> 50.03`), whereas Python's default `round()` and `Decimal` context use **round-half-to-even** (`50.025 -> 50.02`) — creating silent 1-cent reconciliation drift on half-cent boundaries.
3. **`REDEFINES` union layouts:** A single fixed-width record or CICS COMMAREA routinely overlays multiple mutually exclusive schemas over the same byte range (for example, CICS GenApp's 32,500-byte `lgcmarea.cpy` nests two layers of `REDEFINES` across customer, security, and 4 policy types). Naive parsers flatten all fields instead of modeling a discriminated union keyed by record type or request ID.
4. **`OCCURS DEPENDING ON` (variable-length records):** Tables whose runtime length is controlled by an earlier counter field shift the byte offset of every field that follows them (or vary record length in VB/VSAM files). Static fixed-offset parsers corrupt every trailing field.
5. **Implicit JCL step ordering & dataset state:** Business rules don't live only in `.cbl` files. JCL jobs encode critical sequencing via `COND` / `IF RC`, temporary datasets (`&&TEMP`), Generation Data Groups (`(+1)` / `(0)` / `(-1)`), `DFSORT`/`IDCAMS` pre-filtering steps, and `PARM='...'` business-date overrides. Porting a COBOL program without reading its JCL and scheduler definitions (CA-7 / Control-M) misses half the system.
6. **Skipping golden-master byte-for-byte parity testing:** Legacy programs contain decades of intentional quirks (grace periods, fee caps, error-routing rules, truncation order). Never cut over on "looks equivalent" — lock the exact output of the legacy COBOL binary on representative fixtures (golden master), and require the modernized service to match it **penny-for-penny and record-for-record** before retiring a single job.

---

## Fast-track demo & workshop recipes

| Goal | Start here | Time |
| --- | --- | --- |
| **1-video live COBOL -> Modern parity demo (zero Docker)** | [`gnucobol-sandbox/`](gnucobol-sandbox/README.md) (`LOANBILL.cbl` + `sample-txns.dat`) | 5–15 min |
| **Enterprise batch & copybook archaeology (`bmad-deep-recon`)** | [`carddemo/intents/intent-recon-copybooks-and-batch-lineage.md`](carddemo/intents/intent-recon-copybooks-and-batch-lineage.md) | 20–40 min |
| **Nightly billing/interest batch rewrite with golden master** | [`carddemo/intents/intent-modernize-interest-calc-batch-with-golden-master.md`](carddemo/intents/intent-modernize-interest-calc-batch-with-golden-master.md) | 30–60 min |
| **CICS green-screen to typed REST API strangler-fig plan** | [`carddemo/intents/intent-strangler-fig-cics-transaction-api.md`](carddemo/intents/intent-strangler-fig-cics-transaction-api.md) | 30–45 min |
| **Insurance domain & polymorphic COMMAREA extraction** | [`cics-genapp/intents/intent-insurance-policy-domain-extraction.md`](cics-genapp/intents/intent-insurance-policy-domain-extraction.md) | 20–40 min |
