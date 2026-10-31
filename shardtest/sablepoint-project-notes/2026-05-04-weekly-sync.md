# sablepoint sync 5/4

notes: raj

present: marguerite, tobias, raj, odalys, halvard, sunniva (tellimark), casimir doyle (legal, for the refund item only, left after)
absent: dana, wen, ines, gideon

(wen is out so her two legal items are being reported by casimir directly. ines out so no budget numbers today, see end)

## kestrel / r2

- stable since sat 4/25 on 9.4.1. no incidents in the week. two overnight batch jobs ran clean
- sunniva: tellimark connector certified against 9.4.1 on thu 4/30. raj reran the item-level write test himself yesterday, 40 items, 40 good
- R2 closed. marguerite said it out loud so it's in the notes
- freeze is over. nothing else to do on this

## revised plan (marguerite)

- published to steering committee fri 5/1, as promised (due was 4/27 then 5/1)
- headline dates:
  - tellimark PO 4/14 (done)
  - cells ship 6/9 (same as last week, per sunniva - she says on track)
  - install at dunmore from 6/9
  - uat 7/13 to 7/31
  - training 8/3 to 8/14
  - dunmore go-live 8/17
  - pellam go-live 9/14
  - pilot decision date moves from 7/31 to 10/16 (hypercare at both sites has to run before it)
- A14 (revised plan) done

## staffing plan (tobias)

- done, finally. hr signed off thursday
- content: no one loses their job because of the pilot, in writing, signed by dana and by hr. people move from manual grading to exceptions handling, auditing, and the pellam / dunmore cross-training. some retraining, paid, in work time
- the grade-by-hand job is the one that shrinks. tobias thinks it needs about 14 people at dunmore today. after cells maybe 8-9 on grading/exceptions, the rest to audit and the outbound side that's short-staffed. hr likes that story
- sent to floor leads fri. town hall planned thu 5/14
- R3 stays open until after the town hall, tobias wants to see how it lands
- tobias's A4 is done

## legal on refund trigger (casimir)

- wen asked for an opinion on F4. casimir has one. summary:
  - hfh refund control policy says refunds over $250 per item need a person to review before release. it's a fraud control, signed off by the controller
  - the consumer terms also say refund after "inspection". an automated trigger counts as inspection only if the grade is reliable enough, which no one has measured in production yet
  - so F4 can only auto-release below $250 unless the controller changes the policy. and he wouldn't recommend asking before there's production grade data
- payments team side (raj talked to them wed): to take a grade message and release a refund automatically ledgerline needs a new rule set + testing. their queue: can't start before july. realistically august or later
- marguerite: so F4 would not be ready for dunmore go-live 8/17 at all, and the sub-$250 version still needs the whole ledgerline build. she asked casimir if a "refund-ready flag" with no release is legal. yes: a flag a person acts on is fine
- proposal on the table: cut F4 from the pilot. refund team gets a daily report of graded items instead and releases by hand like today
- dana not here. marguerite will ask dana to decide next week (5/11). ines to cost it. nobody here has authority to cut a feature
- casimir noted: threshold is $250 per item, not per order. odalys asked, he confirmed

## photo retention (R4), legal

- casimir: has a draft. 45 days from the refund closing was the first idea, but he wants the privacy officer to read it. not done. wen's action carried (due 5/18)
- until then tellimark's default 90 days stays on, we agreed to set it shorter once there's a policy

## security questionnaire (R5)

- raj: 90% done. waiting on tellimark answers for two items (where the bucket lives, who at tellimark can see photos). sunniva owes them
- due today, not done. new date 5/11

## pellam (halvard)

- survey of the floor half done. halvard has a lane picked, lane 2 at the north end, near the dock door
- he needs a floor drawing from facilities, not yet. due 5/4, not done, carried
- he asked about cabling. raj doesn't know yet, never been to pellam
- he also asked whether pellam gets the same grading cell. sunniva: it's the lite cell, one camera station, slower (600 a day). halvard happy with that

## tellimark (sunniva)

- status note went out 5/1. components all booked, no shortage risk
- she's asking for the 50 glossy / reflective / transparent items for tuning. tobias has 38 so far. wen has the rest on her shelf (tobias said) and will bring them over

## the glossy sample set and tuning (more detail, sunniva)

- tellimark needs the sample set in their hands before the cells ship so the model is tuned before it arrives. they will take photos of the items on a turntable at dunmore, wednesday of the week of 5/18, and send the images to their lab
- she wants a mix: glazed ceramics, chrome small appliances, mirrors, glass lids, clear plastic storage, high-gloss furniture panels. tobias said the returns hall has plenty of all of these in any given week, the problem is that nobody keeps them
- wen's shelf from the april demo already holds some. tobias will keep a bin at lane three marked "sablepoint samples" and ask the associates to toss in glossy items as they come
- sunniva said the lab tuning takes about 10 working days. if the images arrive by 5/20 the tuned model is in the cells before they ship
- raj: where do the images go? tellimark's bucket. is the bucket the same one as the production photos? sunniva: no, a separate lab bucket. raj wants that in the questionnaire answers. he'll check it's in there

## other bits

- tobias asked casimir if the town hall can say the pilot does not change anyone's pay grade. casimir: say what the hr memo says and nothing more
- odalys asked if the next sync needs a legal seat. casimir: only if dana's decision on F4 needs something from him. he'll be on call
- halvard asked who at dunmore he can shadow before pellam goes live. tobias offered a week on the floor in july during uat. noted, not scheduled
- raj reminded everyone the sandbox is 9.4.1 now and anything tested on 9.3 should be retested

## budget

- ines not here. current budget is 1.38m (revised 4/13). pellam pricing due from ines 5/11 and the F4 cost question may move it again
- fee was settled at $46k last week so nothing to add

## odalys

- she wrote up the town hall invite. 5/14 at 2pm, dunmore hall
- she also corrected the plan wiki page (sync notes had the wrong PO date for tellimark in one place; it is 4/14)

## actions

- marguerite: ask dana to decide on F4 at the 5/11 sync
- ines: cost of cutting F4 and price of pellam, 5/11 (pellam was already hers)
- raj: finish security questionnaire, 5/11
- halvard: floor drawing + survey, 5/18 (moved from 5/4)
- wen: retention policy from legal, 5/18
- sunniva: answers to two questionnaire items, 5/6
- tobias: collect glossy samples, 5/18

next 5/11. dana joining.
