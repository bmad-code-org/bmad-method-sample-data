# Intent: Deep Recon — Loan Close-of-Business (COB) Execution & Failure Recovery

Before proposing changes to Fineract's end-of-day loan processing, produce a grounded technical recon of the **Loan Close-of-Business (COB)** pipeline spanning `fineract-cob`, `fineract-loan`, and `fineract-accounting`:

- Trace the end-to-end execution lifecycle from job trigger / partition selection through each business step (interest accrual, delinquency classification, accounting journal posting, lock acquisition/release).
- Identify how partial failures, catch-up runs, and inline COB (when an API request touches a loan whose business date lags behind) prevent double-posting or stuck locks.
- Surface concrete invariants, high-risk coupling seams, and places where a naive new COB step could silently corrupt loan balances or block throughput.
- Keep every claim grounded in real file paths and symbols from this checkout.
