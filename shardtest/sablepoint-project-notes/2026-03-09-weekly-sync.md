# Sablepoint weekly sync, 2026-03-09

Notes by: Wen Tashiro
Time: Monday 10:00 to 10:55, returns hall meeting room and video

## Attendees

| Name | Role |
| --- | --- |
| Marguerite Oyelaran | Program lead (chair) |
| Tobias Lindqvist | Dunmore operations manager |
| Raj Anwaar | IT integration lead |
| Wen Tashiro | Returns operations analyst |
| Ines Castellanos | Finance business partner |
| Jules Brandt | Corvane Robotics, account lead |

Absent: Dana Okafor, Gideon Park.

## Agenda

1. Corvane purchase order and lead time
2. Kestrel WMS integration and the 9.4 upgrade
3. Grade definitions
4. Budget split
5. Risks and actions

## 1. Corvane purchase order and lead time

Jules confirmed that the purchase order for four grading cells was issued on 2026-03-02 as planned and that Corvane has booked the order into its build schedule. The 10-week lead time quoted at kickoff stands, which puts delivery of the cells at Dunmore on 2026-05-11. Jules said the main dependency is the supply of optical sensor modules, which Corvane buys from outside suppliers, and that Corvane would warn the team at once if any supplier gave a later date.

Marguerite asked Jules for a written build plan with the intermediate dates, so that HFHG can see the point at which the lead time becomes fixed. Jules agreed to send a plan by the next sync. Tobias asked whether Corvane would deliver all four cells together or in batches. Jules said the baseline is a single delivery, but a split delivery of two plus two is possible if it helps the floor.

R1 (vendor lead time) stays open and amber.

## 2. Kestrel WMS integration and the 9.4 upgrade

Raj reported that Kestrel's vendor has still not confirmed the dates for the 9.4 upgrade. The tentative window is still 2026-04-20 to 2026-04-24. He said the interface work cannot be finished before the upgrade because the 9.4 release changes the item attribute tables that the disposition codes live in, so the team will build against 9.3 and retest against 9.4.

Raj has begun listing the Kestrel fields that carry disposition codes. He said Corvane's documentation claims that its connector writes dispositions to the item record, and he wants to test that claim against a sandbox before the design freeze.

R2 (Kestrel upgrade) stays open and amber until the dates are confirmed.

## 3. Grade definitions

Wen presented a first draft of the four grades.

| Grade | Draft definition | Route |
| --- | --- | --- |
| A | No visible wear, all parts and original packaging present | Restock as new |
| B | Light wear or missing outer packaging, fully functional | Restock as open-box |
| C | Cosmetic damage or missing minor parts, repairable | Refurbish or outlet |
| Salvage | Broken, unsafe or incomplete beyond repair | Recycle or liquidate |

Discussion centered on how to treat missing packaging. Tobias argued that packaging matters a great deal for small appliances and not at all for linens, so the rule should depend on item category. Wen noted that a per-category rule makes the grading model harder to configure. Ines asked how grade B and grade C would price in the outlet channel, since the grade definitions drive the value recovered per unit.

Decision: the pilot uses the four-grade scale A, B, C and Salvage. The packaging rule is left to the first draft's wording until customer service has reviewed it.

## 4. Budget split

Ines said procurement has asked for the $1.20M budget to be shown as capital and operating lines, because capital items are approved through a different process. She has the kickoff table and will confirm it with procurement this week. She does not expect changes to the total.

### Floor readiness (added under item 3 at Tobias's request)

Tobias described the state of the returns hall. Lanes one and two sit nearest the dock doors and currently take about 60 percent of parcels on a normal day. If those lanes are given to the pilot, the remaining four lanes absorb the rest, and he expects a visible queue at peak. He asked that the pilot not go live in the same week as any promotion that is expected to raise returns. Marguerite noted that the kickoff brief assumes no peak falls inside the build and asked Tobias to bring the promotional calendar for June and July to a later sync.

Tobias also asked who will clean and calibrate the cells day to day. Jules said Corvane supplies a maintenance guide and a vendor support line, and that associates can do routine cleaning. Calibration is done by Corvane technicians during commissioning and then at intervals that Jules will confirm. Ines noted that vendor support is a line in the operating budget at $0.04M and asked that the support terms be written down before the line is spent.

### Outlet channel (added under item 3 at Ines's request)

Ines asked how grade C items are sold today. Wen explained that refurbishable items go to a cage at the back of the hall, a small team repairs what it can, and what is left is sent to the outlet channel through a weekly truck. The outlet channel prices by category, not by grade, so a grade-C lamp and a grade-B lamp can sell for the same amount. Ines said finance will not count a recovery benefit from the pilot until the outlet channel prices by grade. That benefit is not part of the success measures in the kickoff brief, so the group agreed to leave it out of the pilot case and note it for the steering committee.

## 5. Risks and actions

No new risks were raised. Tobias mentioned informally that some floor staff have asked what the project means for their jobs. Marguerite asked him to say whether this should become a logged risk once he has talked with more of the shift leads.

### Meeting rhythm and reporting

Marguerite described how the weekly sync will run. Each meeting starts with last week's actions, then the open risks, then decisions needed, then anything new. Notes are kept by a rotating note-taker and are posted to the project wiki by Wednesday noon. Each note-taker records attendance, decisions with the name of the person who made them, and actions with an owner and a due date. Raj asked whether the risk register should be copied into every set of notes. Marguerite said no: the register lives in one place and the notes only record changes to it. Wen asked for the format of the action table to be agreed so that carried items can be compared from week to week; the group agreed to use owner, due date and status as the three columns.

### Parking lot

- Where photographs are stored once the cells are running.
- Whether the refund team will see the grade before F4 is live.

### Action items

| Action | Owner | Due | Status |
| --- | --- | --- | --- |
| Confirm capital and operating split with procurement | Ines Castellanos | 2026-03-16 | New |
| List the Kestrel fields that carry disposition codes | Raj Anwaar | 2026-03-16 | New |
| Draft and circulate grade definitions for review | Wen Tashiro | 2026-03-23 | New |
| Send the intermediate build plan | Jules Brandt | 2026-03-16 | New |
| Confirm which two lanes in the returns hall are cleared | Tobias Lindqvist | 2026-03-16 | New, from kickoff |
| Confirm weekly sync schedule and invite list | Marguerite Oyelaran | 2026-03-09 | Done |

## Next meeting

Monday 2026-03-16, 10:00. Gideon Park is invited to discuss a safety review of the cells.
