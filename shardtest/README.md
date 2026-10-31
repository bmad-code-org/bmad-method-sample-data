# Shard test set

Long and awkward documents for testing skills that shard a document into small, well-named files an agent can navigate. Each sample has its own folder holding the input and a `<sample>-eval.md`. To test, copy the input (everything except the eval file) somewhere else and shard it there; nothing in this repo is sharded in place.

| Sample | Format | Size | What it tests |
|---|---|---|---|
| [tidewater-prd](tidewater-prd/) | Markdown | 134K words | A dense LLM-written PRD of about 400 pages: 350 functional requirements restated across summary, journeys, FR sections and a traceability matrix. Removing repetition; planted contradictions |
| [tidewater-architecture](tidewater-architecture/) | Markdown | 99K words | Architecture for the same product with 63 Mermaid diagrams, 20 ADRs and traces to PRD requirement IDs. Diagrams kept intact; answers that live only in a diagram; planted contradictions |
| [lanternfall-rulebook](lanternfall-rulebook/) | Markdown | 21K words | A small tabletop RPG rulebook. Terms defined once and referenced everywhere; stat-block tables; a few genuine rule errors |
| [kestrel-k200-manual](kestrel-k200-manual/) | Markdown | 25K words | An equipment service manual whose headings are bare identifiers (`## 3`, `### C-2`); only the opening index says what each covers, and two index entries are wrong. A heading split produces meaningless file names |
| [harborlight-offsite-transcript](harborlight-offsite-transcript/) | WebVTT | 36K words | A day-long six-person offsite. No headings; topics recur hours apart; decisions reversed later in the day; action items assigned in passing |
| [riverton-transit-rfp](riverton-transit-rfp/) | PDF | 81 pages | A public-sector RFP: numbered clauses, Defined Terms, running headers and page numbers, pricing tables, and addenda that supersede the body |
| [larkspur-employee-handbook](larkspur-employee-handbook/) | Word (.docx) | 34K words | An employee handbook with Word heading styles and tables; state supplements override general policies far from where the rule is stated |
| [fernway-slack-export](fernway-slack-export/) | Slack export JSON | 1,162 messages | Three months of one channel in Slack's export format. Decisions buried in threads and reversed weeks later; user IDs to resolve |
| [sablepoint-project-notes](sablepoint-project-notes/) | 16 Markdown files | 21K words | A kickoff brief and 15 weekly notes by three note-takers in different styles. Many sources into one wiki; revised figures; dropped action items |
| [meridian-proposal](meridian-proposal/) | Markdown | 3K words | A short client proposal written to be read whole and signed. The right plan is not to shard it |

## Eval files

Each `<sample>-eval.md` lets a run compare an agent answering from the whole input, from a plain heading split, and from a sharded wiki, on correctness, tokens read and files opened. Every eval file has the same shape:

```markdown
# <sample> eval

## Expected plan

- Verdict: shard or do not shard, and why.
- Likely approach, and the traps a sharding run must handle (one line each).

## Questions

### Q01

- Category: pinpoint | multi-spot | whole-document | conflict | absence | visual | who-said-what
- Question: ...
- Answer: the exact expected answer.
- Where: the headings, figures, timestamps, pages or files the answer comes from.
- Favors: whole | shards | even, with one line on why.
```

Categories:

- pinpoint: the answer sits in one place. Shards should win on tokens if the map names that place well.
- multi-spot: the answer joins two to four places. Tests links and the map.
- whole-document: counting, listing every occurrence, or synthesis across the document. The whole input may win.
- conflict: the document states two values for one thing. A correct answer names both and where each appears.
- absence: the document does not say. A correct answer says so instead of inventing one.
- visual: the answer is only in a diagram or table.
- who-said-what: the answer is who said or decided something. Tests whether shards keep attribution.

The companies, products, people and numbers in every sample are fictional.
