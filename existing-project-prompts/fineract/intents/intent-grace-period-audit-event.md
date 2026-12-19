# Intent: Structured Audit Event on Loan Grace-Period Overrides

Compliance requires an immutable, downstream-consumable audit record whenever a lending officer overrides a loan's principal or interest grace period during origination or rescheduling.

Design and slice (or implement) a brownfield addition across `fineract-loan`, `fineract-command-audit`, and `fineract-avro-schemas`:

- Emit a typed business/audit event whenever a loan is created or rescheduled with a grace-period override that differs from the underlying loan product's configured default.
- Capture loan ID, product ID, actor/approver identity, old vs. new grace-period values, business date, and reason code without breaking existing Avro schema compatibility or non-override loan commands.
- Respect Fineract's existing command-audit, transaction boundary, and external-event publishing patterns rather than inventing a parallel event mechanism.
