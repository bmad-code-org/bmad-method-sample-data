# Sablepoint kickoff brief

Date: 2026-03-02
Author: Marguerite Oyelaran, program lead
Sponsor: Dana Okafor, VP Supply Chain, Harlow & Finch Home Goods

## Purpose

Sablepoint is a pilot to automate how Harlow & Finch Home Goods (HFHG) receives, grades and routes customer returns at its distribution centers. HFHG is a mid-size retailer with 142 stores and an online channel, and returns have become the slowest and most expensive flow in its warehouses. This brief sets out why the pilot exists, what it will build, who is involved, what it will cost and when it will finish. It is the reference every weekly sync starts from.

The pilot is deliberately narrow. It runs at one site, with one vendor, on a fixed budget, and it ends with a decision about whether to roll the approach out to the rest of the network. It does not try to redesign the whole returns process.

## Background

HFHG processes returns by hand. At the Dunmore distribution center, a returned parcel is opened on the dock, an associate inspects the item, decides a condition, scans it into Kestrel WMS, and carries it to a shelf, a refurbishment cage or a recycling bin. A 2025 time study of a sample of 400 units measured 6.5 minutes of handling per unit. Dock-to-stock time, from the parcel arriving to the item being sellable again, averages 4.5 days. The all-in cost of processing one returned unit is $4.10.

Dunmore handles about 54 percent of all HFHG returns. It receives an average of 1,350 returned units a day, with peaks near 2,600 in January after the holidays. Customer service reports that grading is inconsistent: two associates will often grade the same lamp differently, and items that could be resold as open-box get sent to the outlet channel or the recycler. Refunds to customers wait on the receiving scan, so slow processing means slow refunds, and slow refunds drive repeat contacts to the call center.

The sponsor's goal for the pilot is to cut the time and cost of returns processing at Dunmore without lowering the quality of grading, and to learn enough to decide whether the other distribution centers should follow.

## Goals and success measures

The pilot succeeds if, after go-live and a hypercare period, Dunmore meets these targets.

- Dock-to-stock time falls from 4.5 days to under 1.5 days.
- Cost per returned unit falls from $4.10 to $2.60.
- Automated condition grades agree with a panel of human auditors at least 92 percent of the time.
- Dunmore's returns lane sustains 1,800 units per day.
- No reduction in headcount is caused by the pilot. Associates move to exception handling, auditing and other work.

These are targets, not results. The pilot has not measured any of them yet, and the brief does not claim any outcome.

## Scope

### In scope

The pilot covers the Dunmore distribution center only. The returns hall at Dunmore has six receiving lanes; the pilot uses lanes one and two.

Four features are in scope.

1. F1, intake scan and photo capture. Each returned item is scanned and photographed at a station as it leaves its packaging.
2. F2, automated condition grading. A vision-based grading cell assigns one of four grades from the photographs and sensor readings.
3. F3, disposition routing. The grade and the item type determine where the item goes, and the decision is written back to Kestrel WMS at item level.
4. F4, automatic refund trigger. When an item is graded, a message goes to the Ledgerline payments platform so the customer's refund can start without waiting for a person to release it.

The four grades are A, B, C and Salvage. The exact definitions are a first piece of work for the team. In outline, grade A goes back to stock as new, grade B goes back as open-box, grade C goes to refurbishment or the outlet channel, and Salvage goes to recycling or liquidation.

### Out of scope

- Any distribution center other than Dunmore.
- Outbound, inbound purchase-order receiving, or any flow other than customer returns.
- Changes to the customer-facing returns portal or return policy.
- Redesign of the refund policy itself.
- Reverse logistics with suppliers, including vendor chargebacks.

## Approach and vendor

HFHG ran a request for proposals in January and selected Corvane Robotics as the pilot vendor. Corvane supplies the grading cells, the conveyor and station hardware, and the software that connects the cells to Kestrel WMS. Corvane's account lead is Jules Brandt. The pilot buys four Corvane grading cells for Dunmore. Corvane quoted a lead time of 10 weeks from purchase order to delivery of the cells, and the purchase order is planned for issue on 2026-03-02.

HFHG's own team does the work that touches its systems: the Kestrel WMS interface, the Ledgerline interface, floor layout, safety review and staff training. Corvane does installation and commissioning of its equipment.

## Systems

- Kestrel WMS is the warehouse management system. It holds the item master, locations and dispositions. A scheduled upgrade to version 9.4 is tentatively planned for the week of 2026-04-20, and HFHG's practice is to freeze configuration changes in the days around an upgrade.
- Ledgerline is the payments platform that issues customer refunds. It is owned by the payments team, not the pilot.
- The vendor's grading cells hold photographs temporarily and forward results to Kestrel. A retention policy for photographs has not been written.

## Schedule

| Milestone | Date |
| --- | --- |
| Corvane purchase order issued | 2026-03-02 |
| Weekly sync starts | 2026-03-09 |
| First steering committee | 2026-03-27 |
| Design freeze | 2026-04-10 |
| Grading cells delivered to Dunmore | 2026-05-11 |
| Installation and commissioning | 2026-05-18 to 2026-06-05 |
| User acceptance testing | 2026-06-08 to 2026-06-19 |
| Go-live at Dunmore | 2026-06-22 |
| Hypercare | 2026-06-22 to 2026-07-17 |
| Pilot decision | 2026-07-31 |

The weekly sync runs on Mondays at 10:00, and its notes are kept by rotating note-takers. The steering committee meets monthly and is chaired by Dana Okafor.

## Budget

The approved pilot budget is $1.20 million. It splits into capital and operating spend.

| Line | Amount |
| --- | --- |
| Capital: four grading cells | $0.58M |
| Capital: conveyors and stations | $0.16M |
| Capital: installation | $0.10M |
| Capital subtotal | $0.84M |
| Operating: systems integration | $0.21M |
| Operating: change management and training | $0.07M |
| Operating: vendor support | $0.04M |
| Operating: contingency | $0.04M |
| Operating subtotal | $0.36M |
| Total | $1.20M |

Finance, represented by Ines Castellanos, will confirm the capital and operating split with procurement. Any change to the total needs the sponsor's approval and is reported to the steering committee.

## Roles

- Dana Okafor, executive sponsor. Approves scope, budget and schedule changes.
- Marguerite Oyelaran, program lead. Runs the weekly sync, keeps the plan and the risk register, and reports to the steering committee.
- Tobias Lindqvist, Dunmore operations manager. Owns the floor, staffing and the hall layout.
- Raj Anwaar, IT integration lead. Owns the Kestrel and Ledgerline interfaces.
- Wen Tashiro, returns operations analyst. Owns grade definitions and the link to customer service.
- Ines Castellanos, finance business partner. Owns the budget and procurement.
- Gideon Park, safety and compliance. Reviews guarding, traffic flow and any new equipment before it runs.
- Jules Brandt, Corvane Robotics. Vendor account lead.

A project coordinator will be added once the weekly sync is under way to take scheduling and some of the note-taking.

## Initial risks

The program keeps a numbered risk register. Two risks are on it at kickoff.

- R1, vendor lead time. Corvane's 10-week lead time depends on its component suppliers. A slip of more than two weeks moves go-live past 2026-06-22. Owner: Marguerite.
- R2, Kestrel WMS upgrade. The version 9.4 upgrade is tentatively planned for 2026-04-20 to 2026-04-24, which overlaps the integration test window. If the upgrade slips or breaks the item tables, testing slips with it. Owner: Raj.

Other concerns raised in planning but not yet logged as risks include staff worry about changing roles, and the lack of a retention policy for item photographs.

## Assumptions

- The returns hall can host the four cells without structural work.
- Corvane's Kestrel connector writes dispositions at item level.
- The payments team can accept a grade message from the pilot in time for UAT.
- No peak returns period falls inside the build; the January peak is past and the next one is November.

## Acceptance and testing

User acceptance testing is where the pilot's grading target is tested. A fresh sample of returns from Dunmore, not the items used to tune or demonstrate the cells, is graded by a panel of human auditors and by the cells. The panel's majority grade is the reference. The test plan, which Wen owns, sets the sample size and the rules for scoring. A separate throughput run checks that the lane sustains the daily volume target. Integration testing against Kestrel WMS comes first and is owned by Raj. Safety sign-off by Gideon is a condition for any equipment to run on the floor and is separate from acceptance.

## Training and change management

Associates are told about the pilot before the equipment arrives, and the sponsor commits that the pilot will not cost anyone a job. Training has two parts: floor leads are trained first and then train their shifts, and the vendor supplies operating instructions and a support line. The change management budget line pays for backfill while associates are in training. The program lead will agree a training plan with Tobias once the install dates are firm.

## Communication

Decisions are recorded in the weekly sync notes, with the date and the person who decided. The program lead keeps the risk register and the action list. Action items carry an owner and a due date; an action that is not done by its due date is carried to the next sync until it is done or cancelled. The steering committee gets a one-page status each month.

## First actions

- Ines to confirm the capital and operating split with procurement.
- Raj to list the Kestrel fields that carry disposition codes.
- Wen to draft definitions for grades A, B, C and Salvage.
- Marguerite to confirm the weekly sync schedule and invite list.
- Tobias to confirm which two lanes in the returns hall are cleared for the pilot.

## Decision rights

Scope changes, new sites, dropped features and vendor changes need Dana's decision. The program lead can decide schedule changes of up to one week within the same milestone. Anything that changes the total budget goes to Dana with a finance note from Ines. Safety questions are decided by Gideon, and nothing runs on the floor until he has signed off the equipment and its guarding. The program lead records every decision, including the reasons, so that a later reader can see why the plan looks the way it does.

## What happens after the pilot

At the end of hypercare the team reports measured results against the five success measures. If the targets are met, the steering committee will decide whether to extend the approach to other distribution centers and what a network rollout would cost. If they are not met, the report says which measure fell short and why. The pilot decision date is 2026-07-31. Until then, no other site is promised the system and no commitments are made to other vendors or suppliers on its behalf.

## Open questions

- Who signs off the grade definitions on behalf of customer service?
- How long may photographs be kept, and where?
- Which cell positions in the returns hall give the best flow between the dock doors and the conveyor?
- How will the refund team see a grade before the automatic trigger is live in Ledgerline?
