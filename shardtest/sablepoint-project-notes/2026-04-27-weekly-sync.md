# Sablepoint weekly sync, 2026-04-27

Notes by: Wen Tashiro
Time: Monday 10:00 to 11:10, returns hall meeting room and video

## Attendees

| Name | Role |
| --- | --- |
| Marguerite Oyelaran | Program lead (chair) |
| Dana Okafor | Executive sponsor |
| Tobias Lindqvist | Dunmore operations manager |
| Raj Anwaar | IT integration lead |
| Wen Tashiro | Returns operations analyst |
| Ines Castellanos | Finance business partner |
| Odalys Brun | Project coordinator |
| Halvard Eze | General manager, Pellam distribution center (new) |
| Sunniva Marsh | Tellimark Systems, account lead (vendor guest) |

Absent: Gideon Park.

## Agenda

1. Review of last week's actions
2. Kestrel WMS 9.4 upgrade
3. Scope change: a second site
4. Tellimark schedule
5. Floor plan
6. Risks and actions

## 1. Review of last week's actions

| Action | Owner | Status |
| --- | --- | --- |
| Issue purchase order to Tellimark | Ines Castellanos | Done 2026-04-14 |
| Notify Corvane in writing | Marguerite Oyelaran | Done 2026-04-14 |
| Negotiate the Corvane cancellation fee | Ines Castellanos | Done. Settled at $46,000. See below. |
| Review Tellimark security questionnaire and respond | Raj Anwaar | In progress; due 2026-05-04 |
| Publish revised plan to the steering committee | Marguerite Oyelaran | Carried; now due 2026-05-01 |
| Staffing plan for the floor | Tobias Lindqvist | Carried; HR review not finished |
| Ask Tellimark about photograph storage and retention | Wen Tashiro | Done 2026-04-20. Default is 90 days in a cloud bucket. |
| Floor plan for three cells in lanes one and two | Tobias Lindqvist | Done. See item 5. |
| Ask legal for a written retention policy for item photographs (R4) | Wen Tashiro | In progress; due 2026-05-18 |
| Ask legal for an opinion on the automatic refund trigger | Wen Tashiro | In progress; due 2026-05-04 |

Ines reported the Corvane cancellation fee. Corvane first claimed 10 percent of the order value. After a breakdown of the work it had done and an offset of the deposit, the two sides settled at $46,000. That is below the $50,000 placeholder in the budget, so the revised total of $1.38M is unchanged and the $4,000 difference stays in contingency.

## 2. Kestrel WMS 9.4 upgrade

Raj reported that the upgrade finished on Saturday 2026-04-25, one day after the planned window closed. The migration of the item attribute tables failed its validation step on Thursday and was rolled back. Kestrel's vendor found a regression in how the migration handled custom attributes and released a patch, version 9.4.1, on Sunday 2026-04-26. The upgrade was then completed on version 9.4.1 and the system has been stable since.

Raj has rerun his sandbox tests against 9.4.1. The disposition write-back works. Sunniva said Tellimark will certify its connector against 9.4.1 this week.

The change freeze that covered 2026-04-17 to 2026-04-27 ends today. Marguerite said R2 (Kestrel upgrade) stays open for one more week to see whether the system remains stable, and will be closed at the next sync if it does.

## 3. Scope change: a second site

Dana announced a change to the scope of the pilot.

Decision, taken by Dana Okafor: the Pellam distribution center is added to the pilot as a second site. Dunmore remains the first site and the main one.

Dana gave her reasons. Pellam handles about 31 percent of HFHG returns, against Dunmore's 54 percent. If the pilot proves itself only at Dunmore, the steering committee will still not know whether the design travels to a building with a different layout and a different team. She would rather learn that during the pilot than in a network rollout. She also said the switch to Tellimark made this affordable, because Tellimark offers a smaller grading station that was not available from Corvane.

The scope at Pellam is deliberately smaller than at Dunmore.

| Item | Dunmore | Pellam |
| --- | --- | --- |
| Intake scan and photo (F1) | Yes | Yes, one lane |
| Automated grading (F2) | Three cells | One Tellimark Lite cell |
| Disposition routing (F3) | Yes | Yes |
| Refund trigger (F4) | In scope | In scope, at the same time as Dunmore |
| Throughput target | 2,100 units per day | 600 units per day |
| Go-live | 2026-08-17 | 2026-09-14 |

Halvard Eze joined the meeting for this item and will join the weekly sync from now on. He said his floor is smaller than Dunmore's and has one lane suited to returns. He asked about staffing and was told that the same no-reduction commitment applies at Pellam. He will survey the floor and bring a plan.

Budget impact: Ines will price the Pellam addition, which includes the Lite cell, stations, network work and training. She has no figure yet and asked that nobody quote one. The total stays at $1.38M until she reports.

Marguerite noted that the Pellam go-live of 2026-09-14 is four weeks after Dunmore's, and that this places the end of the pilot, and the decision about a rollout, later than the kickoff brief planned. She will fold this into the revised plan.

## 4. Tellimark schedule

Sunniva confirmed the build schedule. The Tellimark cells ship on 2026-06-02. Installation at Dunmore follows from 2026-06-09. She said the build is on track with no component risk so far, and that she will send a status note every second Friday. The next one is due on 2026-05-08.

Tobias asked how long installation takes per cell. Sunniva said Tellimark's technicians install one cell in about three days and the three Dunmore cells can run in parallel with two crews. Commissioning follows.

## 5. Floor plan

Tobias presented the floor plan for three cells in lanes one and two, with lane three kept clear as an overflow lane and staging area. The three cells sit in a row along the north wall, and the conveyor from the dock doors reaches all three. The pallet route that crosses lane two at the dock end is moved to the south side. He used the cell dimensions that Sunniva sent last week.

The plan was accepted. Raj noted that the network drops he needs for each cell are along the north wall and already exist, so no cabling work is expected at Dunmore.

## 6. Risks and actions

| ID | Risk | Status |
| --- | --- | --- |
| R2 | Kestrel WMS 9.4 upgrade | Open. Upgrade complete on 9.4.1; one stable week needed before closing. |
| R3 | Staff concern about changing roles | Open. Staffing plan with HR. |
| R4 | Photograph retention and personal data | Open. Legal policy requested. |
| R5 | Tellimark security and data handling | Open. Questionnaire due 2026-05-04. |

### Action items

| Action | Owner | Due | Status |
| --- | --- | --- | --- |
| Publish revised plan with new dates to the steering committee, including the second site | Marguerite Oyelaran | 2026-05-01 | Carried |
| Staffing plan for the floor | Tobias Lindqvist | 2026-05-04 | Carried |
| Respond to Tellimark security questionnaire | Raj Anwaar | 2026-05-04 | Carried |
| Legal opinion on the automatic refund trigger | Wen Tashiro | 2026-05-04 | Carried |
| Legal retention policy for item photographs | Wen Tashiro | 2026-05-18 | Carried |
| Survey the Pellam floor and bring a plan for one intake lane | Halvard Eze | 2026-05-04 | New |
| Price the Pellam addition | Ines Castellanos | 2026-05-11 | New |
| Certify the Tellimark connector against Kestrel 9.4.1 | Sunniva Marsh | 2026-05-01 | New |

## Next meeting

Monday 2026-05-04, 10:00. A representative of legal is invited for the refund trigger item.
