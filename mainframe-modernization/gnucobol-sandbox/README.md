# GnuCOBOL Sandbox (`LOANBILL.cbl`)

A **self-contained, zero-Docker, zero-mainframe live demo kit** that compiles and runs natively on macOS Apple Silicon in under 30 seconds. Built for live videos, consulting workshops, and testing BMad's golden-master legacy modernization workflow end-to-end.

## 3-command macOS quickstart

```bash
brew install gnucobol
cobc -x -Wall LOANBILL.cbl
./LOANBILL
```

That compiles `LOANBILL.cbl` to a native arm64 binary (`./LOANBILL`), processes [`sample-txns.dat`](sample-txns.dat), and writes two golden-master files in the current directory:

- `billing-report.txt` — Control-break monthly account summary and grand totals
- `error-txns.dat` — Malformed records routed out with error codes (`ERR1`/`ERR2`/`ERR3`) instead of crashing with a mainframe `S0C7` data exception

Expected `billing-report.txt` golden master:

```text
ACCT-NO      INTEREST    PAYMENTS        FEES     NET-DUE
---------------------------------------------------------
LN100101        50.03    1,350.00       15.00   -1,284.97
LN100205       175.00    4,007.50      150.23   -3,682.27
LN100310       229.71    2,800.00      250.00   -2,320.29
LN100450       300.00      200.00       65.00      165.00
---------------------------------------------------------
TOTAL          754.74    8,357.50      480.23   -7,122.53
VALID RECORDS: 00014   ERROR RECORDS: 00001
```

Expected `error-txns.dat`:

```text
ERR2|PLN10031020261124000BAD000015CBAD-RECORD01                  
```

## What `LOANBILL.cbl` demonstrates

Even at ~260 lines of clean fixed-format COBOL-85, `LOANBILL.cbl` packs the real mainframe idioms that trip up naive LLM translations:

- **`REDEFINES` union record layouts:** 60-byte fixed-width input records (`WS-TXN-RECORD`) whose body (`bytes 18–60`) overlays payment/reversal (`P`/`R`) and interest-charge (`C`) schemas, plus `PIC X` / `REDEFINES PIC 9` guards for `IS NUMERIC` validation.
- **Packed-decimal (`COMP-3`) & half-cent `ROUNDED` traps:** Two records in `sample-txns.dat` intentionally land on exact even-digit half-cents:
  - `LN100101` interest: `$10,005.00 × 6.00% / 12 = $50.025` -> COBOL `ROUNDED` gives **`$50.03`** (Python default `round()` / `ROUND_HALF_EVEN` gives `$50.02`).
  - `LN100205` Tier B late fee: `$1,007.50 × 3% = $30.225` -> COBOL `ROUNDED` gives **`$30.23`** (default banker's rounding gives `$30.22`).
- **Tiered late-fee & cap ordering rules:** 10-day grace period, Prime (`A`) `$500` payment waiver vs. `$15` fee, Standard (`B`) 3% clamped to `$25`–`$75`, Subprime (`C`) `$35 + 5%` capped at `$150`, and a `> 30` day `$50` delinquency surcharge applied *after* the tier cap (`$150 + $50 = $200` on `LN100310`).
- **Reversals & control-break totals:** Payment reversals (`R`) subtract from payments and assess a `$20` NSF fee for non-Prime tiers; sorted account control breaks roll up `NET-DUE = INTEREST + FEES - PAYMENTS` (both credit and balance-due signs) without being corrupted by malformed error records.

## Running the live BMad modernization demo

Copy this folder into a clean sandbox directory (outside `bmad-code/oss/`), install BMad, capture the golden master with `cobc -x -Wall LOANBILL.cbl && ./LOANBILL`, and drop in [`intent-modernize-loanbill-live-demo.md`](intent-modernize-loanbill-live-demo.md):

```bash
export SAMPLE_DATA=/path/to/bmad-method-sample-data

mkdir -p ~/bmad-sandboxes/loanbill-demo
cp "$SAMPLE_DATA/mainframe-modernization/gnucobol-sandbox/"* \
   ~/bmad-sandboxes/loanbill-demo/
cd ~/bmad-sandboxes/loanbill-demo
git init -q -b main
cobc -x -Wall LOANBILL.cbl && ./LOANBILL
mkdir -p golden && mv billing-report.txt error-txns.dat golden/
```

Then run BMad with [`intent-modernize-loanbill-live-demo.md`](intent-modernize-loanbill-live-demo.md) to reverse-engineer the rules, build a modernized Python, TypeScript, or Java replacement, and prove byte-for-byte parity against `golden/`.
