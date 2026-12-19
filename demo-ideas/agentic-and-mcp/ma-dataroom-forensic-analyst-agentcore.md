# M&A Data Room Forensic Analyst

*Format: Series · Demo hook: Drop a messy folder of P&Ls, Stripe CSVs, and customer contracts into AgentCore Code Interpreter and watch it write Python, render anomaly charts, and expose hidden revenue tricks live.*

Whenever someone demos financial AI, it is usually an LLM hallucinating rough math over a pasted table. I want to build an M&A due-diligence workbench backed by Bedrock AgentCore Code Interpreter where an analyst drops a realistic fictional data room—monthly P&L spreadsheets, raw Stripe transaction exports, and PDF enterprise contracts—and the agent writes and executes isolated Python and matplotlib scripts to reconcile the numbers for real.

The output isn't a wall of chat text; it is an interactive investment memo where every red flag—like channel stuffing right before quarter-end, churn masked by delayed credit memos, or a top customer's non-standard cancellation clause—comes with an inline chart and an expandable "Show Proof" drawer containing the exact Python code, sandbox execution output, and source rows that caught it. Watching the agent catch a subtle revenue-recognition mismatch that looks totally fine at first glance makes for a killer YouTube payoff.

The real constraints are what make this worth planning carefully: reconciling cash-basis Stripe payouts against accrual-basis P&L buckets without false alarms, handling messy CSV encodings, duplicate refund rows, and missing months without letting the script silently interpolate fake numbers, and enforcing strict provenance so the memo refuses to display any headline figure that wasn't computed inside the Code Interpreter sandbox.
