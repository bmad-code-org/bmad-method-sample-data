# sablepoint sync 6/15

notes: raj

present: marguerite, dana, tobias, raj, odalys, halvard, sunniva (tellimark)
absent: wen (sent her category floor paper instead), ines, gideon

## cells are here

- trucks reached dunmore dock door 2 on tue 6/9 at 07:10. nine crates, three per cell. one crate had a crushed corner. tellimark techs opened it on the dock, contents fine, photos taken for the carrier claim (tellimark handles the claim)
- unpacked 6/10. cell 1 anchored on lane one 6/10, powered up 6/11, boots, talks to the kestrel sandbox. cells 2 and 3 are anchored, wiring in progress
- tobias: the pallet moves went fine, spotters worked, no near misses. he thanked gideon (not here) for the route marking
- sunniva: install window 6/9 to 6/26 holds. first cell commissioned by 6/19, the other two by 6/26
- the first 100 items per cell for calibration start next week once the cells are commissioned
- production kestrel smoke test of the connector: thursday 6/18, evening window (raj booked it with kestrel ops). first real dispositions written to prod, 20 test items we've tagged
- two dunmore associates watched the commissioning. halvard sent two pellam leads on thu and fri, tobias fine with that

## dana's state of play (she asked odalys to write this down verbatim-ish)

- the pilot is now: two sites (dunmore and pellam), three features (intake scan + photo, automated grading, disposition routing), one vendor (tellimark). F4 auto-refund is deferred, not dead
- dates: dunmore go-live 8/17, pellam go-live 9/14, pilot decision 10/16
- budget: $1.31m, approved. not touched since 5/11
- dana said the one thing she is nervous about is not the cells. it's the number the UAT produces and whether the glossy items drag it down
- she also said she doesn't want any more scope. no third site, no new features, until the pilot decision. marguerite agreed, wrote it down as a decision: scope is frozen as of today

## more on commissioning, because dana asked what "commissioned" means

- sunniva's definition: cell is mechanically safe-to-run per tellimark's checklist, connected to kestrel, calibrated with 100 hfh items, and agrees with the tellimark reference set at their lab's number (about 94% on the standard set). it does not mean accepted by hfh. acceptance is uat
- dana asked who signs commissioning. sunniva: tellimark signs, tobias countersigns that the cell is installed as agreed. marguerite: uat sign-off is separate and is dana's
- the associate training question came up again from dana: when do the associates learn to use the cells? marguerite: august, 8/3 to 8/14, and the floor lead sessions before that. tobias nodded and moved on to the next point
- dana asked about throughput in commissioning. sunniva: each cell has run 40 items an hour in the first test runs, nowhere near 700 a day, but that's with an engineer standing over it. she expects full rate after calibration
- raj noted the prod kestrel smoke test is the first time hfh data touches tellimark's connector outside the sandbox. he asked the security team to watch the access log that night. fine

## r7 glossy items (wen's risk)

- wen's category floor paper reached marguerite fri 6/12. she forwarded it to dana. dana read it. proposal: uat passes only if overall agreement is 92% or better AND no category with 30+ items is below 85%
- dana's reaction: sensible but it's the steering committee's call. goes on the july agenda. nothing decided today. marguerite will tell wen
- sunniva: cross-polarized lighting module for the cells exists. three-week lead time from order. she's checking whether it's included in the contract price. no answer. her calibration procedure is due 6/22 (carried)
- sunniva also said the module can be fitted to all three cells one after another in a day each without changing the install window much if the order goes in this week
- marguerite: so we need to know by this week if we want the module. sunniva will come back thursday with price and lead time
- dana: if it's less than the contingency she does not need to see it. marguerite said that's $0.044m. dana said "then ask me if it's more"
- R7 open

## r6 pellam cabling

- raj: first contractor survey 6/24 (confirmed in writing this time). the second contractor never replied, raj has given up on them
- no quote yet, still. so no cost, no duration
- halvard: cabling must be finished before the lite cell arrives week of 8/3. contractor lead time after the survey unknown
- raj said if the quote comes in over contingency it has to go to dana. dana: same line, over $0.044m, call her
- raj's action (survey + quote) carried again. it's been carried since 5/18. he knows
- R6 open

## uat and go-live prep

- uat 7/13 to 7/31 as planned. method is wen's, tellimark's tooling computes the rate, hfh cross-checks, panel disagreements hidden from tellimark until after
- cutover checklist: odalys circulated the full draft on fri 6/12. done
- raj has a disposition check script for uat in his head and will write it during uat prep
- halvard's team: pellam leads will shadow dunmore during uat in july. nothing booked
- marguerite asked everyone to send her any "someone said they'd do X" items they remember, so the action list can be cleaned up before the next sync. nobody had anything. (raj: i have a feeling we've lost one or two, but i can't say which)

## open risks as raj understands them

- R6 pellam cabling
- R7 glossy items
- everything else (R1 to R5) closed

## open actions as raj understands them

- raj: pellam cabling survey + quote (survey 6/24)
- sunniva: written calibration procedure for glossy items, 6/22
- that's all i can think of

## things we still don't have (the list marguerite asked for)

- an actual agreement rate from production or uat. only the demo (93.6% on 250), the tuning set (86.5% on 52 tuned items) and wen's breakdown
- a cabling quote
- a number for what a processed return costs now, vs the $4.10 baseline. nothing measured. the target is $2.60
- the date the cross-polarized module would be fitted, if ordered

## budget

- $1.31m. no change. ines sent spend through odalys: nothing new since the 6/8 numbers (0.58 spent, 1.12 committed)

## next

- 6/22 sync. sunniva brings the calibration procedure and module price. raj brings the 6/24 survey date confirmation (already have it) and, we hope, a first cell commissioned
- dana will be back for the 7/13 uat kickoff
