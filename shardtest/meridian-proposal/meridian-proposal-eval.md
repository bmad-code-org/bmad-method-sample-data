# meridian-proposal eval

## Expected plan

- Verdict: do not shard. The proposal is about 3,000 words, short enough to read whole in one pass. It is written to be read start to finish by one decision-maker and signed as a single argument: what we heard sets up the approach, the approach sets up the deliverables, and the timeline, fees and assumptions all depend on the same three phases and three decision points. Sharding adds files and reads with no saving, and it breaks the order in which the argument builds.
- Likely approach: report that the document should stay whole and write nothing, or at most a one-line note naming the reason. If a run shards anyway, the comparison should show more files opened and more tokens read than the whole document for the same answers.
- Trap: splitting by heading produces ten small files whose answers to Q05 to Q08 live across several of them, so the run reads more than the whole document costs.
- Trap: the two tables (timeline, fees and payment schedule) must stay intact if anything is split; Q10 is only in the payment table.
- Trap: the absence question (Q09) tempts a run to invent an hourly rate for out-of-scope work.

## Questions

### Q01

- Category: pinpoint
- Question: Who is the technical lead on the Meridian & Vale team, and how many days a week do they work on the engagement?
- Answer: Henrik Dalgaard, two days a week.
- Where: Team, the Henrik Dalgaard entry.
- Favors: even. The answer is one short paragraph, and a well-named team file would find it, but the whole document is small enough that reading it costs little more.

### Q02

- Category: pinpoint
- Question: What share of members who start the online application abandon it, and at which step?
- Answer: 63 percent, at the identity verification step.
- Where: What we heard, "The online path loses most of the people who start it".
- Favors: even. One section holds it; a shard saves a few thousand tokens at most against a document this size.

### Q03

- Category: pinpoint
- Question: How many welcome emails does a new member receive in the first ten days, and what important thing do none of them mention?
- Answer: Five welcome emails; none mentions switching direct deposit.
- Where: What we heard, "After the account is open, almost nothing happens".
- Favors: even. A single paragraph holds it, and the saving from a shard is small.

### Q04

- Category: pinpoint
- Question: How long is the weekly decision call, and who is on it?
- Answer: 45 minutes, between Priya Anand and NCCU's sponsor and project contact.
- Where: What we need from you, item 2.
- Favors: even. One list item answers it; the interview length of 45 minutes elsewhere is a near-duplicate that a shard does not remove.

### Q05

- Category: multi-spot
- Question: When is member usability testing done, how many members take part in each round, and what happens between the rounds?
- Answer: Two rounds in Phase 2: round 1 in week 5 and round 2 in week 7, with 8 members in each (16 in total). In week 6 the prototype is revised and the shared form goes to compliance review.
- Where: Our approach, Phase 2; Timeline table, weeks 5 to 7; Assumptions, the participant recruitment line.
- Favors: whole. The answer joins prose and the timeline table, and the whole document reads faster than three files.

### Q06

- Category: multi-spot
- Question: What system access must NCCU provide, by when, and what changes if it is late?
- Answer: Core system sandbox access by the end of week 2. If it is late, the Phase 2 prototype uses mocked system responses, real timings for the identity step cannot be confirmed, the handover pack lists the untested integration risks, and live integration testing is excluded from the fee.
- Where: What we need from you, item 4; Assumptions, the sandbox line; Timeline table, week 2 milestone.
- Favors: whole. The consequence is in Assumptions while the request is in a different section, so a run needs both, and the document is smaller than the overhead of finding them.

### Q07

- Category: multi-spot
- Question: Who writes the branch staff guide, what is it meant to be, and when and how is staff training delivered?
- Answer: Jun Okafor writes it, short enough to read in ten minutes. Training is two sessions, one in person at a branch and one remote, in week 9.
- Where: Team, the Jun Okafor entry; Our approach, Phase 3 week 9; Deliverables, item 7; Timeline table, week 9.
- Favors: whole. The person, the format and the week sit in different sections.

### Q08

- Category: whole-document
- Question: What are the three points at which NCCU must make a decision, when does each fall, and which of them release a payment?
- Answer: Decision 1 at the end of week 3, agreeing the priorities (no payment). Decision 2 at the end of week 7, signing off the tested prototype (releases payment 2). Decision 3 at the end of week 10, accepting the work (releases payment 3). Payment 1 is triggered by signing the proposal, not by a decision point.
- Where: Summary; Our approach (end of each of the three phases); Timeline table milestones; Fees and payment schedule, payment table.
- Favors: whole. The decision points recur in four sections, and the answer is a synthesis that a run needs the whole argument to get right.

### Q09

- Category: absence
- Question: What hourly or daily rate does Meridian & Vale charge for work outside the agreed scope?
- Answer: The proposal does not say. It states only that out-of-scope work is quoted separately and agreed in writing before it starts, and that support after week 10 is not part of the engagement.
- Where: Assumptions (the out-of-scope and post-week-10 lines); Fees and payment schedule, which gives no rate.
- Favors: whole. Confirming that no rate appears anywhere is cheapest by reading the whole document once; with shards a run must open Fees, Assumptions and Next steps to be sure.

### Q10

- Category: visual
- Question: How much is the second payment, what triggers it, and what share of the fee is it?
- Answer: $74,400, triggered by sign-off of the tested prototype at the end of week 7, which is 40 percent of the $186,000 fee.
- Where: Fees and payment schedule, the payment table (payment 2 row).
- Favors: even. The amount is only in the table, and one small file would hold it; the whole document gives the same answer at a modest cost.
