# Defect: Progressive Loan Schedule Rounding Drift After Mid-Term Reschedule

## Summary

Investigate how `fineract-progressive-loan` and `fineract-progressive-loan-embeddable-schedule-generator` handle fractional-cent rounding adjustments when a progressive loan undergoes a mid-term interest-rate change or maturity reschedule after partial early repayments.

## Investigation goals

1. Trace where EMI recalculation and final-installment residual rounding live across `fineract-progressive-loan` and `fineract-progressive-loan-embeddable-schedule-generator`.
2. Check whether existing unit tests cover combining: (a) a partial early repayment between due dates, (b) a subsequent interest-rate or term reschedule, and (c) currency scales with 0 vs. 2 decimal places.
3. Produce a minimal deterministic unit-test reproduction showing either an actual rounding/balance-sum discrepancy or proving the invariant holds across all schedule-recalculation paths.
