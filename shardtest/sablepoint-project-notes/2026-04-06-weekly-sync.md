# sablepoint sync 4/6

notes: raj

present: marguerite, tobias, raj, ines, odalys, jules (corvane, first half only)
absent: dana, wen, gideon

## escalation call, held thursday 4/2

- marguerite + dana + corvane vp (their name wasn't minuted, jules doesn't know it either, ha) on a call
- corvane vp said sorry, said 16 weeks is firm, said item-level connector is q4. no movement on either
- corvane put a pilot workaround on the table: associate re-keys the item code at a handheld at the end of the line. ~40 sec / unit per my estimate last week. corvane's own estimate is 25 sec. marguerite: still too slow either way, 1,800/day target dies
- dana's words per marguerite: "i'm not paying for a pilot that can't prove the thing it's piloting"
- marguerite's action from last week (book call) is done

## jules (first half)

- jules was here for the first two items then dropped off by design. we wanted to talk without him
- he repeated what the vp said. he also said corvane could be flexible on cancellation terms "if it came to that". interesting. nobody replied
- partial shipment still on table (2 cells wk 12, 2 cells wk 16)
- stop circuit diagram for gideon: not sent yet. jules says "this week". that's the third time

## alternates (me + marguerite)

- looked at 3 vendors, narrowed to 2 after a couple of calls:
  - tellimark systems. native kestrel connector, item-level writes (they showed us a reference site on 9.3). lead time 7 weeks from PO. three cells at about 700 units a day each. price higher than corvane per cell
  - brightwater labs. cheaper. no kestrel connector at all, they'd write one, 20+ weeks. out
- so tellimark is the only real alternate
- tellimark can do an on-site demo at dunmore thursday 4/9. they bring a cell on a truck and grade a sample set of our returns. sunniva marsh is their account lead
- marguerite wants the demo to use 250 real items from the returns hall, a mix of categories, graded by a human panel first so we have something to compare to. tobias will pull the items and wen's panel will grade them (wen is out today but this was agreed with her by email)

## decision for dana (not yet made)

- plan: corvane gets until friday 4/10 to give a written commitment on (a) delivery date and (b) item-level connector date, with nothing "roadmap" about it. no commitment = we recommend a swap
- marguerite will take the demo result and the corvane answer to dana on monday 4/13 and dana decides then
- ines: needs a cost scenario for a swap before the 13th. what a swap costs vs what staying costs. cancellation, the price difference on cells, any rework on integration
- ines said right now the budget is $1.20M and nothing has been spent beyond the deposit on corvane's PO. she will include cancellation exposure. she doesn't know the number yet. corvane's contract has a cancellation clause but she hasn't had legal read it

## staffing plan (tobias)

- not done. hr wants a pass. due now 4/20
- hr says a short statement from dana helps. marguerite asked dana, dana will send something this week. tobias isn't blocked on it
- r3 stays open. tobias says rumor is calmer after the all-hands but not gone

## kestrel

- freeze 4/17 to 4/27 unchanged. upgrade 4/20 to 4/24
- 9.3 sandbox still fine
- raj wants every integration test case done by 4/16 so we're not testing during the freeze. with a vendor swap this probably moves. flagged it

## design freeze

- design freeze was 4/10 in the kickoff plan. marguerite: it's not happening on 4/10. no point freezing a design for a vendor who might leave
- nobody objected. freeze is parked until the vendor question is settled

## floor impact of a swap (tobias, asked for the record)

- if tellimark wins, the floor plan changes: 3 cells not 4, different footprint. tobias needs the dimensions from sunniva before he can redraw lanes one and two. he asked for them with the demo
- the demo uses lane three as staging, so no change to lanes one and two before the decision
- lane two pallet route: no change until the cells are positioned
- tobias also noted that three cells take less floor than four. lane three could stay free as overflow, which he likes
- nothing about guarding came up in this part

## odalys

- the steering committee deck now has red on r1 plus the connector gap. odalys will send the revised slide
- she asked if risks need ids for the connector gap. marguerite: no, it's part of R1, if we swap vendors the whole R1 closes anyway

## actions

- marguerite: take corvane answer + demo result to dana, 4/13
- raj + marguerite: alternates shortlist, DONE
- tobias: pull 250 items for the demo and have the panel grade them, 4/8
- wen: panel grading of the 250 items, 4/8 (by email, she is out)
- ines: swap cost scenarios, 4/13
- tobias: staffing plan, now 4/20
- gideon: safety review, no date. still no stop circuit diagram. (gideon wasn't here, flagging)
- jules: written commitment on date + connector, 4/10
- jules: stop circuit diagram, 4/10
- odalys: send revised steering slide, 4/7

## more on corvane's two answers (the part raj thinks matters most for the minutes)

- on the lead time: the vp said that even a perfect month wouldn't pull it under 14 weeks, and that he couldn't promise a perfect month. marguerite asked about buying modules on the spot market. he said corvane has tried and won't do it at the price
- on the connector: item-level is a rewrite of the write path, not a setting. "q4" means a release candidate in q4, not shipped and certified at a customer. raj asked about a beta. no beta
- the workaround, in detail: associate scans the item after the cell, a handheld app shows the pending disposition, they confirm or edit it, which posts the item code to kestrel. raj says it also loses the link between the photo and the item if two items overlap on the belt. corvane says that doesn't happen. raj has seen it in their video
- dana asked what the pilot would still prove with corvane's workaround. marguerite: grading accuracy and floor flow, yes. the throughput and refund speed, no. dana: then the pilot answers half the question
- marguerite asked dana for a time box. dana: she will decide on 4/13 and not before

## side points

- tobias asked if the 250-item demo disrupts the floor. a bit. he'll use the overflow lane three for the staging
- raj: if tellimark wins, the first thing he needs from them is the connector spec and a sandbox login. he'll ask sunniva for it before the demo so he isn't waiting after
- ines asked what the deposit on the corvane PO was. odalys will find out and put it in the next steering slide. (not in these notes, she'll report)
- the panel: wen asked for 3 graders from the returns team, each grading independently, and the grade the panel agrees on by majority is the reference
- marguerite on communication: she doesn't want the floor hearing "vendor swap" before dana decides. if asked, say we are evaluating options as part of recovery planning
- jules does not know about the demo or the shortlist. nobody tell him. he's on the call again next week only if corvane still has the contract
- next: 4/13, dana joining for the decision
