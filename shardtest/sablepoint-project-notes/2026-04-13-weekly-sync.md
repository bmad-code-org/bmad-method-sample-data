# Sablepoint weekly sync, 2026-04-13

Notes by: Wen Tashiro
Time: Monday 10:00 to 11:25, returns hall meeting room (no video; no vendor guests)

## Attendees

| Name | Role |
| --- | --- |
| Dana Okafor | Executive sponsor (decision-maker for this meeting) |
| Marguerite Oyelaran | Program lead (chair) |
| Tobias Lindqvist | Dunmore operations manager |
| Raj Anwaar | IT integration lead |
| Wen Tashiro | Returns operations analyst |
| Ines Castellanos | Finance business partner |
| Odalys Brun | Project coordinator |

Absent: Gideon Park. Corvane and Tellimark were not invited.

## Agenda

1. Corvane's written answer
2. Tellimark demo results
3. Cost of a vendor change
4. Decision
5. Revised plan and scope detail
6. Risks and actions

## 1. Corvane's written answer

Corvane sent its written commitment on 2026-04-10, as requested. Marguerite summarized it.

| Question | Corvane's written answer |
| --- | --- |
| Delivery of four cells | 16 weeks from purchase order; two cells could be delivered around week 12 |
| Item-level Kestrel connector | "Targeted" for the fourth quarter of 2026; no firm date |
| Workaround | Associate re-keys the item code at a handheld at the end of the line |

The answer is the same as the one given on the escalation call. Dana said it was not a commitment, as the connector date still carries the word "targeted", and she would not treat it as one.

## 2. Tellimark demo results

Tellimark Systems brought a grading cell to Dunmore on 2026-04-09 and graded 250 items taken from the returns hall in a mix of categories. A panel of three graders from the returns team had graded the same 250 items independently first, and the majority grade was used as the reference. Wen ran the comparison.

| Measure | Result |
| --- | --- |
| Items graded | 250 |
| Exact agreement with panel majority | 234 items, 93.6 percent |
| Differences by one grade step | 12 items |
| Differences by two or more steps | 4 items |
| Kestrel write-back | Item-level disposition written to the 9.3 sandbox for every item |

The target in the kickoff brief is at least 92 percent agreement, so the demo cleared it, with the caveat that it was a one-day sample and not a trial under production conditions. Of the four larger differences, three were glossy or mirrored items: a glazed vase, a chrome kettle and a mirror frame. Wen flagged this as something to watch. Tellimark's account lead, Sunniva Marsh, attended the demo and said the vision model can be tuned for reflective surfaces.

Raj confirmed that the Tellimark connector wrote item-level dispositions to the Kestrel sandbox in every case, which Corvane's connector cannot do. He had received the connector specification and a sandbox login on the day before the demo.

## 3. Cost of a vendor change

Ines presented the cost scenarios she was asked to prepare.

| Item | Staying with Corvane | Switching to Tellimark |
| --- | --- | --- |
| Cells | Four cells, $0.58M | Three cells, $0.69M |
| Cancellation | None | Placeholder of $0.05M for Corvane's cancellation fee |
| Integration | As planned | Plus $0.02M for Tellimark connector set-up |
| Other costs | Delay; no figure | None |

Corvane's contract allows cancellation with a fee of up to 10 percent of the order value. Ines does not yet know what Corvane will accept and has used $0.05M as a placeholder. She noted that the Corvane figures do not include the cost of the delay, since there is no reliable date to cost. The Tellimark cells cost more because the unit price is higher, offset by needing three cells instead of four.

Under the switch scenario the pilot total rises by $0.18M, from $1.20M to $1.38M. The increase is made of $0.11M on cells, $0.05M for the cancellation placeholder and $0.02M for integration.

## 4. Decision

Decision, taken by Dana Okafor at 10:50: the pilot replaces Corvane Robotics with Tellimark Systems as its vendor. HFHG will cancel the Corvane order and issue a purchase order to Tellimark.

Reasons recorded, in the order Dana gave them:

1. Lead time. Tellimark quotes 7 weeks from purchase order. Corvane quotes 16 weeks, caused by a shortage of optical sensor modules.
2. Item-level integration. Tellimark's connector writes item-level dispositions to Kestrel today. Corvane's writes at batch level and has no firm date for a fix, which blocks F3 and F4.
3. Grading quality. Tellimark met the 92 percent agreement target in the demo.
4. Cost. Tellimark costs $0.18M more in total. Dana accepted this because staying with Corvane would not deliver the pilot's purpose.

Dana approved the revised budget of $1.38M. This is the first revision of the pilot budget.

## 5. Revised plan and scope detail

Marguerite proposed the following changes, which Dana approved.

| Item | Kickoff plan | Revised plan |
| --- | --- | --- |
| Vendor | Corvane Robotics | Tellimark Systems |
| Grading cells at Dunmore | Four | Three, at about 700 units per day each |
| Throughput target | 1,800 units per day | 2,100 units per day |
| Budget | $1.20M | $1.38M |
| Purchase order | 2026-03-02 | 2026-04-14 |
| Cells ship | n/a | 2026-06-02 |
| Installation | 2026-05-18 to 2026-06-05 | 2026-06-09 to 2026-06-26 |
| User acceptance testing | 2026-06-08 to 2026-06-19 | 2026-07-13 to 2026-07-31 |
| Staff training | Not dated | 2026-08-03 to 2026-08-14 |
| Go-live at Dunmore | 2026-06-22 | 2026-08-17 |

The design freeze, which was parked on 04-06, will be rescheduled once the integration design with Tellimark has been reviewed. The pilot decision date of 2026-07-31 in the kickoff brief now falls inside user acceptance testing and will be re-planned by Marguerite.

The Kestrel change freeze (2026-04-17 to 2026-04-27) and the 9.4 upgrade (2026-04-20 to 2026-04-24) are unchanged.

Items that depended on Corvane, including the guarding drawings that Jules Brandt owes, lapse with the order. Marguerite will inform Corvane in writing tomorrow, after the Tellimark purchase order is issued.

Tobias asked how to describe the change on the floor. Dana said the floor should hear that HFHG changed vendors to get a better product and a faster date, and that her statement about headcount stands. She sent that statement on 2026-04-08.

## 6. Risks and actions

| ID | Risk | Status |
| --- | --- | --- |
| R1 | Vendor lead time | Closed. Corvane is replaced; the lead time and the connector gap no longer apply. |
| R2 | Kestrel WMS 9.4 upgrade | Open, unchanged. |
| R3 | Staff concern about changing roles | Open. Tobias reports the rumor is calmer. |
| R5 | Tellimark security and data handling | New. Tellimark's pipeline is hosted in the cloud and stores item photographs. Owner: Raj. |

(R4, the item photograph retention question, is held in the parking lot and has not yet been logged. Wen will raise it with Tellimark at the kickoff.)

### Action items

| Action | Owner | Due | Status |
| --- | --- | --- | --- |
| Issue purchase order to Tellimark | Ines Castellanos | 2026-04-14 | New |
| Notify Corvane in writing of the cancellation | Marguerite Oyelaran | 2026-04-14 | New |
| Negotiate the Corvane cancellation fee | Ines Castellanos | 2026-04-27 | New |
| Review Tellimark's security questionnaire and respond | Raj Anwaar | 2026-05-04 | New |
| Publish revised plan with new dates to the steering committee | Marguerite Oyelaran | 2026-04-27 | New |
| Staffing plan for the floor | Tobias Lindqvist | 2026-04-20 | Carried |
| Ask Tellimark about photograph storage and retention | Wen Tashiro | 2026-04-20 | New |
| Floor plan for three cells in lanes one and two | Tobias Lindqvist | 2026-04-27 | New |

## Next meeting

Monday 2026-04-20, 10:00. Sunniva Marsh of Tellimark is invited to join.
