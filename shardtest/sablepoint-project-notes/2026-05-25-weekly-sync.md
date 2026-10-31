# sablepoint sync 5/25

notes: raj

present: tobias, raj, wen, ines, odalys (chairing), halvard, sunniva (tellimark), gideon (for the delivery item)
out: marguerite (conference, back 5/27), dana, casimir

short on decisions this week, long on logistics. cells are about a week from shipping

## delivery logistics (gideon + tobias)

- gideon joined for this one. cells come on trucks to dunmore dock door 2, tellimark says 3 crates per cell, each crate on a pallet, about 1.1 tonnes for a cell all up
- gideon wants: dock door 2 cleared by 6/8, the route from dock door 2 to lanes one and two marked on the floor with pedestrian exclusion while the pallets move, a spotter for every move, floor loading check on the lane 2 slab (facilities has the drawing, gideon will ask them)
- tobias will give gideon a list of the forklift drivers certified for the pallet jack that fits the crates. narrow aisle by lane one, 2.9 m
- sunniva: tellimark technicians do the unpacking. hfh does the pallet moves. two techs per cell, three days each, cells in parallel with two crews, 6/9 to 6/26 is the install window in the plan, with commissioning inside it
- gideon is on site wednesday to walk the dock route. marking tape ordered by tobias
- odalys asked if gideon needs anything else from the project. gideon: the route and the slab are what he needs for delivery. nothing else came up

## tellimark

- cells ship 6/2 (sunniva), arrive dunmore 6/9 by truck. in transit about 7 days
- she was sorry she hadn't said the arrival date outright before. fine
- lab update on the 52 glossy items due 6/1
- connector certification on 9.4.1 is done, certificate came 5/1 (we had that)
- one question from sunniva: does hfh want tellimark's remote support access turned on at go-live. raj: yes but only through the logged access path from the security conditions. he'll write it down

## uat plan (wen, raj, odalys)

- wen drafted the uat method. summary:
  - fresh sample of dunmore returns over 3 days, 400 items, not the demo set, not the tuning set
  - panel of 3 graders grades each item blind, majority is the reference
  - cells grade the same items
  - pass = overall exact agreement of 92% or better (this is the kickoff target, unchanged)
  - plus throughput run: 2,100 units in one day on the three cells
- raj: also needs a kestrel check that every item has a disposition record afterwards. he'll script it
- uat window 7/13 to 7/31 stays
- wen asked: what if overall passes but a category fails, e.g. mirrors. nobody had an answer. parked. odalys put it on the list for the steering committee

## the plan for the first week of commissioning (sunniva, raj, tobias)

- day 1-3: unpack, anchor, power up the first cell. cells two and three follow in parallel with the second crew
- day 4-5: connector smoke test against the production kestrel, not just the sandbox. raj wants a maintenance window for this, probably an evening, since it writes real dispositions. he'll ask the kestrel ops team for a slot
- week 2: calibration with the tuned model. sunniva's people grade 100 of our items per cell with tobias's associates watching, so the associates know what a bad grade looks like
- week 3: dry runs with real returns in lane one, human grading in parallel
- tobias asked what happens to returns during install. answer: lanes three to six carry the full load, the hall was already running that way in february. he accepts it, asked that no promotion falls in june. wen checked the calendar: there is a garden sale in the week of 6/22, small, she will tell him the expected returns uplift
- halvard asked if his people can watch commissioning at dunmore. sunniva said yes, two at a time, and tobias said the hall is tight but fine

## floor lead training

- tobias: still hasn't proposed dates. he wants the floor leads trained as trainers before the cells are commissioned so they can show their shifts, but not before the cells are on the floor
- sunniva offered tellimark trainers for a half day per group. 12 floor leads, 3 groups
- tobias thinks week of 6/22, after install. dates to follow. due 6/12 (was 5/25)
- ok

## pellam / r6

- halvard has talked to facilities. cable tray runs along the south wall and up to the mezzanine. a run along the tray might avoid the fire doors but the tray is full on the south side, so it'd mean a new tray
- he doesn't have a cost
- raj: still not booked the contractor. the contractor's first survey slot is early/mid june (he hasn't confirmed). action carried, new date 6/12
- ines: if cabling comes out of contingency it's $0.044m. she won't commit until she sees a quote
- halvard worried this is the thing that makes the pellam date (9/14) slip. nobody disagreed. the lite cell arrives week of 8/3 so cabling has to be done by then at the latest

## photo retention / r4

- wen: privacy officer read the draft today (5/26 is tomorrow? the invite was moved, it's today at 2pm). no comments expected. policy still due 6/1
- sunniva: tellimark can set the bucket rule in 15 minutes once there's a number

## sample sizes and the uat panel (more from wen)

- the panel needs 3 graders from the returns team for 3 days. tobias can release them for half days only. wen says that makes it 5 days of panel time spread over a week and a half. the uat window is 15 working days so it fits
- who are the graders? wen picked six names so any three can sit on a given day. she'll make sure no one who graded the april demo set sits on the uat panel, to avoid remembering
- raj asked who counts as final on a disagreement among the three. wen: the majority, and if all three differ the lead grades it. nobody objected
- sunniva asked for the grade definitions v2 as a pdf for the cell config. wen sent it that afternoon

## budget

- ines: no change. $1.31m. nothing new to report. she'll have spend to date for the next sync (said she'd report it first june sync, so 6/1, then said maybe 6/8 since the monthly close is 6/5)
- raj noted, for the record, that the integration labour line is lower than it was because of the F4 cut, and he is fine with it

## odalys / admin

- she'll prepare a cutover checklist draft, goes to next sync (6/1)? wen thinks 6/1 is too soon, odalys will say 6/12
- sync notes: the wiki now has a page per week. raj's 5/4 page and wen's 4/27 page both have the tellimark ship date and they don't match; someone needs to fix one. odalys will look. (did anyone look? no idea)
- next sync 6/1. marguerite back

## actions

- tobias: proposed dates for floor lead training, 6/12
- raj: survey pellam cabling + get contractor quote, 6/12
- wen: retention policy from legal, 6/1
- sunniva: lab agreement rate on 52 items, 6/1
- tobias: dock door 2 cleared + route marked, 6/8
- gideon: floor loading check on lane 2 slab with facilities, 6/5
- odalys: cutover checklist draft, 6/12
- ines: spend to date, 6/8
