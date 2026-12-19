# Intent: Dry-Run Preview for Transaction Rules

When a user edits or creates a transaction rule in Actual (`ManageRules` / `loot-core` rules engine), it's easy to accidentally write a broad condition (like `payee contains "a"` or an overly loose amount range) and silently rewrite hundreds of historical transactions when applying rules.

Add a **Preview Matches (Dry Run)** capability to rule editing and rule management:

- Before saving or running a rule against existing transactions, the user can click **Preview** to see how many existing transactions match the current draft rule conditions and inspect a sample of the before/after field changes (payee, category, notes, cleared/transfer impact) without mutating the SQLite database or emitting CRDT sync messages.
- The preview should use the exact same rule condition/action evaluation logic as real rule execution in `loot-core` so preview results never drift from what actually runs.
- Keep it fast on budgets with tens of thousands of transactions (cap the detailed preview table while still reporting the exact total match count).
- Must not break existing rule execution, rule ranking/staging (`pre` / default / `post`), or headless `@actual-app/api` callers.
