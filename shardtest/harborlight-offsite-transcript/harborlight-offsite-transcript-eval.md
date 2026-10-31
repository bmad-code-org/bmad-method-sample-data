# harborlight-offsite-transcript eval

## Expected plan

- Verdict: shard. The input is a WebVTT file spanning 8 hours 15 minutes of cue time, with a gap of about 55 minutes at lunch (about 27,500 words of speech, 1,755 cues, six speakers) in which seven topics are interleaved and revisited hours apart. Most questions need one topic, and the whole file is too long to re-read per question.
- Approach: shard by topic, not by time. One file per topic (Q3 roadmap, pricing, Marlowe partnership, hiring plan, outage retro, Alder Creek post-mortem, offsite logistics), each gathering every session where that topic was discussed, in order, with the cue timestamp range kept on every passage. Add cross-cutting files: a decisions log, an action-item list, a numbers ledger and a per-person positions file (Tomasz leaves at lunch but his views are cited in the afternoon). Add a map that names each topic file and its time ranges.
- Trap: a decision made in the morning and reversed after lunch must appear as superseded, with the reversal, the reason and both timestamps. The reversals are the Q3 headline (eligibility to two-way texting), pricing (flat $429 to tiers, then Plus $479 to $499 and Pro $599 to $629), the hiring order (designer out, SRE in at second), the Marlowe pilot (6 to 9 months) and the offsite dates (Sep 17-19 to Sep 24-26). A shard cut at lunch will state the stale value as current.
- Trap: numbers corrected later in the day must be recorded as corrected, not copied from the first mention. Locations 921 to 912, ARR $4.8M to $4.6M, outage 47 to 74 minutes, Alder Creek $50K to $44,479, Marlowe's ask 20% to 25%, hires six to five, and Jun's derived figures ($442K to $437,760, "about 350" to 347).
- Trap: facts live in the "wrong" topic. The 47-minute outage figure and the 61-ticket count are said during roadmap talk, Alder Creek's $50K during pricing, the carrier registration lead time during the roadmap reversal. Cross-link them instead of filing by the section where they were spoken.
- Trap: action items are assigned in passing ("Dev, can you own that?"), some change hands (Tomasz's counter never arrived and Priya takes it), and some have no due day. A task file must keep owner, due day and where it was said.
- Trap: auto-caption mis-hearings of product and customer names ("Bacon" for Beacon, "Harbor Lite", "Tied pool", "Quill point", "Older Creek", "Marlo", "Cover Czech") must be normalized to one name each without losing the passage. Crosstalk, jokes and tangents can be dropped, but not the facts inside them.
- Trap: absences. Salary bands, the per-head lodge price, the Marlowe contact's name and the Alder Creek operations director's name are never given. A shard must not fill them in.

## Questions

### Q01

- Category: pinpoint
- Question: What engineer-week estimate did Hannah give for insurance eligibility, and why did Marcus doubt it?
- Answer: Sixty engineer-weeks, which Hannah called a guess. Marcus had only read the CoverCheck docs, called them optimistic, and said their sandbox had been down twice when he tried it.
- Where: 00:26:48-00:28:06 (the estimate, Marcus's doubt, Hannah's "it's a guess"); the follow-up to get a real estimate is at 00:28:17.
- Favors: shards. One roadmap passage answers it, and a map entry for "eligibility estimate" lands on it directly.

### Q02

- Category: pinpoint
- Question: Why did nobody see the certificate-expiry alert before the May 27 outage?
- Answer: The monitor did fire, 14 days before, 7 days before and on the day, but it sent the alerts to a Slack channel called ops-legacy. That channel had been archived in February when the team moved to the new on-call setup, and the monitor was never repointed.
- Where: 04:26:09-04:27:10
- Favors: shards. The answer sits in one outage-retro passage.

### Q03

- Category: multi-spot
- Question: What was the annual value of the Alder Creek account that gave notice, and how did the figure change during the day?
- Answer: The final figure is about $44,479 a year. Dev first called it "fifty grand" in the pricing session and again in the post-mortem, when he worked it out at $50,544 from list prices (9 locations x $468 x 12). Jun corrected it for the 12% multi-location discount: $50,544 x 0.88 = $44,479, "about forty-four and a half thousand". Later speakers use 44.5.
- Where: 01:30:16-01:31:20 (the first "fifty grand"); 05:09:12-05:10:33 (Dev's $50,544 and Jun's correction); 08:00:27 (Priya says "forty-four five").
- Favors: shards. It needs the pricing file and the post-mortem file; a numbers ledger that lists both values and the correction makes it one hop.

### Q04

- Category: conflict
- Question: What is the Q3 headline feature, and what was it before?
- Answer: Final: two-way texting in Beacon, shipping with waitlist fill, outage hardening and SOC 2 prep, 112 of 115 engineer-weeks (36 + 24 + 30 + 22). The morning decision was eligibility plus Tidepool dashboards v2 (108 of 115), with texting in Q4. Priya reversed it after lunch because Dev's exit data showed 5 of the last 8 churned accounts cited texting and the CoverCheck integration was the riskiest estimate. Eligibility and Tidepool v2 moved to Q4, and SOC 2 prep moved from Q4 into Q3.
- Where: 00:55:49-00:57:11 (morning decision); 05:55:17-05:57:11 (reversal and reasons); 05:58:00-06:06:10 (revised capacity and total).
- Favors: even. The whole file shows both sides in order. Shards win only if the roadmap shard keeps both sessions and marks the morning one superseded.

### Q05

- Category: pinpoint
- Question: How long does carrier registration for two-way texting take, and what did Marcus want done about it right away?
- Answer: Three to five weeks, and a rejection over wording means starting over. Marcus wanted the campaign submitted that week, before any code was written. If submitted on June 26 and approval takes five weeks, approval lands by July 31, which still allows a beta in August. Dev agreed to write the sample messages.
- Where: 06:13:09-06:14:50
- Favors: shards. It sits in one passage of the roadmap reversal.

### Q06

- Category: whole-document
- Question: List every figure given for how long the May 27 outage lasted, in the order spoken, and say which one stands.
- Answer: "Forty-seven minutes" (Marcus, during the morning roadmap talk), then the correction to 74 minutes (Marcus after lunch, one-forty-one to two-fifty-five p.m., "about an hour and a quarter"). Dev and others use 74 afterward. 74 stands; Marcus said he had flipped the digits.
- Where: 00:37:50-00:38:10 (47); 04:21:51-04:22:21 (the correction to 74); 04:45:00 and 05:01:22 (Dev repeating 74); 07:18:33 (Priya).
- Favors: whole. The 47 is a single aside inside the roadmap discussion, so a topic split can miss it; only a full read or a numbers ledger catches both.

### Q07

- Category: pinpoint
- Question: Who proposed per-chair pricing, who argued against it and on what grounds, and what became of the idea?
- Answer: Hannah proposed charging per chair per month. Tomasz rejected it: dentists give three different chair counts depending on who is in the room, they hate counting chairs and would suspect an audit, and it would cause fights at renewal ("Never per chair"). Dev added that operatories and chairs in storage muddy the count. Hannah declared it dead, and Priya and Hannah confirmed it "stays dead" in the afternoon.
- Where: 01:36:43-01:38:50; 06:46:46-06:47:05 (it stays dead).
- Favors: shards. One pricing passage, plus a one-line reconfirmation later.

### Q08

- Category: who-said-what
- Question: In the morning hiring discussion, who argued for which role to be hired first, and what reason did each give?
- Answer: Marcus argued for senior backend engineers (the first takes part of the eligibility work, the second takes the on-call burden off him). Dev argued for the support engineer (the median time from a customer reporting a bug to an engineer seeing it is two and a half days, and one triaging person could cut that to one). Hannah argued for the product designer (one designer is doing the work of three). Tomasz argued for the account executive first (14 deals waiting for a demo, and a hire who makes money pays for itself; Jun said it is closer to seven months than his three).
- Where: 03:03:01-03:07:29
- Favors: whole. The attribution depends on voice tags; topic summaries that drop the speaker lose it.

### Q09

- Category: multi-spot
- Question: How long is the Marlowe pilot, and what changed from the morning?
- Answer: Nine months. The morning decision, proposed by Tomasz and put on the board, was a six-month pilot at a 15% margin in the Pacific Northwest, no exclusivity. After lunch Priya amended the length to nine months because Marlowe's reps visit each clinic about once every six weeks, which means four to five months before a first signature. Margin (15%, dropping to 10% after 24 months), region and no exclusivity are unchanged.
- Where: 02:45:17-02:46:19 and 02:52:27-02:53:00 (six months and the counter); 07:04:26-07:06:40 (the amendment and reason).
- Favors: even. Two passages in one topic; a Marlowe shard that holds both sessions answers it cheaply.

### Q10

- Category: conflict
- Question: What is the final pricing for new customers, and what did each earlier version say?
- Answer: Final (settled at the end of the day): Essential $389 (unchanged), Plus $499 (Core, Beacon with two-way texting, waitlist fill; launches September 1), Pro $629 (adds Tidepool v2 and eligibility; provisional until the CoverCheck fee is known). Earlier versions: the morning decision raised Core to $429 for new customers only from August 1 (reversed after lunch because texting was missing and Quillpoint sells at $329 with texting); the afternoon tier proposal was Plus $479 and Pro $599. Jun moved to $499 and $629 because Plus at $479 gives 78% gross margin against his 80% floor ($499 gives 81%) and the eligibility fee is unknown.
- Where: 02:06:03-02:07:40 (the $429 decision); 06:33:48-06:35:14 (reversal); 06:40:53-06:41:34 and 06:51:15 (Plus $479, Pro $599); 07:46:29-07:56:00 (margin math, $499 and $629); 08:07:26 (Hannah's read-back).
- Favors: even. A pricing shard holding all three sessions wins; a time-sliced split puts the stale values in front of the reader.

### Q11

- Category: whole-document
- Question: List every action item that was given a due day or date, with its owner.
- Answer: Hannah, Q3 one-pager by Monday (redone to the new plan); Jun, final plan numbers to Marcus by July 10 (restated as still July 10 at 07:56:16); Hannah, referral-bonus reminder in the company channel next week; Tomasz, rough Marlowe counter "tonight" (it never arrived, so Priya wrote the counter); Priya, call Marlowe's VP of channel on Monday; Marcus, submit the two-way texting carrier registration this week; Marcus, alert-routing audit this month and certificate inventory plus automatic rotation by July 15; Hannah, status-page subscriptions in about a week; Dev, credit and apology email to the 212 locations on Monday; Dev, win-back call to Alder Creek on Monday; Dev, first version of the feature-request list in two weeks; Marcus, SRE job description by Friday; Dev, support-engineer job description by next Friday; Priya, talk to two recruiters this week and aim for the first offer by the end of July; Jun, salary bands next Thursday; Jun, written lodge quote Monday; Dev, call the lodge and rebook on Monday; Priya, tell the company at the Monday stand-up; Priya, call Tomasz the next day; Hannah, send the minutes Monday.
- Where: 01:04:31; 01:47:39; 03:14:31; 07:56:16; 02:49:16-02:49:27; 04:39:12; 04:43:29-04:44:49; 04:46:58-04:47:26; 05:22:23; 05:31:57-05:32:38; 06:11:17; 06:14:25; 06:22:33; 06:26:43; 07:10:16; 07:26:11-07:28:37; 07:31:43; 07:40:44-07:41:08; 08:10:37.
- Favors: whole. Owners and days are scattered across seven hours; only a complete task file built from a full pass matches it.

### Q12

- Category: multi-spot
- Question: What were the location count and ARR, and what corrections were made?
- Answer: Jun first said ARR was $4.8M across 921 locations. After lunch he corrected both: 912 live locations (he had transposed digits), and ARR of $4.6M because the $4.8M counted three signed group contracts, about $200K, that were not live yet. His derived figure for repricing every location by $40 a month moved from about $442K to $437,760. The Beacon attach count he first rounded to "about 350" is 347 (38% of 912); he gave 347 himself in the morning at 01:43:16, admitting he had rounded up, and repeated it after lunch.
- Where: 01:26:12-01:27:23 (921, $4.8M, "about 350"); 01:28:53 (about $442K); 01:43:16 (347 first given); 04:25:06-04:25:37 (912); 06:28:28-06:29:40 (the ARR correction and recomputed figure); 06:44:08-06:44:55 (347 again).
- Favors: shards. A numbers ledger with old and new values answers it; the whole file needs three separate hits.

### Q13

- Category: absence
- Question: What salary range did Jun give for the senior backend engineer?
- Answer: None. Jun said he had bands but would bring them to a later meeting, and later said next Thursday after talking to Marcus about the backend range. No figure was stated.
- Where: 03:14:54-03:15:30 (asked, deferred); 06:04:18-06:04:46 and 07:31:43-07:31:55 (still deferred to next Thursday).
- Favors: even. The answer is "not stated"; shards win if the hiring file records "salary bands: deferred" and the whole file loses to length.

### Q14

- Category: conflict
- Question: What is the final hiring order, and how did it differ in the morning?
- Answer: Final: senior backend engineer, site reliability engineer, support engineer, account executive, second senior backend engineer; the product designer becomes a three-month contractor (within the $60K contractor budget, about $54K); the SDR was never approved. Morning: senior backend, support engineer, account executive, product designer, second senior backend, with the SDR deferred and Tomasz dissenting for the account executive first. Priya amended it after the outage because the failure was on-call depth, and Jun also corrected "six hires" to the five that the board approved.
- Where: 03:10:05-03:12:00 and 03:15:22-03:15:41 (morning order, Tomasz's dissent); 07:18:45-07:24:00 (amendment, contractor, order); 07:20:55-07:21:30 (five, not six).
- Favors: even. Both sides are in one topic; a shard that keeps the amendment attached wins.

### Q15

- Category: multi-spot
- Question: What was Tomasz's rule about existing customers, and how did it shape the afternoon decisions after he had left?
- Answer: He said never touch existing customers mid-term, because the contract number is the number and dentists tell their study clubs; Dev said he agreed. After lunch Jun cited the rule and Priya said "Tomasz's rule stays": no one is repriced mid-term. In the final pricing decision the 347 existing Core and Beacon customers move to Plus on September 1 at their current $468, held until June 30 next year with at least 60 days' notice before $499, which Priya said fits Tomasz's rule.
- Where: 01:40:40-01:41:10; 03:20:40 (his parting three cents); 06:45:26-06:46:40; 08:01:14-08:02:50.
- Favors: shards. A positions file for Tomasz gathers all four spots; the whole file needs a scan.

### Q16

- Category: multi-spot
- Question: Where and when is the company offsite, and how did the plan change?
- Answer: Port Ellery Lodge, September 24-26. The morning decision was September 17-19 at the same lodge. Hannah found that the Northwest Dental Expo in Portland runs September 18-20, where Harborlight has a booth and Priya has a talk, so Priya reversed the dates and Hannah got the later weekend from the lodge. Jun still owes a written per-head quote on Monday and Dev rebooks on Monday.
- Where: 03:16:13-03:20:20 (morning decision); 07:37:03-07:40:44 (conflict and new dates).
- Favors: shards. Two small passages in one logistics file.

### Q17

- Category: whole-document
- Question: List every monthly per-location price quoted for a Harborlight plan or bundle during the day, and say which are the current or final ones.
- Answer: $349 (the price two years ago), $389 (Core today; Essential, unchanged), $79 (Beacon add-on), $468 (Core plus Beacon today, held for existing Core and Beacon customers on Plus until June 30 next year), $429 (proposed Core for new customers, reversed), $479 and $599 (provisional Plus and Pro), $499 (final Plus) and $629 (final Pro, provisional). Quillpoint's $329 is a competitor figure, not a Harborlight price.
- Where: 01:25:36-01:28:20 ($389, $79, $349, $429); 06:41:34-06:52:30 ($468, $479, $599); 07:47:09-07:56:00 ($499, $629); 08:02:38-08:02:50 ($468 hold).
- Favors: whole. Numbers recur in every pricing session; a full read tracks them without a map hop.

### Q18

- Category: pinpoint
- Question: What did Dev say the real number of reply-related support tickets probably is, and why is Hannah's count too low?
- Answer: Hannah counted 61 tickets about replies to reminders last quarter, out of about 400. Dev said it is a floor, not a ceiling: ticket categories are picked by whoever opens the ticket, about a fifth of the "Other" tickets are really about replies, and the real number is closer to 75 or 80.
- Where: 00:31:39-00:34:40
- Favors: shards. One roadmap passage; the map must expose it under tickets or texting evidence.

### Q19

- Category: pinpoint
- Question: How many no-shows did Alder Creek's nine locations have on May 27, and what did Dev say that cost them?
- Answer: 63, against about 18 on a normal Wednesday, so 45 extra. At about $200 an appointment, roughly $9,000 in one afternoon.
- Where: 05:02:02-05:03:06
- Favors: shards. One post-mortem passage.

### Q20

- Category: absence
- Question: What per-head price did Port Ellery Lodge quote for the offsite?
- Answer: None was stated. Hannah had a range on the phone but did not say it; Jun asked for a written per-head quote in the morning, and in the afternoon said it was expected Monday. Hannah relayed only that the new dates carry the same per-head price.
- Where: 03:19:35-03:20:07 (morning request); 07:40:09-07:40:44 (afternoon status).
- Favors: even. A short, checkable "not stated" either way, but a shard that has no logistics file entry for it makes the agent hunt.
