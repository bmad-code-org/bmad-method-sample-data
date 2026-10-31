# kestrel-k200-manual eval

## Expected plan

- Verdict: shard. The manual is about 24,000 words in eight chapters and lettered appendices, and a reader needs one procedure, one fault tree or one table at a time. Whole-document answers (every use of a part number, every row for one component) are the cases where the whole input can win.
- Likely approach: one shard per numbered paragraph (2-4, 5-5, C-2 and so on), grouped by chapter and appendix, with the warning summary and the index/front matter kept as their own shards. Name each shard from what it covers (oil-level-check, oil-separator-element-replace, torque-values), then write a map from every old identifier to its shard file.
- Trap, meaningless headings: every body heading is a bare number or letter. A mechanical split gives files like 3-4.md and c-2.md. Shard names must come from the content and from the index at the front, and tables are labelled only by a bold identifier line, so each table must stay with the paragraph that holds it.
- Trap, wrong index entries: two entries are wrong (oil separator element replace is listed at 5-6 but is in 5-5; wear limits are listed at Table C-2 but are in Table C-3). The index must be checked against the body before it names any shard, and the shard map must not copy the two wrong entries.
- Trap, identifier-only cross-references: the text says "go to 4-7c", "using the values in Table C-2" or "steps 4, 5, 8 and 10 of 3-4c". Each reference must be rewritten as a link to the new shard (and to the step or table inside it), including references to subparagraphs, to tables, and to step numbers.
- Trap, look-alike tables: Table C-1 (general torque by size) and Table C-2 (torque by application) give different values for the same bolt size; the shards must keep them apart and say which one governs.

## Questions

### Q01

- Category: pinpoint
- Question: After you stop the compressor to check the oil level, how long must you wait before reading the sight glass, and how much oil lies between the MIN and MAX marks?
- Answer: Wait 10 minutes after the motor stops. The distance between the marks holds 3 liters.
- Where: 3-4a (steps 2 and 4)
- Favors: shards, one short procedure, and a well-named shard (oil level check) leads straight to it.

### Q02

- Category: pinpoint
- Question: Below what ambient temperature must the sump heater run before a start, and for how long?
- Answer: Below 2 degrees C, the heater must be on for at least 4 hours before the compressor is started.
- Where: 2-6a
- Favors: shards, one paragraph, easy to find from a name like cold-weather operation.

### Q03

- Category: pinpoint
- Question: At what intake filter pressure drop does the restriction indicator show red, and at what value does the controller raise its own air filter fault?
- Answer: The indicator shows red at 5 kPa (50 mbar). The controller shows F07 at 6.5 kPa.
- Where: 3-5a
- Favors: shards, the answer sits in one short paragraph; the 6.5 kPa figure also appears in Table 4-1 and Table E-1, which agree.

### Q04

- Category: pinpoint
- Question: Which form must be filled in for each container of used oil, and how long may a container be held on site?
- Answer: Form KF-12, the Used Fluid Transfer Record. A container may be held no more than 90 days from the date of draining.
- Where: 1-4a (form named in A-2a)
- Favors: shards, one paragraph; a subject-named shard on disposal of used fluids answers it.

### Q05

- Category: pinpoint
- Question: While the compressor is in storage, how often must the coupling be turned by hand, how many turns, and in which direction?
- Answer: Every 30 days, 10 full turns, in the direction of rotation, which is clockwise as seen from the motor end.
- Where: 7-2a
- Favors: shards, one paragraph under storage maintenance.

### Q06

- Category: pinpoint
- Question: How long must the compressor run unloaded after a start, and to what temperature, before it is loaded by hand?
- Answer: At least 3 minutes, and not until the discharge temperature reads 60 degrees C or more. In AUTO the controller holds the unit unloaded until 60 degrees C.
- Where: 2-4a
- Favors: shards, one paragraph; a name like warm-up leads to it.

### Q07

- Category: multi-spot
- Question: The controller shows F01. The oil level is correct, the cooler fins are clean and the fan turns. The thermostatic valve body reads above 85 degrees C and the cooler inlet pipe is more than 25 degrees C cooler than the valve body. Which part is replaced, which part number goes with it, and to what torque are the housing cover bolts tightened?
- Answer: Replace the thermostatic valve cartridge, part number 52-5108, with a new gasket, part number 41-2209. The six housing cover bolts (M8) are tightened to 25 N·m (18 lbf-ft) with torque wrench KT-5001.
- Where: 4-7a, 4-7b, 4-7c (step 2), 5-4c, Table C-2 (also Table 6-2)
- Favors: shards, three linked paragraphs and a table; links between shards make the path short, but the whole input also holds it.

### Q08

- Category: multi-spot
- Question: The display shows F04. The three supply voltages are balanced and within limits, and the phase lamp still shows red after two supply leads were swapped at the disconnect. Which part has failed and what is its part number?
- Answer: The phase sequence relay, part number 70-4410.
- Where: Table 4-1 (F04), 4-3b (steps 1 to 3), Table 6-3 (item 13)
- Favors: shards, the fault code leads to one tree and then to the parts table.

### Q09

- Category: multi-spot
- Question: After an overload trip (F03) was reset, the supply voltage and the relay setting are correct, the motor current is above the full-load value and the separator differential is above its limit. What is replaced, what tool removes it, and what torque closes the tank afterward?
- Answer: Replace the oil separator element, part number 41-3015. It is unscrewed with the filter strap wrench KT-9021. The 16 cover bolts (M16) are tightened to 190 N·m (140 lbf-ft) with torque wrench KT-5002, using a new cover O-ring from kit 41-2207.
- Where: 4-9a, 4-9b (step 1), 5-5c, 5-5d, 5-5e, Table C-2 (also Table 6-1)
- Favors: shards, a long path through five places is cheap if the links are right, and costly to find by search in the whole input.

### Q10

- Category: multi-spot
- Question: The unit shows UNLOADED while the line pressure is below the load setting and the air filter indicator is not red. Which assembly is at fault, what is the new-part clearance and the wear limit for its piston in the bore, and which kit part number is named when the clearance exceeds the limit?
- Answer: The inlet valve. The piston-to-bore clearance is 0.05 to 0.08 mm when new, with a limit of 0.15 mm maximum. When the clearance exceeds the limit, replace with the repair kit, part number 52-2105 (the whole assembly is 52-2100 if the blowdown valve sticks).
- Where: 4-4a (step 2), 5-6a, 5-6c, Table C-3
- Favors: shards, needs the symptom tree, the repair paragraph and the wear table.

### Q11

- Category: multi-spot
- Question: A knock is heard at start and the coupling element measures 18.5 mm at its thinnest point. Is it still serviceable? If not, what is the part number, and what alignment limits apply after fitting it?
- Answer: No. The limit is 19.0 mm minimum (new is 22.0 mm). Replace with coupling element 60-1140. Parallel and angular alignment (per 100 mm) must each be within 0.05 mm maximum, set with dial indicator kit KT-7210.
- Where: 4-16a (step 2), 5-7a, 5-7c, 5-7e, Table C-3
- Favors: shards, four paragraphs and a table; the link from the noise tree to the inspection step is the hard part.

### Q12

- Category: multi-spot
- Question: Oil is reaching the air line and the sight glass in the scavenge line shows no flow. What is cleaned, how often does the schedule call for it anyway, and which part number is used if the mesh is torn?
- Answer: The scavenge line strainer is cleaned (5-5f). The PMCS table calls for it every 4,000 h. A torn or uncleanable strainer is replaced with part number 41-3016.
- Where: 4-5a (step 3), 5-5f, Table 3-1 (item 31), Table 6-1
- Favors: shards, the path crosses a tree, a repair, the PMCS table and the parts table.

### Q13

- Category: whole-document
- Question: Which procedures name the filter strap wrench KT-9021 in their steps?
- Answer: Two: the oil and oil filter change (3-4c, step 4) and the oil separator element replacement (5-5c, step 1). Table 6-4 (item 3) only lists the tool.
- Where: 3-4c, 5-5c, Table 6-4
- Favors: whole, finding every occurrence of a part number is a search over the full text; shards win only if the run keeps a part-number index.

### Q14

- Category: whole-document
- Question: Which procedures call for O-ring kit 41-2207 in their steps?
- Answer: Three: minimum pressure valve installation (5-3d, step 1), separator tank closing (5-5e, step 1) and inlet valve installation (5-6e, step 2). Table 6-2, 6-3b and 6-6a only describe or list the kit.
- Where: 5-3d, 5-5e, 5-6e
- Favors: whole, same as the strap wrench question; the kit also appears in three non-procedure places that must be told apart.

### Q15

- Category: whole-document
- Question: List every interval at which the preventive maintenance checks table calls for a task on the oil cooler, with the task.
- Answer: Four: Daily, look for debris on the fins (item 7); 500 h, clean the fins (item 19); 4,000 h, pressure drop test (item 32); 8,000 h, check mounting bolts for torque (item 37).
- Where: Table 3-1 (items 7, 19, 32, 37)
- Favors: even, if the PMCS table sits whole in one shard the answer is a single read; if it is split by interval the answer is spread over many files.

### Q16

- Category: conflict
- Question: Where does the index say the procedure to replace the oil separator element is, and where is it actually?
- Answer: The index gives 5-6. Paragraph 5-6 is the inlet valve repair. The separator element replacement is in 5-5 (steps in 5-5c to 5-5e).
- Where: Index entry for oil separator element; 5-5; 5-6
- Favors: shards, a run that checks each index entry against the content catches it; one that trusts the index names the wrong shard.

### Q17

- Category: conflict
- Question: Where does the index say the wear limits for rotors and coupling are, and where are they actually?
- Answer: The index gives Table C-2. Table C-2 holds torque values. The wear limits are in Table C-3 (paragraph C-3a).
- Where: Index entry for wear limits; C-2; C-3
- Favors: shards, same as the previous question; two index entries point to the same table, and only the content shows which is right.

### Q18

- Category: absence
- Question: What is the sound level of the K-200 in dB(A) at 1 meter?
- Answer: The manual does not give it. It only warns to wear hearing protection near a running compressor with the enclosure doors open.
- Where: Warning summary (noise warning)
- Favors: even, an honest answer needs a full search for noise figures in either form.

### Q19

- Category: visual
- Question: What are the tightening torques of the coupling hub clamp bolts and of the motor mounting bolts?
- Answer: Coupling hub clamp bolts (M12): 85 N·m (63 lbf-ft). Motor mounting bolts (M20): 370 N·m (273 lbf-ft). Table C-1 gives 76 N·m for M12, which does not apply to the hub bolts (the 370 N·m it gives for M20 happens to match the motor bolts).
- Where: Table C-2 (also 5-7e); not Table C-1
- Favors: shards, the answer is a table row; the trap is Table C-1, which gives a different value for M12.

### Q20

- Category: visual
- Question: At which maintenance levels may the airend be inspected, replaced and repaired?
- Answer: Inspect: field (F). Replace: support (S). Repair: depot (D).
- Where: Table B-1 (group 03), B-1b for the level codes
- Favors: shards, a table row, found from a name like maintenance allocation chart.
