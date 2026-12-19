# IBM CICS GenApp (`cicsdev/cics-genapp`)

IBM's classic open-source **General Insurance Application** (`GenApp`) for CICS Transaction Server — a layered COBOL/CICS/DB2/VSAM application covering policyholders (customers), four distinct insurance policy lines (**Motor, Endowment, House, Commercial**), and **Claims**, all wired through a single polymorphic 32,500-byte CICS COMMAREA (`lgcmarea.cpy`).

## Upstream target

- **Repository:** `https://github.com/cicsdev/cics-genapp.git`
- **Pinned SHA:** `f6f3f4b2580d`
- **License:** EPL-2.0

## Clone & baseline setup

```bash
mkdir -p ~/bmad-sandboxes/targets
git clone https://github.com/cicsdev/cics-genapp.git ~/bmad-sandboxes/targets/cics-genapp
cd ~/bmad-sandboxes/targets/cics-genapp
git checkout f6f3f4b2580d
```

Spin up an isolated experiment worktree (Orca or git) and install BMad skills:

```bash
git -C ~/bmad-sandboxes/targets/cics-genapp worktree add \
  ~/bmad-sandboxes/cics-genapp-exp-1 -b exp/try-1 f6f3f4b2580d

cd ~/bmad-sandboxes/cics-genapp-exp-1
npx --yes skills add /path/to/bmad-bmm-worktree \
  -s bmad bmod-method bmad-deep-recon bmad-project-context bmad-agent-architect bmad-agent-po bmad-agent-dev bmad-review \
  -a claude-code codex -y
```

## Repo map (`base/`)

| Path | What lives here |
| --- | --- |
| `base/src/lgcmarea.cpy`, `lgpolicy.cpy`, `pollook.cpy`, `polloo2.cpy` | Core COMMAREA & policy copybooks — `lgcmarea.cpy` nests two levels of `REDEFINES` (`CA-CUSTOMER-REQUEST`, `CA-CUSTSECR-REQUEST`, `CA-POLICY-REQUEST` -> `CA-ENDOWMENT`, `CA-HOUSE`, `CA-MOTOR`, `CA-COMMERCIAL`, `CA-CLAIM`) |
| `base/src/lgtestc1.cbl`, `lgtestp1.cbl`–`p4.cbl`, `ssmap.bms` | 3270 BMS green-screen presentation tier (Customer + Motor/Endowment/House/Commercial policy inquiry/update) |
| `base/src/lgacus01.cbl`, `lgicus01.cbl`, `lgucus01.cbl` | Customer business logic tier (Add, Inquire, Update) |
| `base/src/lgapol01.cbl`, `lgipol01.cbl`, `lgupol01.cbl`, `lgdpol01.cbl` | Policy business logic tier (Add, Inquire, Update, Delete across policy subtypes) |
| `base/src/lg*db01.cbl`, `lgacdb02.cbl` | DB2 SQL data-access programs (`EXEC SQL`) |
| `base/src/lg*vs01.cbl` | Parallel VSAM KSDS data-access programs (`EXEC CICS READ/WRITE/REWRITE/DELETE`) |
| `base/src/soa*.cpy`, `lgwebst5.cbl` | Legacy SOA/web-service wrapper copybooks and CICS web interface |
| `base/data/ksdscust.txt`, `ksdspoly.txt` | Sample VSAM KSDS seed records for customers and policies |
| `base/cntl/` | JCL definitions for DB2 table creation/binds (`db2cre.jcl`, `db2bind.jcl`), CICS resource definitions (`cdef*.jcl`), and COBOL/BMS builds (`cobol.jcl`, `asmmap.jcl`) |
| `base/event-bindings/Transaction_Counters.evbind` | CICS Event Processing bindings for transaction telemetry |
| `base/Architecture.md`, `Reference.md` | Upstream IBM architecture overview and program reference |

## How GenApp pairs with AWS CardDemo

- **CardDemo** is rich in **nightly batch pipelines, JCL/scheduler chains, fixed-width sequential/GDG files, and financial interest math** (credit cards).
- **CICS GenApp** is pure **online OLTP domain decomposition**: a single monolithic CICS COMMAREA with nested `REDEFINES` unions, clean 3-tier CICS `LINK` chains (`presentation -> business logic -> dual DB2 + VSAM persistence`), and a multi-line insurance domain (Customer, Motor, Endowment, House, Commercial, Claims).
- Together, they let you demonstrate both halves of enterprise mainframe modernization — **batch golden-master rewrites** (CardDemo + `gnucobol-sandbox`) and **bounded-context / service extraction from polymorphic CICS programs** (GenApp).

## Gotchas

- **All COBOL programs use `EXEC CICS` / `EXEC SQL`:** GenApp is a CICS/DB2/VSAM online application, so do not try to compile `base/src/*.cbl` directly with raw `cobc`. Use it for `bmad-deep-recon`, domain modeling, COMMAREA schema extraction, architecture design (Winston), and backlog slicing (Sofia) — or compile extracted pure-COBOL copybook parsers/rules locally.
- **Dual persistence trap:** Several operations write to **both** DB2 (`lg*db01`) and VSAM (`lg*vs01`) depending on configuration/routing. Watch how error handling (`CA-RETURN-CODE`) behaves when one store succeeds and the other fails.

## Intents in this folder

| File | Focus | Best BMad path |
| --- | --- | --- |
| [`intent-insurance-policy-domain-extraction.md`](intents/intent-insurance-policy-domain-extraction.md) | Reverse-engineer GenApp's COBOL programs & nested-`REDEFINES` `lgcmarea.cpy` into bounded contexts, typed contracts, and an incremental modernization roadmap | `bmad-deep-recon` -> Winston -> Sofia |
