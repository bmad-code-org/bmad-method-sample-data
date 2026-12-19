# AWS CardDemo (`aws-samples/aws-mainframe-modernization-carddemo`)

The industry-standard open-source mainframe reference application for credit card account management, billing, and transaction processing. Combines batch COBOL, CICS 3270 online transactions, BMS screen maps, copybooks, JCL, VSAM datasets (with both ASCII and EBCDIC sample data), CA-7/Control-M job schedules, and optional DB2/IMS/MQ extensions — making it the premier Tier 2 target for `bmad-deep-recon`, Winston, Sofia, and Amelia.

## Upstream target

- **Repository:** `https://github.com/aws-samples/aws-mainframe-modernization-carddemo.git`
- **Pinned SHA:** `59cc6c2fd7eb`
- **License:** Apache-2.0

## Clone & baseline setup

```bash
mkdir -p ~/bmad-sandboxes/targets
git clone https://github.com/aws-samples/aws-mainframe-modernization-carddemo.git ~/bmad-sandboxes/targets/carddemo
cd ~/bmad-sandboxes/targets/carddemo
git checkout 59cc6c2fd7eb
```

Spin up an isolated experiment worktree (Orca or git) and install BMad skills:

```bash
git -C ~/bmad-sandboxes/targets/carddemo worktree add \
  ~/bmad-sandboxes/carddemo-exp-1 -b exp/try-1 59cc6c2fd7eb

cd ~/bmad-sandboxes/carddemo-exp-1
npx --yes skills add /path/to/bmad-bmm-worktree \
  -s bmad bmod-method bmad-deep-recon bmad-project-context bmad-agent-architect bmad-agent-po bmad-agent-dev bmad-review \
  -a claude-code codex -y
```

## Repo map

| Path | What lives here |
| --- | --- |
| `app/cbl/` | Core COBOL programs: batch jobs (`CBACT01C`–`CBACT04C`, `CBCUS01C`, `CBTRN01C`–`CBTRN03C`, `CBSTM03A`/`B`, `CBEXPORT`/`CBIMPORT`) and CICS online programs (`COSGN00C`, `COMEN01C`, `COACTVWC`/`UPC`, `COCRDLIC`/`SLC`/`UPC`, `COTRN00C`–`02C`, `COBIL00C`, `CORPT00C`, `COUSR00C`–`03C`) |
| `app/cpy/` | Record & COMMAREA copybooks (`CVACT01Y`–`03Y`, `CVCUS01Y`, `CVCRD01Y`, `CVTRA01Y`–`07Y`, `COCOM01Y`, `CVEXPORT`, date/message utilities) |
| `app/bms/` & `app/cpy-bms/` | CICS BMS 3270 screen maps and their generated symbolic copybooks (`COTRN00.bms`–`02.bms`, `COACTVW.bms`, `COBIL00.bms`, etc.) |
| `app/jcl/` & `app/proc/` | Batch JCL jobs (`POSTTRAN.jcl`, `INTCALC.jcl`, `COMBTRAN.jcl`, `TRANREPT.jcl`, `CREASTMT.JCL`, `DALYREJS.jcl`, VSAM definitions) and cataloged procedures (`REPROC.prc`, `TRANREPT.prc`) |
| `app/data/ASCII/` & `app/data/EBCDIC/` | Sample fixed-width datasets (`acctdata.txt`, `carddata.txt`, `cardxref.txt`, `custdata.txt`, `dailytran.txt`, `discgrp.txt`, `tcatbal.txt`, `trancatg.txt`, `trantype.txt`) plus matching EBCDIC `.PS` sequential files |
| `app/scheduler/` | Enterprise batch scheduler definitions (`CardDemo.ca7`, `CardDemo.controlm`) |
| `diagrams/` | Screen flows (`Application-Flow-User.png`, `Application-Flow-Admin.png`), data model (`CARDDEMO-DataModel.drawio`), and DB2/IMS diagrams |
| `app/app-*-*/` | Optional enterprise add-on modules: `app-authorization-ims-db2-mq/`, `app-transaction-type-db2/`, and `app-vsam-mq/` |
| `scripts/` | Helper batch/compile scripts (`local_compile.sh`, `run_interest_calc.sh`, `run_posting.sh`, `run_full_batch.sh`) |

## Using CardDemo with BMad

1. **Recon first (`bmad-deep-recon`):** Never jump straight to rewriting COBOL. Use `bmad-deep-recon` to map copybooks, JCL dependencies, VSAM keys, and undocumented business rules into grounded artifacts.
2. **Architecture & boundaries (Winston — `bmad-agent-architect`):** Design strangler-fig coexistence boundaries (dual-write vs. CDC vs. batch-file bridge, decimal/rounding guarantees, EBCDIC/ASCII translation seams).
3. **Slicing & ticket tree (Sofia — `bmad-agent-po`):** Break the modernization into thin, independently verifiable vertical slices (golden-master harness first, then parity-proven service, then coexistence cutover).
4. **Build & verify (Amelia — `bmad-agent-dev` + `bmad-review`):** Implement each slice against fixed-point golden-master test fixtures compiled/run with GnuCOBOL (Tier 1) or extracted from `app/data/ASCII/` and `app/data/EBCDIC/`.

## Gotchas

- **CICS vs. batch compilation:** Batch programs in `app/cbl/CB*` are standard COBOL with VSAM/sequential file I/O (adaptable to GnuCOBOL with indexed/line-sequential file shims); online `CO*` programs contain `EXEC CICS` blocks that require a CICS preprocessor to execute, so use them for recon, architecture, and strangler-fig API design rather than raw `cobc` compilation.
- **ASCII vs. EBCDIC fixtures:** CardDemo conveniently includes both `app/data/ASCII/` and `app/data/EBCDIC/`. Watch for signed zoned-decimal overpunch bytes and `COMP-3` packed fields when comparing the two.

## Intents in this folder

| File | Focus | Best BMad path |
| --- | --- | --- |
| [`intent-recon-copybooks-and-batch-lineage.md`](intents/intent-recon-copybooks-and-batch-lineage.md) | Copybook data dictionary, JCL/scheduler lineage, `REDEFINES`/packed-decimal risk inventory | `bmad-deep-recon` -> `bmad-project-context` |
| [`intent-modernize-interest-calc-batch-with-golden-master.md`](intents/intent-modernize-interest-calc-batch-with-golden-master.md) | Extract `CBACT04C` + `INTCALC.jcl` interest/fee batch, build GnuCOBOL golden master, rewrite in Python/Java with penny-exact parity | `bmad-deep-recon` -> Winston -> Sofia -> Amelia |
| [`intent-strangler-fig-cics-transaction-api.md`](intents/intent-strangler-fig-cics-transaction-api.md) | Strangler-fig plan converting CICS transaction screens (`COTRN00C`–`02C`, BMS) to typed REST + Postgres while keeping batch coexistence | Winston -> Sofia -> `bmad-review` |
