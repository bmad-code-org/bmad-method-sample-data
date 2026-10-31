# sablepoint-project-notes eval

## Expected plan

- Verdict: shard, as one wiki built from all 16 sources, not 16 separate summaries. The input is a kickoff brief and 15 weekly meeting notes, about 21,000 words, that describe one project. Most questions ask about a topic (the budget, the vendor, a risk, an action item), and the answer for a topic is spread over several meetings in different note styles. A reader of the whole input has to scan 16 files for every question; a wiki organized by topic puts each answer in one place.
- Likely approach: build one wiki by topic across all sources (project overview and scope, vendor and the swap, budget, schedule and go-live dates, systems and integration, each feature, risks, decisions, action items, people and attendance), with current state first and a dated history under it. Every fact cites its source file, and where a value changed the page lists the current value and each earlier value with its date and file. A map names each topic page and the source files behind it.
- Trap: the same kind of information sits in three note styles (tidy headings and action tables, loose lowercase bullets, paragraphs). A topic page that reads only the headed and tabled notes misses decisions, figures and risk changes that appear only in bullets or prose, for example the Corvane lead-time cause and the staffing plan contents (bullets) and the cut of the refund feature and the second budget revision (prose).
- Trap: action items move from week to week and some disappear without a note. A sharding run must track each action from the week it opens to the week it closes, and report items that were last seen carried and never closed (the safety review, the training dates, the call center FAQ) as open, not as done or cancelled. The last meeting's own list of open actions is incomplete.
- Trap: superseded values. The budget, the go-live date, the throughput target, the vendor, the number of sites and the number of features all changed. A page that merges them reports the kickoff brief's value as current. Each fact needs its date and file, and the latest value must be marked current.
- Trap: the notes of 2026-05-04 give a Tellimark shipping date that contradicts the notes of 2026-04-27, with no explanation. A sharding run must keep both, flag the conflict and cite the later notes that settle which is the ship date and which the arrival date, not pick one silently.
- Trap: attendance is stated in three shapes (a table, a "present:" line, a sentence), and attendees change as people join (coordinator, Pellam manager, vendor lead, legal). A count of who attended the most needs every file.

## Questions

### Q01

- Category: pinpoint
- Question: In what meeting did Corvane say its grading-cell lead time was getting longer, to how many weeks from how many, and what was the cause?
- Answer: In the 2026-03-23 sync. The lead time went from 10 weeks to 16 weeks. The cause was a shortage of optical sensor modules from Corvane's supplier, Halden Optics, which cut allocations to smaller buyers.
- Where: 2026-03-23-weekly-sync.md, "corvane lead time (big one)" (and "more on the lead time, because people asked").
- Favors: shards. One topic page on the vendor lead time holds the whole answer. The whole input forces a scan of 16 files for a bullet-style note.

### Q02

- Category: pinpoint
- Question: At what amount was the Corvane cancellation fee settled, and how did it compare with the amount reserved in the budget?
- Answer: $46,000. The budget carried a $50,000 placeholder, so the settlement was $4,000 under it, and the revised total stayed unchanged.
- Where: 2026-04-27-weekly-sync.md, "1. Review of last week's actions" (the placeholder is in 2026-04-13-weekly-sync.md, "3. Cost of a vendor change").
- Favors: shards. The fee has its own line in a budget or vendor page.

### Q03

- Category: pinpoint
- Question: What refund amount did legal say needs a person's review before release, and is that per order or per item?
- Answer: Refunds above $250 need a person's review before release. The threshold is per item, not per order.
- Where: 2026-05-04-weekly-sync.md, "legal on refund trigger (casimir)"; repeated in 2026-05-11-weekly-sync.md, first paragraphs.
- Favors: shards. One decision page on the refund feature holds it.

### Q04

- Category: pinpoint
- Question: How many items did the Tellimark on-site demo grade, how many matched the human panel, and what was the agreement rate?
- Answer: 250 items; 234 matched the panel majority, 93.6 percent. Twelve differed by one grade step and four by two or more.
- Where: 2026-04-13-weekly-sync.md, "2. Tellimark demo results".
- Favors: shards. A single table in a single meeting.

### Q05

- Category: pinpoint
- Question: What retention policy was approved for item photographs, and when was it approved?
- Answer: Photographs are kept for 45 days after the refund on the item is closed, then deleted; photographs of items in a dispute, fraud review or product-safety report are held until the case closes. Legal presented the approved text at the 2026-06-01 sync (the privacy officer approved it on 2026-05-26).
- Where: 2026-06-01-weekly-sync.md, the paragraph beginning "The first item was the photograph retention policy". The 45-day figure was floated earlier in 2026-05-04-weekly-sync.md, "photo retention (R4), legal".
- Favors: shards. The prose file has no headings, so the whole-input reader must read it through; a topic page on photo retention names it.

### Q06

- Category: multi-spot
- Question: Which vendor did the kickoff brief choose, who replaced it and when, and what were the reasons for the change?
- Answer: The kickoff brief chose Corvane Robotics (four grading cells, 10-week lead time). On 2026-04-13 Dana Okafor decided to replace Corvane with Tellimark Systems. Reasons: Tellimark quotes 7 weeks against Corvane's 16 (caused by the sensor module shortage); Tellimark's connector writes item-level dispositions to Kestrel while Corvane's wrote only batch-level with the item-level version "targeted" for Q4; Tellimark met the 92 percent target in the demo (93.6 percent); and Dana accepted the $0.18M extra cost.
- Where: 2026-03-02-kickoff-brief.md, "Approach and vendor"; 2026-03-23-weekly-sync.md, "corvane lead time (big one)"; 2026-03-30-weekly-sync.md, the paragraph on Raj's connector finding; 2026-04-13-weekly-sync.md, "4. Decision".
- Favors: shards. The decision and its causes are in four files in three styles; a vendor page links them. The whole input works but costs many tokens.

### Q07

- Category: multi-spot
- Question: When and by whom was the Pellam distribution center added to the pilot, what was its scope, and what did the addition cost?
- Answer: Dana Okafor added Pellam as a second site at the 2026-04-27 sync. The scope is one intake lane with scan and photo, one Tellimark Lite cell, and routing, at 600 units per day, with go-live 2026-09-14. The cost was priced at the 2026-05-11 sync at $0.15M ($0.09M for the Lite cell, $0.04M for stations and network, $0.02M for training).
- Where: 2026-04-27-weekly-sync.md, "3. Scope change: a second site"; 2026-05-11-weekly-sync.md, the paragraph on Ines's second budget revision.
- Favors: shards. Two files, one in a table and one in prose, joined by a site page.

### Q08

- Category: multi-spot
- Question: The refund trigger (F4) was in the kickoff scope. When was it cut, by whom, why, and what replaced it?
- Answer: Dana Okafor cut F4 at the 2026-05-11 sync. Reasons: HFHG's refund control requires a person to review refunds above $250 per item, and the payments team could not start the Ledgerline work before July and realistically not before August or later, so F4 would miss the Dunmore go-live of 2026-08-17 in either form (with or without a $250 limit). The refund team instead gets a daily report of graded items and releases refunds by hand. The cut saves $0.22M ($0.16M Ledgerline integration labor, $0.06M refund-trigger software module) and is recorded as a deferral.
- Where: 2026-03-02-kickoff-brief.md, "Scope"; 2026-04-20-weekly-sync.md, paragraph on Wen's second legal question; 2026-05-04-weekly-sync.md, "legal on refund trigger (casimir)"; 2026-05-11-weekly-sync.md.
- Favors: shards. The decision spans four meetings; a feature page holds the history.

### Q09

- Category: multi-spot
- Question: Trace the staff concern about role changes: when was it raised and by whom, what was done about it, and when and on what basis was it closed?
- Answer: Tobias raised it on 2026-03-23 (floor leads asking about jobs); it was logged as R3 with Tobias as owner. Dana sent a written headcount statement on 2026-04-08. The staffing plan, late from 2026-04-06, was finished on 2026-05-04 with an HR memo: nobody loses a job because of the pilot, with paid retraining. The town hall was held on 2026-05-14 (about 85 people). R3 was closed on 2026-05-18 on three conditions: memo issued, town hall held, two weeks without a new escalation.
- Where: 2026-03-23-weekly-sync.md, "staff concern -> new risk"; 2026-04-13-weekly-sync.md, "5. Revised plan and scope detail" (Dana's statement); 2026-05-04-weekly-sync.md, "staffing plan (tobias)"; 2026-05-18-weekly-sync.md, "2. Dunmore town hall and the staff concern".
- Favors: shards. A risk page holds it; the whole input needs four files from three styles.

### Q10

- Category: multi-spot
- Question: What did the kickoff brief expect from the Kestrel WMS 9.4 upgrade, what actually happened, and when was the risk closed?
- Answer: The kickoff brief listed it as risk R2 with a tentative window of 2026-04-20 to 2026-04-24. On 2026-03-16 the dates were confirmed and a change freeze of 2026-04-17 to 2026-04-27 was agreed. The migration failed validation and was rolled back; the upgrade finished on Saturday 2026-04-25 on patch 9.4.1 (released 2026-04-26). R2 was kept open for one stable week and closed on 2026-05-04.
- Where: 2026-03-02-kickoff-brief.md, "Initial risks"; 2026-03-16-weekly-sync.md, "3. Kestrel WMS upgrade and a change freeze"; 2026-04-27-weekly-sync.md, "2. Kestrel WMS 9.4 upgrade"; 2026-05-04-weekly-sync.md, "kestrel / r2".
- Favors: shards. A systems page joins four files.

### Q11

- Category: whole-document
- Question: List every value the Sablepoint budget took, with the date each took effect and the reason for the change.
- Answer: Three values. $1.20M at kickoff (2026-03-02; $0.84M capital, $0.36M operating). $1.38M on 2026-04-13, the first revision, when Dana approved the switch to Tellimark (+$0.11M cells, +$0.05M cancellation placeholder, +$0.02M integration). $1.31M on 2026-05-11, the second revision (+$0.15M for Pellam, -$0.22M for cutting F4). It stayed $1.31M through 2026-06-15. The Corvane fee settling at $46,000 did not change the total.
- Where: 2026-03-02-kickoff-brief.md, "Budget"; 2026-04-13-weekly-sync.md, "3. Cost of a vendor change" and "4. Decision"; 2026-05-11-weekly-sync.md; later confirmations in 2026-05-18-weekly-sync.md, "5. Budget position", 2026-06-08-weekly-sync.md, "3. Spend to date", and 2026-06-15-weekly-sync.md, "budget".
- Favors: shards. A budget page with the history answers this directly, if the run kept all three values and not only the latest. A whole-input reader must find the prose revision in the 2026-05-11 notes.

### Q12

- Category: whole-document
- Question: Which person attended the most of the 15 weekly syncs, and how many?
- Answer: Marguerite Oyelaran, 14 of 15. She missed only the 2026-05-25 sync (the notes say "out: marguerite", and Odalys chaired). Next are Tobias Lindqvist and Odalys Brun with 13 each (Tobias missed 2026-04-20 and 2026-06-01; Odalys joined on 2026-03-23 and attended every sync after), then Raj Anwaar with 12.
- Where: the attendance lists of the 15 weekly files: tables in the 2026-03-09, 2026-03-16, 2026-04-13, 2026-04-27, 2026-05-18 and 2026-06-08 notes; "present:" lines in the 2026-03-23, 2026-04-06, 2026-05-04, 2026-05-25 and 2026-06-15 notes; sentences in the 2026-03-30, 2026-04-20, 2026-05-11 and 2026-06-01 notes. The kickoff brief has no attendance list.
- Favors: whole. A count over every file's attendance is a scan; shards win only if the wiki kept a per-meeting attendance record.

### Q13

- Category: whole-document
- Question: At the end of the series (the 2026-06-15 sync), which action items are still open, including any that stopped being mentioned without being closed?
- Answer: Five. Two are carried in the last notes: Raj Anwaar's survey of the Pellam cabling and contractor quote (opened 2026-05-18, repeatedly carried; first survey 2026-06-24), and Sunniva Marsh's written calibration procedure for glossy items (opened 2026-06-08, due 2026-06-22; the module price was also promised for 2026-06-18). Three were dropped without a note and never closed: Gideon Park's safety review of the cell guarding (opened 2026-03-16, last mentioned 2026-04-06, never re-assigned after the vendor swap), Tobias Lindqvist's proposal of dates for floor lead training sessions (opened 2026-05-18, carried until 2026-06-08, absent from 2026-06-15), and Wen Tashiro's rewrite of the call center returns FAQ (opened 2026-05-11, last carried 2026-05-18). Counting only tracked actions; a few informal commitments also never close (for example Raj's promise on 2026-05-25 to write down the remote-support access path).
- Where: 2026-06-15-weekly-sync.md, "open actions as raj understands them" (lists only the first two); 2026-03-16-weekly-sync.md, "2. Safety review of the grading cells" and action table; 2026-04-06-weekly-sync.md, "actions"; 2026-05-18-weekly-sync.md, action table; 2026-06-08-weekly-sync.md, action table; 2026-05-11-weekly-sync.md (FAQ).
- Favors: shards, if the wiki tracks each action from open to close. Otherwise whole: the dropped items show up only by noticing absence across several files.

### Q14

- Category: whole-document
- Question: List every risk the project raised (R1 to R7) with the date raised, the date closed, and which are still open at the end.
- Answer: R1 vendor lead time: in the kickoff brief, closed 2026-04-13 when Corvane was replaced (the connector gap was tracked under it). R2 Kestrel 9.4 upgrade: kickoff, closed 2026-05-04. R3 staff concern: raised 2026-03-23, closed 2026-05-18. R4 photograph retention and personal data: logged 2026-04-20, closed 2026-06-01. R5 Tellimark security and data handling: raised 2026-04-13, closed 2026-05-11. R6 Pellam network cabling: raised 2026-05-18, open. R7 grading accuracy on glossy and reflective items: raised 2026-06-08, open. Two risks, R6 and R7, are open at the end.
- Where: 2026-03-02-kickoff-brief.md, "Initial risks"; 2026-04-13-weekly-sync.md, "6. Risks and actions"; 2026-04-20-weekly-sync.md; 2026-05-04-weekly-sync.md, "kestrel / r2"; 2026-05-11-weekly-sync.md; 2026-05-18-weekly-sync.md, "6. Risks and actions"; 2026-06-01-weekly-sync.md; 2026-06-08-weekly-sync.md, "7. Risks and actions"; 2026-06-15-weekly-sync.md, "open risks as raj understands them".
- Favors: shards. A risk register page built from all sources answers it in one read.

### Q15

- Category: whole-document
- Question: The kickoff brief committed to one site, one vendor, four features, a go-live date and a budget. Compared with the final state in the 2026-06-15 notes, what has changed, and which kickoff targets are unchanged?
- Answer: Sites: two (Dunmore and Pellam), not one. Vendor: Tellimark, not Corvane. Features: three (F1 intake scan and photo, F2 grading, F3 routing); F4 refund trigger is deferred. Cells: three at Dunmore at about 700 units per day each, plus one Lite cell at Pellam. Throughput: 2,100 per day at Dunmore (was 1,800) and 600 at Pellam. Go-live: Dunmore 2026-08-17 (was 2026-06-22), Pellam 2026-09-14. Pilot decision: 2026-10-16 (was 2026-07-31). Budget: $1.31M (was $1.20M). Unchanged targets: dock-to-stock under 1.5 days, cost per unit $2.60, at least 92 percent grade agreement, no headcount reduction; none has been measured.
- Where: 2026-03-02-kickoff-brief.md, "Goals and success measures", "Scope", "Schedule", "Budget"; 2026-04-13-weekly-sync.md, "5. Revised plan and scope detail"; 2026-04-27-weekly-sync.md, "3. Scope change: a second site"; 2026-05-04-weekly-sync.md, "revised plan (marguerite)"; 2026-05-11-weekly-sync.md; 2026-06-15-weekly-sync.md, "dana's state of play".
- Favors: shards. A current-state page with a kickoff comparison answers it; the whole input needs the kickoff plus five later files.

### Q16

- Category: conflict
- Question: On what date do the Tellimark grading cells ship?
- Answer: The notes disagree. The 2026-04-27 notes say the cells ship on 2026-06-02, as do the notes of 2026-04-13, 04-20, 05-18, 05-25 and 06-01. The 2026-05-04 notes say the cells ship on 6/9 and call it "same as last week", which it is not. The later notes settle it: the cells shipped 2026-06-02 and arrived at Dunmore on 2026-06-09 (2026-05-25 and 2026-06-15), so 06-09 appears to be the arrival date recorded as the ship date.
- Where: 2026-04-27-weekly-sync.md, "4. Tellimark schedule"; 2026-05-04-weekly-sync.md, "revised plan (marguerite)"; 2026-05-25-weekly-sync.md, "tellimark" and "admin" notes; 2026-06-01-weekly-sync.md; 2026-06-15-weekly-sync.md, "cells are here".
- Favors: shards, if the wiki flags the conflict. A whole-input reader sees both only by reading both files. A run that merges dates silently gets this wrong.

### Q17

- Category: conflict
- Question: What is the go-live date for Dunmore?
- Answer: 2026-08-17. The kickoff brief said 2026-06-22; the vendor swap on 2026-04-13 moved it, and it did not change again through 2026-06-15.
- Where: 2026-04-13-weekly-sync.md, "5. Revised plan and scope detail"; earlier value in 2026-03-02-kickoff-brief.md, "Schedule"; confirmed in 2026-05-04-weekly-sync.md, "revised plan (marguerite)", and 2026-06-15-weekly-sync.md, "dana's state of play".
- Favors: shards. The kickoff brief is the largest file and states the old date, so a whole-input reader may answer 06-22.

### Q18

- Category: conflict
- Question: What daily throughput is the Dunmore returns lane required to sustain?
- Answer: 2,100 units per day, set on 2026-04-13 for three Tellimark cells at about 700 units per day each. The kickoff brief's 1,800 units per day was set for the four-cell Corvane plan and was superseded.
- Where: 2026-04-13-weekly-sync.md, "5. Revised plan and scope detail"; earlier value in 2026-03-02-kickoff-brief.md, "Goals and success measures"; used in 2026-05-25-weekly-sync.md, "uat plan (wen, raj, odalys)".
- Favors: shards. Same reason as Q17, with the old figure in a bulleted list in the kickoff brief and the new one in a table row.

### Q19

- Category: absence
- Question: What grade agreement rate did the cells reach in user acceptance testing?
- Answer: The notes do not say. User acceptance testing is planned for 2026-07-13 to 2026-07-31 and had not started by 2026-06-15. The only measured rates are the 93.6 percent from the April demo (250 items) and the 86.5 percent from the lab tuning set (45 of 52 items), neither of which is an acceptance result.
- Where: 2026-06-15-weekly-sync.md, "things we still don't have"; 2026-04-13-weekly-sync.md, "2. Tellimark demo results"; 2026-06-01-weekly-sync.md; 2026-06-08-weekly-sync.md, "2. Tuning results by category".
- Favors: even. Both need to avoid answering with a nearby figure; shards win on tokens only if the map shows that the testing has not happened.

### Q20

- Category: absence
- Question: How much will the Pellam network cabling cost?
- Answer: The notes do not say. No quote exists as of 2026-06-15: the first contractor's survey is set for 2026-06-24, the second contractor never replied, and the only figure is the $0.044M of contingency that Ines named as the only available source. Any quote above it goes to Dana.
- Where: 2026-06-15-weekly-sync.md, "r6 pellam cabling"; 2026-06-08-weekly-sync.md, "5. Pellam cabling"; 2026-05-18-weekly-sync.md, "3. Pellam survey" and "5. Budget position".
- Favors: even. Contingency is the nearest number and tempts an invented answer in either mode.
