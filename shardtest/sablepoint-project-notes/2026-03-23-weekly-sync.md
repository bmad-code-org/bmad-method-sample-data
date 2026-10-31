# sablepoint sync 3/23

notes: raj

present: marguerite, tobias, raj, wen, gideon, jules (corvane), odalys (new, project coordinator, started this week)
not here: dana, ines

## odalys

- odalys brun joins as coordinator. takes scheduling, invites, the action list
- she'll take notes some weeks. rotation is wen / raj / odalys now
- marguerite still owns the risk register

## corvane lead time (big one)

- jules came in with bad news. cells lead time goes from 10 weeks to 16 weeks
- cause: the optical sensor modules. their supplier (halden optics) has a shortage, allocation cut, nothing before the end of april at best
- so cells now land about the week of june 29, not may 11. jules said this was the first he heard of the exact number, got it from corvane supply chain on friday
- marguerite: go-live of june 22 is not possible with 16 weeks. nobody argued
- jules offered partial shipment: 2 of 4 cells earlier, other 2 later. no dates. will find out
- tobias asked if cells could be built without the new sensors. jules: no, same module in every cell
- marguerite wants a recovery plan from corvane by 3/30, not a status update
- R1 goes red. still open
- no budget change yet. ines not here so nobody wanted to guess on cost of delay
- no decision on vendor at all. just asked for recovery plan

## grade definitions

- wen: v2 done, customer service signed off thursday (3/19). A / B / C / salvage, packaging rule only for packaging-sensitive items
- decision: grade definitions v2 approved. final for the pilot unless the grading model forces a change
- wen asked who owns outlet pricing for grade C. nobody knew. tobias thinks merchandising. parked

## kestrel field list

- raj: still not done, about 80%. sorry
- the item attribute docs are thin. had to ask kestrel support for the table layout
- should finish this week
- carried

## safety / guarding

- gideon: corvane drawings came wednesday but partial. no stop circuit diagram, no light curtain spec
- he can't sign off anything from this
- jules says full set "next week"
- gideon's review date stays march 30 on paper but he says it'll slip until the drawings are complete
- tobias did mark up the pallet routes, sent it to gideon

## staff concern -> new risk

- tobias: night and evening shift leads are asking what the cells mean for jobs. two of them asked him directly this week. rumor going around that dunmore is cutting returns staff
- marguerite: kickoff said no headcount reduction caused by the pilot. needs to be said out loud to the floor, in writing
- logged as R3, staff concern about role changes. owner tobias
- tobias to write a staffing plan: what the floor looks like with the cells, where people move to. due 4/6
- wen suggested hr gets involved. tobias will talk to hr

## more on the lead time, because people asked

- what 16 weeks does to the plan, rough: design freeze 4/10 doesn't change, but cells delivery goes from may 11 to about june 29. install window (3 weeks) then runs into mid july. uat after that. go-live somewhere in august at best. marguerite did NOT put a date on it and asked me not to write one down. so no date here
- jules explained the supplier thing in more detail. halden makes the sensor modules for a whole bunch of robotics firms, one of their fabs had a yield problem in feb. they cut allocations to smaller buyers. corvane is mid sized so it got cut
- jules said corvane tried to buy modules on the spot market. price was nearly double and no guaranteed delivery. corvane wouldn't pass that on, he says, but he won't put that in writing yet
- ?? raj asked if there's a cheaper sensor swap. jules: would need re-certification, 12+ weeks on its own
- tobias worried about floor space. cells arriving in two batches means the hall has half-built lines sitting around for weeks. gideon agrees, doesn't like partial installs
- marguerite: she will not commit to a revised date until she has the recovery plan. steering committee gets "red, recovery plan due" and nothing else
- wen asked whether any of this changes the scope. marguerite: no. scope is scope
- jules left the call after this item, said he had another meeting. he came back for safety

## raj's side notes on the integration (not for discussion, just so it's written down)

- kestrel 9.3 sandbox is up. i can write test dispositions to it by hand
- not tested yet: whether corvane's connector can write to the item record. their docs say "inventory disposition via standard interface". that could mean the item or it could mean the pallet. need to ask jules for a test build. asked him in chat. no answer
- 9.4 upgrade still on for 4/20 to 4/24. freeze 4/17 to 4/27 stands
- ledgerline: payments team (not us) says they can take a grade message in the test environment from about may. nobody has the spec. i have asked for it twice

## odalys's questions in her first meeting (answers, for the record)

- who decides a schedule change? marguerite, up to one week within a milestone. anything bigger, dana
- where do notes live? the project wiki, one page per week, and the notes-taker uploads by wednesday noon
- what is the risk register? a table marguerite keeps. r1 lead time, r2 kestrel upgrade, and now r3. odalys gets edit access
- what do action items look like? owner, due date, what. if it isn't done by the due date it moves to the next sync with the new date. nobody should have to guess
- odalys also asked if there is a list of who is on the invite and who is optional. optional: dana (steering only), gideon (safety items), vendor guests (jules)
- tobias offered to walk her round the returns hall after the meeting. she said yes

## what the steering committee will and won't hear

- they hear: lead time risk is red, recovery plan due 3/30, grade definitions approved, staffing risk logged, budget unchanged at $1.20m
- they don't hear: any talk of alternates. marguerite was clear, saying vendor-change words to the committee before dana asks would turn into rumors by lunch
- jules asked to see the steering deck. marguerite said no, the committee papers are internal, but she will tell him what the committee asked
- odalys will send the pre-read to dana. dana reads them on thursdays

## other

- sablepoint will go on the steering committee agenda march 27, marguerite presenting. she'll say the lead time is a risk and a recovery plan is due, no vendor change on the table
- photo storage question still parked

## actions

- jules: recovery plan with real dates, 3/30
- jules: full guarding drawings incl stop circuits and light curtains, 3/30
- raj: finish kestrel disposition field list, 3/30
- gideon: safety review of cell guarding, 3/30 (will slip with drawings)
- tobias: staffing plan for the floor, 4/6
- wen: ask merchandising who owns outlet pricing for C, 3/30
- odalys: send steering committee pre-read to dana, 3/25

## done this week

- grade definitions (wen)
- pallet route mark-up (tobias)
- partial drawings (jules), see above
- customer service sign-off date (wen), it was 3/19

next: 3/30
