# lanternfall-rulebook eval

## Expected plan

- Verdict: shard. The rulebook is about 21,000 words in 15 chapters, and most questions a table asks are lookups of one rule, one table row or one stat block. Chapter and section boundaries are clean, so a map of shards lets an agent open one or two small files instead of the whole book.
- Likely approach: split by chapter, then by section where a chapter is long (Callings by calling, Bestiary by creature, Wick-craft by rank), keep a map that names each file's rules and tables, and link each shard to the glossary entries it depends on.
- Trap: the Conditions chapter is the only definition of every condition, and the book says other chapters must defer to it. Callings, Ancestries, Bestiary, rites and the adventure all say "Frightened", "Snuffed", "Bleeding" or "Rooted" without repeating the effect, so a shard that lacks a link to the condition entry gives a wrong or empty answer.
- Trap: stat blocks and tables must stay whole. A creature's seven numbers, a Relic row, the Weapons table and the calling level tables lose meaning when cut, and some rules (Light-shy, Tier, Will) are defined in the Bestiary intro and the stat-block key, not on the creature.
- Trap: The Tallow Steps leans on rules from every chapter (budgets, Lit Hearth, Dusk Clock, Shade shedding, Treasure tables, Hollow Watchman, Candle-Eater). It cannot be sharded as a standalone story; each chamber needs links out to the rules it uses.
- Trap: the Lantern and Oil, Dark and Combat chapters trade rules back and forth (Flame Levels, Blaze and the Dusk Clock, Gutter, Snuffed). An interaction question needs three or four shards, and a map that only lists headings will miss the second and third.

## Questions

### Q01

- Category: pinpoint
- Question: What Steady Difficulty does the Bell-Ringer Automaton's Toll set, what happens on a failure, and what does Toll do to the Dusk Clock?
- Answer: Difficulty 12. A creature that fails is Dazed. The Dusk Clock advances by one segment each time it tolls.
- Where: Bestiary / Bell-Ringer Automaton (Toll).
- Favors: shards. One stat block holds the whole answer.

### Q02

- Category: pinpoint
- Question: What does the Lampwright's level 6 feature let them build, what does it cost in materials, and what is the capacity of the result?
- Answer: Masterwork Lantern: in downtime, with 100 Marks of materials, build a Lantern with capacity 8 Measures and two properties chosen from Hooded, Shielded against wind, Reflective, Quick-Light.
- Where: Callings / The Lampwright (Masterwork Lantern).
- Favors: shards. One feature line in one calling shard.

### Q03

- Category: pinpoint
- Question: What do Rank 2 and Rank 3 rite-scrolls sell for?
- Answer: Rank 2 sells for 90 Marks and Rank 3 for 200 Marks (Rank 1 sells for 40).
- Where: Treasure / Rite-Scrolls and Salvage.
- Favors: shards. One short section.

### Q04

- Category: pinpoint
- Question: What does the Dusk Mother's "Her Children" ability do?
- Answer: As an Action, 1d4 Gloamlings arrive at Near.
- Where: Bestiary / The Dusk Mother.
- Favors: shards. One bullet in one creature shard.

### Q05

- Category: pinpoint
- Question: On the Minor Finds table, which d20 result is a locked strongbox, how hard is it to open, and what does it hold?
- Answer: Result 13. It takes a Hard Wrench check to open and holds 4d6 Marks.
- Where: Treasure / Minor Finds (row 13).
- Favors: shards. One table row, though the table must stay in one file.

### Q06

- Category: pinpoint
- Question: In The Tallow Steps, the party lights the Great Wick with a Success with a Cost. What is the consequence for the next Descent?
- Answer: The Wick lights but gutters, and the next Descent to this Reach starts with the Dusk Clock at 2.
- Where: Starter Adventure: The Tallow Steps / Chamber 7: The Great Wick.
- Favors: shards. One paragraph in the last chamber.

### Q07

- Category: multi-spot
- Question: A level-5 Gleaner stands in Dark with the Dusk Clock at 4. What happens on the second Dark exposure check of a Watch: what kind of check, what Difficulty, and what does a failure cost?
- Answer: The first Dark exposure check of the Watch is passed automatically by Shadow-Wise, so the second is rolled. It is a Steady check (Nerve plus Steady rank) at Hard, Difficulty 14, because the Dusk Clock is at 4 or higher. A failure gives 1 Shade.
- Where: Callings / The Gleaner (Shadow-Wise); The Dark / Gaining Shade (Dark exposure) and The Dusk Clock (stage table, Dusk Deepens).
- Favors: shards. Three small, well-named sections beat reading the whole book if the map links the Gleaner to the Dark.

### Q08

- Category: multi-spot
- Question: A level-4 Wickbearer at Shade 6 holds a Lantern at Steady and has not yet used Steady Hands this Watch. They cast a Rank 2 rite and roll a Success with a Cost. What is the best Measure cost they can pay, what Shade do they gain, and what happens to the Lantern?
- Answer: The cost is 2 Measures: base 2, plus 1 because Shade 6 is Stained, minus 1 from Steady Hands (once per Watch, minimum 1). They gain no Shade because Clean Burn applies (level 4, Lantern at Steady or higher). The Lantern still drops one Flame Level, from Steady to Low, since Clean Burn waives only the Shade. The rite is cast against Difficulty 13.
- Where: Callings / The Wickbearer (Steady Hands, Clean Burn); Wick-craft / Casting a Rite; The Dark / The Shade Track (Stained).
- Favors: shards. Four short pieces; the whole document costs far more tokens, but only if links reach the Shade Track.

### Q09

- Category: multi-spot
- Question: A Candle-Eater hits a Glassborn Wickbearer who carries a Hooded Lantern. What happens to the Lantern and the Glassborn's own light, what can the Wickbearer not do, how does the effect end, and what happens when an ally ends it?
- Answer: The Candle-Eater's Snuffing Touch makes the Wickbearer Snuffed, so every Lantern they carry drops to Flame Level Out. The Prism Skin light (Dim at Engaged, as a Lantern at Ember, using no oil) is never Snuffed. While Snuffed they cannot relight a Lantern, cast a rite or use a calling feature that depends on a flame. It ends at the end of their next turn, or at once if an ally spends an Action to relight one of their Lanterns; a relit Lantern burns at Low (needs a Tinderbox and a Routine Nimble check). The Candle-Eater heals 1d4 Vigor (Gluttony).
- Where: Bestiary / Candle-Eater; Conditions / Snuffed; Ancestries / Glassborn (Prism Skin); The Lantern and Oil / Tending the Flame (Relight).
- Favors: even. The answer needs four shards and the Conditions link; a good map wins on tokens, a weak one loses to the whole book.

### Q10

- Category: multi-spot
- Question: A level-6 Warden raises a Lantern to Blaze for the first time this Watch. What does Lighthouse change, what still happens to the Dusk Clock and to the oil, and what do allies get?
- Answer: Lighthouse waives the extra 1 Measure that raising to Blaze normally costs. The Dusk Clock still advances by one segment, because the first Blaze in a Watch advances it. Blaze still burns 1 Measure per Span. Every ally within Far cannot be Frightened and has +1 Guard until the Warden's Lantern drops below Blaze.
- Where: Callings / The Warden (Lighthouse); The Lantern and Oil / Flame Levels and Burning Bright; The Dark / The Dusk Clock.
- Favors: shards. Three focused sections and the Lighthouse text names the others.

### Q11

- Category: multi-spot
- Question: A level-4 Warden is bitten by a Brine Hound. What condition results, what does it cost each turn, and what are all the ways it can end, including the Warden's own?
- Answer: The Rending Bite makes the Warden Bleeding: 1 Vigor lost at the end of each of their turns (and at the end of each Span outside combat). It ends when someone succeeds on a Tricky (11) Mend check as an Action to bind the wound, when they regain Vigor from healing, or when they take a Vigil. The Warden's Unbroken (level 4) also lets them make a Routine (8) Brawn check at the start of their turn to end it. (Other sources also remove it: a Chandler's Staunch or Second Dawn, or 5m at a Lamp-house.)
- Where: Bestiary / Brine Hound; Conditions / Bleeding; Callings / The Warden (Unbroken); Core Rules / Difficulty.
- Favors: shards. The Bleeding entry is the load-bearing shard, and the Unbroken line is easy to miss in a loose search.

### Q12

- Category: multi-spot
- Question: Five level-3 lamplighters reach Nightfall. How many Threat points is the encounter the GM brings, can a single Dusk Mother fill it, and what else happens at Nightfall?
- Answer: The budget is 5 + 3 - 1 = 7, and a Nightfall encounter is Hard, 1.5 times the budget rounded down: 10 Threat. No, a single Dusk Mother is not enough: a Tier 4 creature is worth 8, so the Dusk Mother plus two Tier 1 Gloamlings (1 each) fills it exactly. At Nightfall every Lantern also drops one Flame Level and the Dusk Clock resets to 4.
- Where: The Dark / The Dusk Clock (Nightfall); Running the Game / Encounter Budgets; Bestiary / The Dusk Mother and Gloamling.
- Favors: shards. Short arithmetic over three small sections.

### Q13

- Category: whole-document
- Question: How many creatures in the Bestiary are Light-shy, and which are they?
- Answer: Seven: Gloamling, Drowned Wretch, Candle-Eater, Mire Lurker, Pale Choir, Tide Revenant, and the Dusk Mother. The Dusk Mother is Light-shy only while a Lantern at Blaze lights her; the other six are Light-shy without condition. (Mothlight Swarm, Tallow Rat, Hollow Watchman, Brine Hound, Shard Wraith, Ash Stag, Bell-Ringer Automaton, Veilwalker and the Unlit are not.)
- Where: Bestiary / every creature entry; Bestiary / Reading a Stat Block (Light-shy definition).
- Favors: whole. Every one of 16 creature entries has to be checked, and a map is unlikely to index a keyword per creature.

### Q14

- Category: whole-document
- Question: Which creatures and which rites can put the Rooted condition on a target, and does any creature ignore it?
- Answer: Creatures that Root on a hit: Drowned Wretch (Clinging), Mire Lurker (Grab) and Tide Revenant (Drowning Grasp). The only rite that does so is Bind Shadow (Rank 2, against the creature's Will). The Shard Wraith ignores Rooted (Flight).
- Where: Bestiary / Drowned Wretch, Mire Lurker, Tide Revenant, Shard Wraith; Wick-craft / Rank 2 Rites (Bind Shadow); Conditions / Rooted.
- Favors: whole. The term appears in a dozen places across four chapters.

### Q15

- Category: whole-document
- Question: List every rite that deals damage, and say which of them ignore Armor.
- Answer: Five rites deal damage: Flare Shot (Rank 1, 1d8 Light), Candle Ring (Rank 2, 1d4 Light), Sear (Rank 2, 2d6 Light plus Burning), Dawn Breaking (Rank 3, 3d6 Light) and Pillar of Lamplight (Rank 3, 2d6 Light). The first four say they ignore Armor. Pillar of Lamplight does not say so.
- Where: Wick-craft / Rank 1 Rites, Rank 2 Rites, Rank 3 Rites.
- Favors: even. All three rank tables are needed, but they sit together in one chapter, so a Wick-craft shard set that is read in full is cheap.

### Q16

- Category: conflict
- Question: A lamplighter who carries a Lantern rolls a Gutter on a check that is not a Failure. Does the Dusk Clock advance?
- Answer: The rulebook states two different things. Core Rules / Flare and Gutter says the Lantern drops one Flame Level, and the Dusk Clock advances only if the lamplighter carries no Lantern (or, in addition, when the Gutter lands on a Failure); the Quick Reference Gutter row also mentions only the Lantern drop. The Dark / The Dusk Clock lists "a roll is a Gutter" among the things that advance the clock with no such condition. A correct answer names both places.
- Where: Core Rules / Degrees of Success (Flare and Gutter); The Dark / The Dusk Clock; Quick Reference / Core Numbers.
- Favors: whole. The two statements are in different chapters and a shard run that opens only one will pick a side without noticing the other.

### Q17

- Category: absence
- Question: What are Pim's Vigor, Guard and Armor?
- Answer: The rulebook does not say. Pim is a named apprentice Chandler in The Tallow Steps (Chamber 4) with a hand-bell and an empty Lantern, but she has no stat block and no numbers.
- Where: Starter Adventure: The Tallow Steps / Chamber 4: The Counting Room (no stat block anywhere).
- Favors: whole. Proving a negative is cheaper from one read than from guessing which shards to open.

### Q18

- Category: absence
- Question: How many total Embers does a lamplighter need for level 7, and what does level 7 grant?
- Answer: The rulebook does not say. The advancement table stops at level 6 (56 total Embers), and each calling's features stop at level 6.
- Where: Callings / Advancement and Embers (table ends at level 6).
- Favors: even. A shard of the table shows the end, but the agent has to decide it is not elsewhere.

### Q19

- Category: visual
- Question: Which weapon in the Weapons table is both Reach and Heavy, and what are its damage, hands, range, weight and price?
- Answer: The Halberd: 1d10 damage, 2 hands, Engaged or Near, Wt 3, 18m.
- Where: Equipment / Weapons (table row).
- Favors: shards. One row, provided the table is kept intact and the properties column is not split off.

### Q20

- Category: visual
- Question: Of the Tier 3 creatures, which has the highest Guard, and what are its Vigor, Attack bonus, damage die and Shade?
- Answer: The Veilwalker: Guard 13 (Pale Choir 10, Bell-Ringer Automaton 11, Tide Revenant 12). Its stat block gives Vigor 18, Will 13, Armor 0, Attack +6, Damage 1d8, Shade 2.
- Where: Bestiary / Pale Choir, Bell-Ringer Automaton, Tide Revenant and Veilwalker stat blocks.
- Favors: even. Four stat blocks are needed, and the numbers exist only in those tables.
