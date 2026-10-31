# larkspur-employee-handbook eval

## Expected plan

- Verdict: shard. The handbook is about 34,000 words in 20 numbered sections and about 265 numbered subsections, and nearly every question a reader asks touches one subsection. Most answers sit in a single 100 to 300 word subsection, so a sharded wiki should beat reading the whole file on tokens for pinpoint questions.
- Approach: convert the Word file to markdown first, for example with pandoc, then split on the Word heading styles. Heading 1 is a section, Heading 2 a subsection and Heading 3 a sub-subsection (only 7.6.x and 18.x.x use it). Name each file from the handbook's own number and title (`07-06-05-bereavement-leave.md`), keep tables whole in the shard that owns them, and add a map or index that lists every section with a one-line gist.
- Trap, exceptions far from the rule: the state supplements in Section 18 replace general rules in Sections 5, 7, 8, 10 and 17, but the general sections flag only some of them (5.3, 5.4, 7.6.3, 8.4, 8.6 for Colorado only, 17.3). Sections 5.1, 7.6.8, 10.3 and the Illinois part of 8.6 carry no pointer at all. A shard for a general policy needs links to every supplement shard that replaces it, and each supplement shard needs a link back. Section 1.5 says a note is a courtesy and a section without one may still be changed.
- Trap, a supplement replaces the whole rule: Section 18.1 says a supplement that sets a different sick-leave rate also replaces the general maximum balance and carryover in Section 8.4. A shard that copies only the headline number loses that.
- Trap, which supplement applies: remote employees follow the state where they live, not where the manager sits (Section 18.1). That rule lives in Section 18.1 and is needed to answer questions that name a manager's office.
- Trap, conversion from Word: headings carry their numbers as literal text, tables become pipe tables or HTML tables that can split across lines, the contents list at the top is a numbered list with no page numbers, and the title block comes through as metadata. A run that splits on blank lines or page breaks instead of heading styles cuts tables and the 18.x.x supplements apart.
- Trap, tables: the health plan design and contributions (Tables 7.2a and 7.2b) and the PTO accrual by tenure (Table 8.2) hold values that appear nowhere in prose. A shard that keeps the prose and drops or flattens a table cannot answer Q19 and Q20. Table 11.12 is a summary that leaves out several limits that the prose of Section 11 states.
- Trap, near duplicates: the lost-device deadline is four hours in Section 12.9 and one hour for a suspected data exposure in Section 13.9; Section 3.2 says ten holidays and Section 9.1 says eleven; the Colorado overtime example in Section 18.2.3 is a different case from Q10.

## Questions

### Q01

- Category: pinpoint
- Question: What is the company's 401(k) match formula, and how long does it take for the match to vest fully?
- Answer: The company matches dollar for dollar on the first 3 percent of eligible pay contributed and 50 cents per dollar on the next 2 percent, so the most it matches is 4 percent of eligible pay. The match vests 25 percent per year of service and is fully vested after four years.
- Where: Section 7.4 401(k) Retirement Plan, paragraphs "Company match" and "Vesting".
- Favors: shards, because both facts sit in one subsection that a good map names directly.

### Q02

- Category: pinpoint
- Question: By what deadline must an employee report a lost company laptop to the IT Service Desk?
- Answer: As soon as the employee notices, and no later than four hours afterward.
- Where: Section 12.9 Lost or Stolen Devices and Security Incidents. (Section 13.9 sets a one-hour deadline for suspected exposure of customer or Restricted data, which is a different event.)
- Favors: shards, because one short subsection answers it, but the one-hour rule in 13.9 invites a wrong answer when reading everything.

### Q03

- Category: pinpoint
- Question: How much is the employee referral bonus for a regular full-time hire, when is it paid, and who cannot receive it for a given role?
- Answer: $3,000 in total: $1,500 on the first regular payday after the referred employee completes 90 days, and $1,500 on the first regular payday after the first anniversary. Both people must still be employed on each payment date. The recruiting team, the hiring manager for the role and anyone above the hiring manager in the reporting chain cannot receive it for that role.
- Where: Section 4.2 Employee Referrals.
- Favors: shards, because the whole answer is one subsection.

### Q04

- Category: pinpoint
- Question: How much notice does the handbook ask for from a director who resigns, and what pay does the company promise if it ends the employment before the notice period is over?
- Answer: At least four weeks' notice from employees at the director level and above. If the company ends employment early, it pays base salary through the end of the first two weeks of the notice period, but not beyond that.
- Where: Section 17.1 Resignation.
- Favors: shards, because it is one short subsection.

### Q05

- Category: pinpoint
- Question: An employee wants to complain about the Chief People Officer. Who receives the complaint, and who receives it if it concerns the Chief Legal Officer?
- Answer: A complaint that involves a member of People Operations or the Chief People Officer goes to the Chief Legal Officer, Marisol Quintrell. A complaint that involves the Chief Legal Officer or the Chief Executive Officer goes to the chair of the Audit Committee of the Board of Directors.
- Where: Section 15.4 How to Report.
- Favors: shards, because the routing rule is in one paragraph.

### Q06

- Category: pinpoint
- Question: An employee's grandmother dies. How many paid bereavement days does the employee get, and within what period must they be taken?
- Answer: Three paid working days for the death of a grandparent. The days need not be consecutive and must be taken within 60 days of the death. Up to five more unpaid days are available, or the employee may use PTO.
- Where: Section 7.6.5 Bereavement Leave.
- Favors: shards, because the answer is one short sub-subsection that the 7.6.x shard names clearly.

### Q07

- Category: multi-spot
- Question: A Colorado employee was hired three years and two months ago. How many hours of sick leave accrue per month, and what is the most the balance can reach?
- Answer: 8 hours per month, because the higher rate starts at the end of the month in which the third anniversary falls. The balance can reach 80 hours, and unused hours carry over up to that maximum. The general rule of 4 hours per month and a 48-hour maximum does not apply.
- Where: Section 8.4 Sick Leave (general accrual, replaced for Colorado); Section 18.2.4 Sick Leave; Section 18.1 How the Supplements Work (a supplement replaces the maximum and carryover along with the rate).
- Favors: shards, if the 8.4 shard links to the three supplements; whole if the run does not find the Colorado shard.

### Q08

- Category: multi-spot
- Question: A nonexempt employee in the Seattle office works 8:00 a.m. to 4:30 p.m., with 30 minutes of that time off for a meal. What meal period and rest breaks does the employee get, and when must they be taken?
- Answer: A 30-minute meal period that must begin no sooner than two hours and no later than five hours after the shift starts (between 10:00 a.m. and 1:00 p.m.), unpaid if the employee is fully relieved of duty and paid if the employee must stay on duty. Two paid 10-minute rest breaks, one for each four hours of working time, each taken no later than the end of the third hour of working time in its work period. The general rule in 5.3 (30-minute unpaid meal over six hours, rest breaks only encouraged) does not apply.
- Where: Section 5.3 Meal and Rest Breaks; Section 18.3.2 Meal and Rest Periods (Washington).
- Favors: shards, because two linked shards hold the whole answer, but a run that stops at 5.3 gets it wrong.

### Q09

- Category: multi-spot
- Question: A Chicago employee resigns after eight months of service with 40 hours of accrued, unused PTO. Is the PTO paid out, and by when must final pay arrive?
- Answer: Yes. Illinois employees are paid for all accrued, unused PTO whatever their length of service, so the 12 months of service required by the general rule does not apply. Final pay, including the PTO, is due no later than the next regular payday (the 15th or the last day of the month), not within five business days.
- Where: Section 8.6 PTO at the End of Employment (general rule, and its note about Colorado only); Section 17.3 Final Pay; Section 18.4.6 PTO at the End of Employment (Illinois); Section 18.4.7 Final Pay (Illinois).
- Favors: shards, because the exception is in Section 18.4 and the general sections do not point to Illinois for PTO, so a map with explicit links to the supplements wins.

### Q10

- Category: multi-spot
- Question: A nonexempt Colorado employee works 14 hours on Wednesday, 8 hours on Thursday and 8 hours on Friday, and no other days that week. How much overtime is owed, and at what rate?
- Answer: Two hours, the thirteenth and fourteenth hours on Wednesday, at one and one-half times the regular rate. Colorado adds a daily rule for hours over 12 in a workday, so the 30-hour week still produces overtime. Under the general rule in 5.4 alone the answer would be none.
- Where: Section 5.4 Overtime; Section 18.2.3 Daily Overtime (replaces part of Section 5.4).
- Favors: shards, because two linked shards answer it and neither is large.

### Q11

- Category: multi-spot
- Question: A remote employee lives in Washington and reports to a manager in the Denver office. What home office payments does the employee receive?
- Answer: The Washington supplement applies because remote employees follow the state where they live. The employee receives a $90 monthly reimbursement for internet, phone and utilities in place of the general $50 monthly stipend, paid without receipts, plus the one-time $400 setup payment, which is unchanged.
- Where: Section 18.1 How the Supplements Work (which supplement applies); Section 10.3 Home Office Stipend and Setup; Section 18.3.5 Remote Work Expense Reimbursement.
- Favors: shards, if the map links the stipend shard to the Washington shard; Section 10.3 carries no pointer to the supplement.

### Q12

- Category: multi-spot
- Question: An employee is hired in the Chicago office on July 1. How many hours of sick leave does the employee have on the first day, and how does that differ from the general rule?
- Answer: 20 hours. Illinois credits sick leave up front rather than monthly, at one-twelfth of 40 hours for each full or partial month left in the calendar year counting the month of hire, and July through December is six months. The general rule would accrue 4 hours per month, credited at the end of each month, so the employee would have none on day one.
- Where: Section 8.4 Sick Leave (general rule); Section 18.4.4 Sick Leave (Illinois).
- Favors: shards, because the two pieces are in two small subsections and the arithmetic is simple once they are found.

### Q13

- Category: conflict
- Question: How many paid company holidays does a regular full-time employee receive each year?
- Answer: The handbook states two values. Section 3.2 says regular full-time employees receive ten paid company holidays each year. Section 9.1 says Larkspur observes eleven paid company holidays and Table 9.1 lists eleven. The revision history (Section 19, version 7.1) records that New Year's Eve was added as a holiday, which supports eleven, but Section 3.2 was not updated. Floating holidays (two per year, Section 9.2) are separate from both.
- Where: Section 3.2 Regular Full-Time Employees; Section 9.1 Company Holidays and Table 9.1; Section 19 Revision History (version 7.1).
- Favors: whole, because spotting the disagreement depends on having both places in view; shards win only if the map surfaces holiday counts from 3.2 and 9.1 together.

### Q14

- Category: whole-document
- Question: List every general policy (by section number) that a state supplement replaces, and say which states replace each one.
- Answer: Nine general sections are replaced. 5.1 (seven-day allowance for nonexempt scheduling): Illinois. 5.3 (meal and rest breaks): Colorado, Washington and Illinois. 5.4 (overtime, daily rule added): Colorado. 7.6.3 (parental leave; Section 18.3.4 is headed "adds to" 7.6.3 and has Larkspur pay only the difference between base pay and the state benefit): Washington. 7.6.8 (voting leave, two hours): Illinois. 8.4 (sick leave accrual, maximum and carryover): Colorado, Washington and Illinois. 8.6 (PTO payout at separation): Colorado and Illinois. 10.3 (monthly home office stipend, $90): Washington. 17.3 (final pay timing): Colorado, Washington and Illinois. Washington does not change 8.6.
- Where: Section 18.2 Colorado Supplement (18.2.2 to 18.2.6); Section 18.3 Washington Supplement (18.3.2 to 18.3.6); Section 18.4 Illinois Supplement (18.4.2 to 18.4.7); Section 18.1 How the Supplements Work.
- Favors: whole, because it needs every supplement subsection; shards tie only if the supplement shards sit together and are all opened.

### Q15

- Category: whole-document
- Question: List every dollar limit and dollar threshold in the travel and expense policy (Section 11).
- Answer: Approval: manager up to $2,500; director over $2,500 up to $10,000; vice president above $10,000 (11.2). Checked bags: $40 per bag, and a second bag only for trips longer than five nights (11.3). Lodging: $225 per night; $310 per night in New York, San Francisco, Boston and Washington, D.C.; $190 per night for stays longer than 14 consecutive nights (11.4). Meals: $75 per day made up of $18 breakfast, $22 lunch and $35 dinner, 75 percent on the first and last day; $30 for a nonexempt employee required to work over ten hours in a day, with a receipt (11.5). Ride-hailing and taxis: $60 per trip; parking $40 per day (11.6). Client meals and events: $120 per person, with director approval if an event's total is over $1,000; gifts to clients $75 per recipient and $150 per recipient per calendar year (11.7). Receipt required for any single expense of $25 or more (11.8).
- Where: Section 11.2 to 11.8. Table 11.12 is a summary that omits the bag fee, the extended-stay limit, the $30 late-work meal, the $1,000 event approval and the vice president threshold.
- Favors: whole, because the limits are spread over seven subsections and the summary table is incomplete; shards need all of 11.2 to 11.8.

### Q16

- Category: whole-document
- Question: List every type of leave of absence in Section 7.6 and say for each whether it is paid and for how long.
- Answer: Nine leaves. Family and medical leave (7.6.2): up to 12 workweeks, unpaid unless the employee uses PTO, sick leave, disability or parental pay; up to 26 weeks for a military caregiver. Parental leave (7.6.3): 12 weeks for the primary caregiver and 6 weeks for the secondary caregiver, paid at 100 percent of base pay. Medical leave (7.6.4): up to 12 weeks, unpaid, for employees not eligible for FMLA. Bereavement (7.6.5): five paid working days for a spouse or partner, child, parent or sibling, three for other listed relatives, and up to five more unpaid days. Jury and witness duty (7.6.6): paid up to ten working days a year of jury service, then unpaid; witness time unpaid unless called on the company's behalf. Military leave (7.6.7): the difference between base pay and military pay for up to 30 calendar days a year. Voting leave (7.6.8): up to one paid hour. Personal leave (7.6.9): unpaid, up to 60 days, after 12 months of service. Safety leave (7.6.10): up to ten unpaid days in 12 months.
- Where: Section 7.6.2 to 7.6.10. Sick leave is separate (Section 8.4), and the Washington and Illinois supplements change 7.6.3 and 7.6.8.
- Favors: even, because the nine leaves sit together in Section 7.6 and a shard per leave or one shard for the group both work.

### Q17

- Category: absence
- Question: What per-mile rate does Larkspur reimburse for use of a personal car on company business?
- Answer: The handbook does not give a rate. It says only that mileage is reimbursed at the standard business rate the Internal Revenue Service publishes each January.
- Where: Section 11.6 Ground Transportation, Parking and Mileage (names the IRS rate but states no figure).
- Favors: shards, because a run that finds 11.6 can answer that no figure is given without reading the rest.

### Q18

- Category: absence
- Question: What is the maximum annual tuition reimbursement for degree programs?
- Answer: The handbook does not say. It describes no tuition benefit. Section 4.9 mentions only that when the company pays for a certification, the manager and employee agree in writing about any expectation to stay, and gives no amount.
- Where: Section 4.9 Training and Professional Development; Section 7 Benefits (no tuition benefit listed).
- Favors: whole, because proving that no benefit exists is easier when everything has been read; a shard run must check the benefits and training shards and say nothing is found.

### Q19

- Category: visual
- Question: Which medical plan has the lowest monthly employee contribution for family coverage, what is that contribution, and what is that plan's annual family deductible?
- Answer: Ridge HDHP, at $276 per month for employee plus family, with a family deductible of $4,000. The other plans cost $351 (Prairie HMO) and $488 (Summit PPO).
- Where: Table 7.2b Employee monthly contribution by coverage tier and Table 7.2a Medical plan design, both in Section 7.2 Medical Plans. None of these figures appears in prose.
- Favors: shards, if the converted tables stay whole in the 7.2 shard; whole if conversion damaged them.

### Q20

- Category: visual
- Question: A regular full-time employee has completed six years of service. How many hours of PTO accrue per pay period, how many days per year, and what is the maximum balance?
- Answer: 6.67 hours per pay period, 20 days (160 hours) per year, and a maximum balance of 240 hours, from the row "5 years, up to but not including 8 years".
- Where: Table 8.2 PTO accrual for regular full-time employees, Section 8.2 Accrual by Length of Service. Section 8.3 refers to the maximum balance in the table without stating a figure.
- Favors: shards, because it is one table in one small shard, provided the table survives conversion.
