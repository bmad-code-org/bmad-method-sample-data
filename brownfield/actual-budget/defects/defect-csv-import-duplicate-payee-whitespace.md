# Defect: CSV Import Creates Duplicate Payees When Bank Exports Include Trailing or Collapsible Whitespace

## Summary

Importing monthly CSV statements from banks that pad payee descriptions with trailing spaces or double internal spaces (e.g., `"TRADER JOE'S   #142  "` vs. `"TRADER JOE'S #142"`) causes Actual's CSV importer and payee matching pipeline (`packages/loot-core/src/server/importers/` and `accounts/` / `payees`) to create duplicate payee records instead of matching the existing payee and firing existing payee-based rules.

## Reproduction sketch

1. Start with a budget containing an existing payee `"Trader Joe's #142"` and a rule mapping that payee to category `"Groceries"`.
2. Import a CSV file containing transactions whose Payee column has extra leading/trailing spaces or repeated internal spaces (`"  Trader Joe's   #142  "`).
3. Observe:
   - Whether payee normalization strips leading/trailing whitespace consistently across CSV, OFX/QFX, and manual entry paths.
   - Whether a new duplicate payee row is created or whether existing payee rules fail to match.

## Expected behavior

- Payee matching during import normalizes leading, trailing, and repeated internal whitespace consistently without mutating intentionally distinct payees or breaking existing importer tests.
- Existing rules targeting the canonical payee still trigger on imported transactions.
- Add a focused regression test in `packages/loot-core` proving the fix (and verify untouched importer formats stay green).
