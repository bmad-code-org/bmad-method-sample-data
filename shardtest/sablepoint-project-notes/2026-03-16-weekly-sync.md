# Sablepoint weekly sync, 2026-03-16

Notes by: Wen Tashiro
Time: Monday 10:00 to 11:05, returns hall meeting room and video

## Attendees

| Name | Role |
| --- | --- |
| Marguerite Oyelaran | Program lead (chair) |
| Tobias Lindqvist | Dunmore operations manager |
| Raj Anwaar | IT integration lead |
| Wen Tashiro | Returns operations analyst |
| Ines Castellanos | Finance business partner |
| Gideon Park | Safety and compliance |
| Jules Brandt | Corvane Robotics, account lead |

Absent: Dana Okafor.

## Agenda

1. Review of last week's actions
2. Safety review of the grading cells
3. Kestrel WMS upgrade and a change freeze
4. Grade definitions, version 1
5. Corvane build plan
6. Risks and actions

## 1. Review of last week's actions

| Action | Owner | Status |
| --- | --- | --- |
| Confirm capital and operating split with procurement | Ines Castellanos | Done. Procurement accepted the split in the kickoff brief: $0.84M capital, $0.36M operating. The total is unchanged at $1.20M. |
| List the Kestrel fields that carry disposition codes | Raj Anwaar | Carried. About 60 percent complete. Blocked on documentation for the item attribute tables. |
| Send the intermediate build plan | Jules Brandt | Done. Plan circulated on 2026-03-12. Cells are built in two batches of two at Corvane's plant and consolidated for shipping. |
| Confirm which two lanes in the returns hall are cleared | Tobias Lindqvist | Done. Lanes one and two are cleared, with lane three held in reserve as overflow. |
| Draft grade definitions | Wen Tashiro | Carried. Version 1 is on today's agenda; due date unchanged. |

## 2. Safety review of the grading cells

Gideon joined his first sync. He explained that any equipment with moving parts, laser scanning or automatic guarding has to be reviewed before it is energized on the floor. The review covers guarding, light curtains, emergency stops, forklift and pedestrian traffic around the cells, and the cell's electrical supply. He cannot start until he has the vendor's installation drawings and guarding specification.

Jules said Corvane has drawings for its standard cell, but the Dunmore layout is not final, so the drawings would be partial. Gideon said partial drawings are fine to begin with, as long as they show the guard dimensions and the stop circuits. Jules agreed to send them by 2026-03-23.

Tobias raised forklift traffic at lane two, where a pallet route crosses the lane at the dock end. Gideon asked for a plan view of the hall with the pallet routes drawn in. Tobias will mark it up on the floor drawing.

Outcome: Gideon will own the safety review of the cell guarding, to be completed by 2026-03-30 if the drawings arrive on time.

## 3. Kestrel WMS upgrade and a change freeze

Raj reported that Kestrel's vendor has now confirmed the 9.4 upgrade for 2026-04-20 to 2026-04-24. He proposed a freeze on configuration changes to the Kestrel item tables from 2026-04-17 to 2026-04-27, because a change made just before the upgrade could be lost or corrupted in the migration.

Marguerite asked what the freeze costs the pilot. Raj said the interface build is mostly in the integration layer and not in Kestrel's own configuration, so the freeze costs little provided the disposition code fields are agreed before it starts. Tobias had no objection from the floor side.

Decision: no changes to Kestrel configuration for the pilot between 2026-04-17 and 2026-04-27.

R2 (Kestrel upgrade) remains open. The risk is now narrower, since the dates are confirmed, and moves to green-amber pending the upgrade itself.

## 4. Grade definitions, version 1

Wen circulated version 1 of the grade definitions to the team before the meeting. The changes from the draft in the previous week are small. Missing packaging now counts against grade A only for items marked in the item master as packaging-sensitive, which is a flag Tobias says the master already carries for small appliances and electronics. Linens, cookware and furniture are not packaging-sensitive.

Ines asked whether the outlet channel can use the grade names directly. Wen said that the outlet team had asked for the C grade to be split in two, repairable and cosmetic-only. After discussion the group decided to keep a single C grade for the pilot and to tag the sub-reason in the disposition note.

No decision yet on customer service sign-off. Wen will approach the customer service lead and bring a sign-off date to the next sync.

## 5. Corvane build plan

Jules walked through the build plan. Frames and conveyors are made in weeks one to four, sensor modules are fitted in weeks five to seven, and factory acceptance testing takes weeks eight and nine, leaving week ten for shipping and delivery. Optical sensor modules are the only component Jules marked as at risk, because their supplier has been quoting longer delivery times to the industry. Jules did not have a firm date for them and said he would know more within a week or two.

Marguerite asked that the next sync include a confirmed date or a clear statement that none exists. R1 (vendor lead time) stays open and amber.

### Notes on the refund team and the photographs

Two parking-lot items from last week were touched on briefly. Wen said the refund team currently looks up each returned item in Kestrel by hand before releasing a refund, and asked that the pilot's design keep a simple way for them to see the grade. Raj agreed that the grade will be written to the item record and shown in the same screen the refund team already uses. Ines asked whether the refund team's workload would fall once the cells are running; Wen said she expects release times to fall but cannot yet quantify it.

On photographs, Gideon asked where the images are kept, since they may show people's belongings. Nobody had an answer. Marguerite said the question belongs in the vendor discussion once the cells are closer to delivery and that it should be logged as a risk if it is still open at the April syncs. For now it stays in the parking lot.

### Reporting for the first steering committee

The first steering committee is on 2026-03-27. Marguerite will present the schedule, the budget and the two open risks. She asked each owner to send a one-line status by the end of Thursday 2026-03-19. Ines will confirm the budget split in her line, now that procurement has accepted it. Jules asked to see the slide that mentions Corvane. Marguerite said she would share the schedule slide but not the risk page.

## 6. Risks and actions

| ID | Risk | Status |
| --- | --- | --- |
| R1 | Vendor lead time | Open, amber. Sensor module date unconfirmed. |
| R2 | Kestrel WMS 9.4 upgrade | Open, narrowed. Upgrade dates confirmed; change freeze agreed. |

### Action items

| Action | Owner | Due | Status |
| --- | --- | --- | --- |
| List the Kestrel fields that carry disposition codes | Raj Anwaar | 2026-03-23 | Carried |
| Draft and circulate grade definitions for review | Wen Tashiro | 2026-03-23 | Carried, v1 circulated |
| Safety review of cell guarding | Gideon Park | 2026-03-30 | New |
| Send partial installation and guarding drawings | Jules Brandt | 2026-03-23 | New |
| Mark pallet routes on the floor drawing of the hall | Tobias Lindqvist | 2026-03-23 | New |
| Bring a customer service sign-off date for grade definitions | Wen Tashiro | 2026-03-23 | New |

## Next meeting

Monday 2026-03-23, 10:00. Marguerite plans to introduce a project coordinator.
