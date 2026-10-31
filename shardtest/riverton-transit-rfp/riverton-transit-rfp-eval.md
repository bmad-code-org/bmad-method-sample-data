# riverton-transit-rfp eval

Page numbers are PDF page numbers, which match the "Page N of 81" footer on each page.

## Expected plan

- Verdict: shard. The PDF is 81 pages and about 26,000 words. It is a reference document that readers enter by clause number, by Defined Term or by table, so small files named for a Part, Section or Exhibit let an agent open one place instead of reading 81 pages. The two addenda at the end change the body, so the shard set also needs a way to say what has been superseded.
- Approach: extract the text with a PDF tool, clean it, then split by Part, Section and Exhibit, keeping clause numbers (5.7.3, 4.3.2(b)) in file names and headings. Put the Definitions (pp. 8-11) in one glossary file that other shards link to instead of restating. Keep each addendum as its own shard, and mark each superseded clause in the affected shard or in the map with a pointer to the addendum that replaces it. Keep each table whole in one shard, including the pricing forms, the compliance matrix and the site list.
- Trap, extraction noise: every page begins with the running header "RFP No. RRTA-2026-014" and a "Page N of 81" line. Both must be stripped or they land inside clauses. The cover page carries only "Page 1 of 81".
- Trap, extraction noise: the Table of Contents (pp. 2-4) repeats every heading with a page number. It duplicates the headings and should become a map, not content.
- Trap, extraction noise: table cells wrap one or two words per line (Table B-1, pp. 61-66), tables break across pages with the header row repeated (Table 6-1 on pp. 38-39, Table B-1), and blank pricing-form cells vanish. A naive split loses the row alignment.
- Trap, extraction noise: the lettered sub-clause markers "(a)", "(b)" are pulled out of order and land after the text of each item (for example 6.1.1 on p. 38 and 6.3.1 on p. 39). A citation like 4.3.2(b) has to be rebuilt.
- Trap, Defined Terms: about 60 capitalised terms (Contractor, Validator, Hotlist, Go-Live, Fare Capping, Key Personnel and others) are defined once in 2.2 and used in every Part. A shard that drops the glossary link leaves the reader without the meaning.
- Trap, addenda supersede the body: Addendum 1 (pp. 76-77) moves the Proposal due date and changes the value in Clause 5.7.3. Addendum 2 (p. 78) replaces the definition of "Go-Live". Clause 1.4.2 (p. 6) says the addendum controls. The original text still reads as normal in the body, in the Compliance Matrix and in the schedule table.
- Trap, scattered facts: the 18 Deliverables (D-01 to D-18) each state a due date in days after the Notice to Proceed inside separate clauses of Part 5. No table lists them all. Device counts appear in Exhibit C, in Form P-2 and in Part 5, and must agree.
- Trap, repetition: Addendum 2 restates clause numbers and values in its questions and answers, and Exhibit B restates the requirements in short form, so a keyword search returns several near-copies. The shard set should point to the controlling text.

## Questions

### Q01

- Category: pinpoint
- Question: What proposal security must each Proposer deliver with its Proposal, and what forms may it take?
- Answer: $150,000. It may be a cashier's check payable to the Authority, a proposal bond issued by a surety listed in the current U.S. Treasury Circular 570, or an irrevocable letter of credit.
- Where: Clause 3.7.1, p. 14.
- Favors: shards. One clause in one Section of Part 3.

### Q02

- Category: pinpoint
- Question: For how many hours must a Validator keep working without a connection to the Back Office, and how many transactions must it be able to store in that time?
- Answer: 72 hours, storing at least 20,000 transactions, and sending them to the Back Office in the order they occurred when the connection returns.
- Where: Clause 5.7.8, p. 25. The 12-hour offline figure in Clause 5.10.8 (p. 29) is for the Handheld Inspection Device, not the Validator.
- Favors: shards. A well-named Validators shard answers it, and the near-miss figure sits in a different shard.

### Q03

- Category: pinpoint
- Question: What certification and experience must the Security Lead hold?
- Answer: A Certified Information Systems Security Professional (CISSP) with at least 5 years of experience with PCI DSS environments.
- Where: Clause 4.5.1(c), p. 18.
- Favors: shards. One lettered sub-clause in Part 4, if the sub-clause marker survives extraction.

### Q04

- Category: pinpoint
- Question: What is the minimum Cyber Liability insurance limit, and how long after the end of the Contract must the Contractor keep that coverage?
- Answer: $10,000,000 for each claim and in the aggregate, kept in force for three years after the end of the Contract. If the coverage is claims-made, the retroactive date must be no later than the date of the Contract.
- Where: Table 8-1 and Clause 8.1.5, p. 47. The $10,000,000 limit on liability for data breach in Clause 9.11.2 (p. 52) is a different requirement, as Addendum 2 Q24 (p. 81) confirms.
- Favors: shards. Part 8 is short and self-contained.

### Q05

- Category: pinpoint
- Question: How many days does the Contractor have to remedy a vulnerability rated critical, high and medium?
- Answer: 7 days for critical, 30 days for high and 90 days for medium, counted from the date the Contractor learns of the vulnerability.
- Where: Clause 5.13.7, p. 32. Exhibit B repeats it in short form on p. 65.
- Favors: shards. One clause in the Security Section of Part 5.

### Q06

- Category: pinpoint
- Question: What security must the Contractor provide for the operations and maintenance term, in what amount, and by when must it be delivered?
- Answer: An irrevocable standby letter of credit of $1,000,000, issued by a bank the Authority approves, delivered before Phase 1 Go-Live and renewed so that it always has at least 12 months to run. The Authority may draw on it if the Contractor fails to meet its obligations and does not cure in the period in Clause 9.15.2.
- Where: Clauses 8.2.4 and 8.2.5, p. 48. Addendum 2 Q21 (p. 80) confirms the performance bond does not cover this term.
- Favors: shards. Two adjacent clauses in Part 8.

### Q07

- Category: multi-spot
- Question: In which languages must the Mobile Ticketing Application be provided, which platforms does the Defined Term cover, and how many evaluation points go to the sub-criterion that scores the Mobile Ticketing Application's customer experience?
- Answer: English, Spanish, Somali and Vietnamese. The Defined Term is the Contractor-supplied software application for iOS and Android devices through which a Customer buys, stores and presents Fare Products and manages an Account (iOS 17 and later, Android 14 and later under Clause 5.6.1). Sub-criterion 1c, "Customer experience: Mobile Ticketing Application, Customer Web Portal and Validators", carries 50 points.
- Where: Clause 5.6.7 and Clause 5.6.1, p. 24; definition of "Mobile Ticketing Application" in 2.2.1, p. 10; Table 6-1, p. 38.
- Favors: shards. Three small, well-named places that link to each other.

### Q08

- Category: multi-spot
- Question: Within what time must the Back Office send each Hotlist update to the Validators, what does "Hotlist" mean, what share of updates must meet that time under the Service Levels, what service credit applies if it is missed, and which evaluation sub-criterion scores the response to the requirement and for how many points?
- Answer: Within 15 minutes after the Back Office creates the update. The Hotlist is the list of Contactless Media, Open-Loop Payment instruments and Accounts that the Back Office has blocked and that Validators must refuse. Service Level SL-05 requires 99.0% of updates within 15 minutes; below that, the service credit is 1% of the monthly fixed fee. The response to Part 5 requirements and the Compliance Matrix is scored under sub-criterion 1a, 100 points.
- Where: Clause 5.7.10, p. 25; "Hotlist" in 2.2.1, p. 10; Table D-1 (SL-05), p. 71; Table 6-1, p. 38.
- Favors: shards. The glossary link and the Exhibit D shard make this a three-hop answer that a whole read also finds.

### Q09

- Category: multi-spot
- Question: At which levels must the Back Office apply Fare Capping, what does "Fare Capping" mean, and at what adult prices does the Authority intend to cap?
- Answer: By day, by seven days and by 31 days, applied automatically without the Customer buying a pass. Fare Capping is a rule that stops charging a Customer for further rides within a period once the Customer's fares in that period equal the price of the Fare Product that would have covered the period. The intended caps are the adult pass prices: $5.50 for the day, $22.00 for 7 days and $76.00 for 31 days, subject to Board approval.
- Where: Clauses 5.9.3(d) and 5.9.4, p. 28; "Fare Capping" in 2.2.1, p. 9; Table F-1 and Clause F.1.2, p. 74.
- Favors: shards. Needs the Exhibit F shard, which a plain heading split might file far from the requirement.

### Q10

- Category: multi-spot
- Question: What must the Project Manager have in qualifications and experience, from when to when must the Project Manager be available, who counts as Key Personnel, and how many evaluation points go to Key Personnel?
- Answer: A certified Project Management Professional with at least 10 years of experience who managed the delivery of at least two account-based fare collection systems. Available from the Notice to Proceed until Final Acceptance. "Key Personnel" are the individuals named in Clause 4.5.1 and any replacement the Authority approves; the Authority's written consent is needed to replace one (Clause 5.3.10). Sub-criterion 3b, Key Personnel, carries 70 points.
- Where: Clause 4.5.1(a), p. 18; Clause 5.3.9, p. 22; Clause 5.3.10, p. 22; "Key Personnel" in 2.2.1, p. 10; Table 6-1, p. 39.
- Favors: shards. Four places across Parts 2, 4, 5 and 6 that a map must link.

### Q11

- Category: multi-spot
- Question: What PCI DSS version must the System comply with, what attestation must a Proposer hold to be eligible, and how many evaluation points go to the security approach?
- Answer: PCI DSS version 4.0.1, or a later version the PCI Security Standards Council makes mandatory, with an attestation of compliance maintained for the term and a copy given to the Authority within 10 Business Days of issue. To be eligible the Proposer, or the member that will host the Back Office, must hold a current PCI DSS attestation of compliance as a Level 1 service provider, issued within the 12 months before the Proposal due date. Sub-criterion 4a, "Security and PCI DSS approach", carries 50 points.
- Where: Clause 5.13.2, p. 31; Clause 4.4.1, p. 18; Table 6-1, p. 39. The 12-month window runs to the Proposal due date, which Addendum 1 moved (p. 76).
- Favors: shards. Minimum qualifications, requirement and weight sit in three different Parts.

### Q12

- Category: whole-document
- Question: How many evaluation points are there in total, and how are they split across the seven criteria? How many are technical points?
- Answer: 1,000 points. Criterion 1 Technical Approach and Functional Fit 250; criterion 2 Project Management and Schedule 150; criterion 3 Qualifications and Experience 150; criterion 4 Security, Privacy and Accessibility 100; criterion 5 Operations, Maintenance and Support 100; criterion 6 Small and Local Business Participation 50; criterion 7 Price 200. Criteria 1 to 6 total 800 and are the technical points.
- Where: Clauses 6.2.1 and 6.2.2 and Table 6-1, pp. 38-39. The table breaks across the two pages.
- Favors: even. One table, but a split across pages and shards that may cut the table in two.

### Q13

- Category: whole-document
- Question: List every Deliverable the Contractor must submit, with its due date in days after the Notice to Proceed, in date order.
- Answer: D-01 Project Management Plan, day 21. D-02 baseline Master Schedule, day 30. D-03 System Requirements Specification, day 45. D-05 Preliminary Design Document, day 75. D-04 Security and PCI Compliance Plan, day 90. D-06 Data Migration Plan, day 110. D-07 Final Design Document, day 120. D-08 Master Test Plan, day 150. D-11 Installation Plan, day 165. D-09 Training Plan, day 180. D-10 Factory Acceptance Test Report, day 200. D-13 Training Materials, day 240. D-12 Pilot Report, day 275. D-14 Phase 1 Go-Live Readiness Report, day 290. D-15 Phase 2 Deployment Plan, day 330. D-16 Operations and Maintenance Manual, day 360. D-17 as-built drawings and documentation, day 450. D-18 Reliability Period Report, day 485. There are 18 in all.
- Where: D-01 and D-02, Clauses 5.3.1-5.3.2, p. 21; D-03, D-05, D-07, Clauses 5.4.1-5.4.3, p. 22; D-04, Clause 5.13.1, p. 31; D-06, Clause 5.14.1, p. 32; D-08, D-10, D-12, Clauses 5.15.1, 5.15.3, 5.15.6, p. 33; D-14, D-18, D-09, D-13, Clauses 5.15.7, 5.15.8, 5.16.1, 5.16.2, p. 34; D-11, D-17, D-15, Clauses 5.17.1, 5.17.7, 5.17.9, p. 35; D-16, Clause 5.18.2, p. 36.
- Favors: whole. No table lists them; a sharded set has to open about eight Part 5 shards and the IDs are not in order of date.

### Q14

- Category: whole-document
- Question: How many Validators (On-Board and Standalone together) does the Contractor install in Phase 1, in Phase 2 and in all?
- Answer: Phase 1: 520 (480 On-Board Validators on Fixed-Route Vehicles at Alder Street and Kestrel Avenue, plus 40 Standalone Validators at the Central and Eastgate Transit Centers). Phase 2: 324 (144 On-Board on Fixed-Route Vehicles, 54 on Streetcar Vehicles, 64 on Demand-Response Vehicles, and 62 Standalone: 48 at Westbrook, Northfield, Lakeshore and Harlow plus 14 at the streetcar stops). Total 844, which is lines 1 to 4 of Form P-2 (624 + 54 + 64 + 102).
- Where: Table C-1, p. 67; Tables C-3 and C-4, p. 68; Table C-6, p. 69; Form P-2, Table 7-2, p. 43.
- Favors: even. Table C-6 gives the Device counts, but the Validator sums by Phase need one addition across rows and the cross-check with Form P-2.

### Q15

- Category: conflict
- Question: When and at what time is the Proposal due?
- Answer: Tuesday, May 19, 2026, at 2:00 p.m. Local Time. Addendum 1 deleted the original date and time, Tuesday, May 5, 2026, 2:00 p.m., which still appears in Table 3-1. Under Clause 1.4.2 the Addendum controls. The 180-day validity period now runs from May 19.
- Where: Table 3-1 and Clause 3.1.2, p. 12 (original); Addendum No. 1, Clauses A1.1.1 and A1.1.2, p. 76; Addendum 2 Q1 and Q4, pp. 78-79 (restate May 19); Clause 1.4.2, p. 6.
- Favors: shards. A map that puts the addenda first answers it; a plain heading split will return the body date.

### Q16

- Category: conflict
- Question: Within how many milliseconds must an On-Board Validator show a result when Contactless Media is presented?
- Answer: 300 milliseconds. Clause 5.7.3 originally said 500 milliseconds, and the Compliance Matrix row still says 500 ms; Addendum 1 replaced the value with 300 ms and amended the Exhibit B summary. The 800 and 1,500 millisecond values for Open-Loop Payment instruments in Clause 5.7.4 are unchanged. It applies to every On-Board Validator, including those on Streetcar and Demand-Response Vehicles, but not to Standalone Validators.
- Where: Clause 5.7.3, p. 25 (original, 500 ms); Table B-1, p. 63 (original row); Addendum No. 1, Clauses A1.3.1-A1.3.3, pp. 76-77; Addendum 2 Q10, p. 79.
- Favors: even. The value sits in three places; the right answer needs the addendum, and both a whole read and a flagged shard find it.

### Q17

- Category: conflict
- Question: What counts as Phase 1 Go-Live, and does the Pilot count?
- Answer: Under Addendum 2, "Go-Live" for a Phase is the first Calendar Day on which every Vehicle and every Site assigned to that Phase is collecting fares from Customers in Revenue Service using the System, and the Back Office, the Mobile Ticketing Application and the Customer Web Portal are open to all Customers. The Pilot, a soft launch or use on some but not all Vehicles and Sites is not Go-Live. The original definition in 2.2.1 said only that Go-Live was the first Calendar Day on which the System is used to collect fares from Customers in Revenue Service.
- Where: "Go-Live" in 2.2.1, p. 10 (original); Addendum No. 2, Clauses A2.1.1 and A2.1.2, p. 78; Q12-Q14, pp. 79-80.
- Favors: shards. A glossary shard that carries the amended definition answers it; a plain split returns the original.

### Q18

- Category: absence
- Question: What is the Authority's total budget, or maximum contract value, for the fare collection project?
- Answer: The document does not say. It gives pricing forms, the Contract Price definition and the liquidated damages cap as a percentage of the Contract Price, but no budget, funding amount or not-to-exceed figure. Clause 9.14.1 says only that the Authority may use federal funds for the Work, with no amount.
- Where: Searched the whole document for budget, funding and ceiling language. The nearest hit, Clause 9.14.1 (p. 53), names no amount; the liquidated damages cap is in Clause 9.6.4 (p. 50). None found.
- Favors: even. Both approaches must confirm the absence without inventing a number from the $1,000 to $10,000,000 figures that appear elsewhere.

### Q19

- Category: absence
- Question: Which payment gateway and acquiring processor has the Authority selected for Open-Loop Payment?
- Answer: The document does not say. It states only that the Authority will obtain its own merchant account and acquiring relationship, will select the gateway and processor, and that the Contractor must integrate with them. No name is given.
- Where: Clause 5.11.2, p. 30; Addendum 2 Q17 and Q18, p. 80. Neither names a gateway or processor.
- Favors: even. The topic is discussed in several places, which tempts an answer, but a shard on payments finds the clause and shows no name.

### Q20

- Category: visual
- Question: In the Compliance Matrix, which requirements are verified by Analysis, and which of those is only Desired?
- Answer: Seven rows are verified by Analysis: 5.4.10, 5.5.4, 5.7.15, 5.9.8, 5.13.7, 5.13.9 and 5.18.3. Only 5.9.8 (fare zone or time-of-day fares by configuration) is Desired; the rest are Mandatory.
- Where: Table B-1, pp. 61-66: rows 5.4.10 and 5.5.4 on p. 62, 5.7.15 on p. 63, 5.9.8 on p. 64, 5.13.7 and 5.13.9 on p. 65, 5.18.3 on p. 66.
- Favors: even. The answer exists only in the table, whose cells wrap and whose rows break across pages in the extraction; a clean table shard helps, a bad one fails whichever way it is read.
