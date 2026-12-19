# Cross-Functional Launch Sync: Vantrail v2.4 (Automated PM Scheduling & Vendor PO Sync)

**Date:** 2026-12-19
**Platform:** Zoom (auto-transcribed via Gong, lightly cleaned for speaker labels)
**Duration:** 43 minutes
**Participants:**
- **Rachel Kim** — Senior Product Manager (Host)
- **Devon Patel** — Staff Backend Engineer
- **Carla Mendez** — Engineering Manager, Core Platform
- **Tomás Herrera** — Head of Field Ops & Implementation
- **Naomi Brooks** — Technical Support Lead
- **Greg Osei** — Enterprise Customer Success / RevOps

---

[00:04]

**RACHEL**: Morning everyone. Well, afternoon for Tomás and Naomi. Give folks like thirty seconds—I see Greg is connecting to audio from his phone. Greg, are you in an airport again?

**CARLA**: Oh, classic Greg. Every single Thursday or Friday he's in Terminal C somewhere.

**NAOMI**: Wait, is that an actual espresso grinder in the background or is someone's radiator dying?

**DEVON**: That's my office space heater. The building turned off steam heat for a valve swap so it's literally fifty-four degrees in here. Let me flip on Krisp noise suppression. Better?

**RACHEL**: Much better, thanks Devon. Greg—hey Greg, we can see your mouth moving, you're muted.

**TOMÁS**: Bottom left corner, Greg. The little microphone icon.

**RACHEL**: Still muted. Okay, he just gave a thumbs up and tapped his AirPods. Give him a sec. While he figures that out, did everyone get the email from Finance about the Q1 Denver offsite? Because Ramp rejected my airport parking receipt from November for "missing itemized breakdown." It's a parking garage, what do they want, an hourly breakdown of how long my Honda sat in row 4B?

**CARLA**: Haha, yeah, Marcus got dinged for a $14 Uber because he didn't write a "business justification." Apparently "getting to the customer site" wasn't specific enough.

**NAOMI**: Pro tip, if you tag it under "Customer Escalation" instead of "General Travel," Finance auto-approves anything under fifty bucks. Don't tell Sarah I said that.

**GREG**: —okay, can you guys hear me now? Sorry, boarding group 3 at O'Hare, I've got like twenty-five minutes before they close the door, maybe thirty.

**RACHEL**: Loud and clear, Greg. Glad you made it. Let me share my screen—oops, wrong window, nobody look at my Slack DMs, close that, okay, here's the v2.4 launch tracker.

[02:41]

**RACHEL**: Alright, let's dive in because we're three weeks out from our target Jan 12 release of v2.4—Automated Preventive Maintenance Scheduling and Vendor PO Sync—and we have three open launch blockers plus a migration timing question. First quick check: Devon, where are we on the NetSuite and QuickBooks PO connector after yesterday's staging soak?

**DEVON**: Core sync engine is solid. We ran forty thousand synthetic maintenance work orders through staging overnight, zero deadlocks, p99 write latency is around 310 milliseconds. The one weird thing we hit on Tuesday—totally unrelated to v2.4, by the way—was v2.3 NetSuite billing codes mapping labor tax lines incorrectly for Canadian fleets.

**TOMÁS**: Oh! Wait, did that hit Maple Leaf Haulage? Because their controller emailed me Tuesday night freaking out about GST lines showing up as zero on November invoices.

**DEVON**: Yeah, that's the exact bug. Billing team has a hotfix PR up, it's not touching our v2.4 branch.

**TOMÁS**: Cool, because if Maple Leaf starts escalating to our VP of Sales again right before—

**NAOMI**: Wait, sorry to interrupt, did Billing actually email Maple Leaf's controller yet? Because ticket 88412 has been sitting in "Waiting on Engineering" since Wednesday afternoon and they pinged us twice this morning asking if they should hold December ACH autopay.

**DEVON**: I saw Priya comment in `#eng-billing` ten minutes ago saying the hotfix goes to prod at 2 PM Eastern today and she'll update the Zendesk ticket right after deploy.

**NAOMI**: Okay, awesome, I'll stop sweating that one. Oh, and Rachel, before we leave the tangent—did anybody else get invited to that random "Q1 Fleet Telemetry Steering Sync" from Marketing on Monday? I have no idea what that meeting even is.

**CARLA**: Yeah, decline it. Marketing thinks we're building predictive tire-wear AI in Q1 because someone left a mock screenshot in the Series B deck. I already told Hannah to cancel the invite.

**RACHEL**: Okay, hilarious as predictive tire AI is, let's drag ourselves back strictly to v2.4 launch readiness so Greg gets the important parts before he boards.

[05:32]

**RACHEL**: Alright, item one: **migration timing for existing beta fleets**. Right now we have 40 fleets in the v2.4 beta cohort—mostly mid-market, plus Ridgeway Freight, Heartland Cold Chain, and Bramble Transport on the enterprise side. Finance and Ops raised a concern last week about cutting existing fleets over to the new v2.4 maintenance ledger mid-month, right before their January 15 billing close. My proposal is: we launch v2.4 on **January 12** for net-new fleets and sandbox testing, and we **hold the production ledger migration for the 40 existing beta fleets until Monday, January 18**, after their mid-month accounting close. Does that work for Engineering and CS?

**DEVON**: Honestly, I love that. Gives us six days of clean telemetry on greenfield fleets before we migrate anyone with historical work-order balances. Zero risk of mixing v2.3 and v2.4 line items inside the Jan 15 close window.

**GREG**: Makes total sense to me. Ridgeway's controller hates mid-cycle ledger changes anyway. Jan 18 works.

**TOMÁS**: Yeah, no objection from Implementation. Gives my folks breathing room after the holiday backlog.

**RACHEL**: Awesome, locking that in tentatively: Jan 12 launch, existing beta fleet cutover held until Jan 18. Moving to item two—and this is the big one—**auto-generated Vendor POs at launch**.

[07:15]

**TOMÁS**: Right, so before we even debate the flag, I need to make sure we're on the same page about turnaround time. Our shop foremen at Ridgeway told me if a PM trigger fires on a Class 8 tractor and the PO sits in limbo for more than fifteen minutes, the mechanic already moved the bay to another truck. They need fast approval turnaround.

**DEVON**: Wait, fifteen minutes? No, the batch PO sync cron runs every fifteen minutes, that's just how often we flush outbound POs to the vendor's ERP webhook. If you want sub-minute flush latency we'd have to switch from batched polling to event-driven push, which isn't in v2.4.

**TOMÁS**: I don't care about the webhook polling interval, Devon—well, I mean I care a little—I'm talking about the $2,500 repair threshold. When a fleet manager has to click approve on a brake-job PO, the shop won't hold the bay if the approval workflow adds two hours of friction.

**DEVON**: Oh, hold on—are you talking about ERP sync latency or the internal approver SLA? Because our queue latency is capped at fifteen minutes by the cron schedule, and for anything under $2,500 the engine doesn't wait for ERP confirmation anyway—

**TOMÁS**: No, you're still talking about NetSuite! I'm talking about *human* approval inside Vantrail before the PO even hits the vendor! If a shop calls in a routine 50,000-mile PM service and Vantrail doesn't auto-issue the PO immediately, the fleet manager has to stop what they're doing, log in, click approve—

**CARLA**: Time out, guys. You're talking completely past each other. Devon is talking about the 15-minute outbound batch job to NetSuite. Tomás is talking about whether a human fleet manager has to click "Approve" in our UI before the PO is released to the repair shop at all.

**DEVON**: Oh. Okay. Yeah, those are two totally different things. Thanks Carla.

**TOMÁS**: Right! Thank you. And *that* is why Greg and I have been pushing to turn auto-PO release ON by default on January 12 for all 40 beta fleets. Ridgeway Freight's QBR is January 21. If their VP of Fleet sees "Draft PO — Waiting for Manual Approval" on every routine oil change, they're going to say we didn't ship automation, we shipped another inbox.

[08:52]

**GREG**: Backing Tomás up a hundred percent here. We literally sold v2.4 to Ridgeway and Heartland on "zero-touch preventive maintenance." If we ship it with manual-only draft POs, I am going to get chewed alive on the Jan 21 QBR. And Bramble Transport is watching how this goes before expanding from 180 trucks to 600.

**DEVON**: Wait a second. Have you guys actually looked at the odometer feed quality across those 40 beta fleets? Because I pulled the staging shadow-run logs yesterday. Eleven of the forty fleets had wild odometer spikes from flaky Samsara and Geotab dongles—like a truck jumping 90,000 miles in twelve minutes because a mechanic swapped a telematics unit without resetting the baseline.

**CARLA**: And do you know what happens if `auto_po_release` is ON by default when a dongle glitches like that? Vantrail fires off three major-service POs—$4,200 each—straight to TA Truck Service or Love's automatically. Real money. Real invoices. Real angry fleet controllers calling our CEO.

**TOMÁS**: That's what the sanity-check filter is supposed to catch! Why doesn't the backend just ignore a 90,000-mile jump in twelve minutes?

**DEVON**: It *does* catch obvious single-reading spikes above 1,500 miles per day! What it *cannot* reliably catch is a drifted baseline after a truck sits in a shop for two weeks, or duplicate VIN registrations where two different vendors have slightly mismatched PM intervals. We saw 19 false-positive PO triggers across 7 fleets in shadow mode *this week*.

**GREG**: Look, I get the engineering caution, I really do, [background PA announcement: *"Final boarding call for Flight 1842 to—"*]—sorry, not my flight—but you cannot ask Sales and CS to market "Automated PO Sync" for two quarters and then launch a manual draft tool across the entire beta! You're treating a rare edge case like the whole feature is broken.

**CARLA**: Greg, nineteen false-positive financial commitments in *one week* of shadow data is not a "rare edge case"! If we auto-send bogus $3,000 purchase orders to external repair vendors for forty customers on day one, Support and Finance will be on fire by noon. I am not signing off on default-on auto-PO release. Full stop.

**NAOMI**: Yeah, sorry Greg, I have to side with Carla and Devon here. My team is *still* underwater from the v2.3 odometer sync bugs. If customers start getting real vendor bills from ghost PM triggers, my queue will triple overnight.

**TOMÁS**: Okay, then what *can* we give Ridgeway and Heartland? Because walking into a QBR with nothing turned on is a non-starter for retention.

[12:14]

**RACHEL**: Hold on—there's a middle ground here that actually protects everyone. What if v2.4 ships on Jan 12 with **draft-only mode ("human-in-the-loop approval required") as the default for all fleets**, AND we expose an explicit per-fleet feature flag—`auto_po_release`—that we *only* enable for Ridgeway Freight and Heartland Cold Chain once they complete a pre-flight telemetry validation checklist?

**DEVON**: Hmm. Wait—how strict is that checklist? If it's just "Greg says they look fine," no. If it means: (1) zero unmapped VINs, (2) 14 clean days of shadow-run odometer delta checks with zero false positives, and (3) a signed-off dollar ceiling per auto-PO—say $1,500 max—then yeah, I can live with enabling the flag for those two fleets specifically.

**CARLA**: Let me think... two fleets, $1,500 ceiling per auto-PO, 14-day clean shadow run, explicit opt-in flag, and everyone else defaults to draft-only approval? I can sign off on that. We can actually monitor two fleets closely during launch week.

**GREG**: Ridgeway and Heartland are my two QBR fires. What about Bramble Transport?

**TOMÁS**: Bramble isn't renewing until May, and honestly their telematics setup is a mess—half their reefers are still on legacy hardware. Sure, I'll look into whether Bramble Transport is still running that ancient Geotab firmware on their refrigerated trailers, just so we know what we're walking into later. They don't need auto-PO on day one.

**GREG**: Alright, fine. If Ridgeway and Heartland can get on `auto_po_release` after passing the checklist, and the rest of the beta starts on draft-only with a clear upgrade path in February, I can sell that story.

**RACHEL**: Great. Then that's **decided**: v2.4 launches Jan 12 in **draft-only mode by default** across all fleets; **only Ridgeway Freight and Heartland Cold Chain** are eligible for the `auto_po_release` opt-in flag at launch, gated by Devon's telemetry validation checklist and a $1,500 per-PO ceiling.

[14:48]

**RACHEL**: Let's assign concrete owners on that right now before we forget. **Devon**, can you write and share the telemetry-validation checklist plus the internal runbook for flipping `auto_po_release`? When can we have that?

**DEVON**: Easy. I'll have the checklist and feature-flag runbook written and posted in Notion by **Tuesday, December 22**.

**RACHEL**: Locked in—Devon, checklist and runbook by Tuesday Dec 22. **Greg**, you'll need to reset expectations with Ridgeway and Heartland and send them the draft-only rollout notice plus the opt-in checklist preview before everyone disappears for the holidays. Can you get that out by Wednesday?

**GREG**: Yep, **Wednesday, December 23**—I'll send the rollout notice and QBR expectation reset to both Ridgeway and Heartland before end of day Wednesday.

**CARLA**: Oh, by the way, while we're talking runbooks—did anyone document what happens when a vendor ERP webhook fails six times in a row?

**DEVON**: It drops into the dead-letter queue and alerts `#eng-po-alerts`, max retry window is four hours.

**CARLA**: Right, nobody outside backend knows those thresholds. Yeah, I can throw up a quick one-pager on the retry dead-letter limits before I fly out Thursday.

**TOMÁS**: Wait, you're—[audio garbles: *"—kzzzrt—robotic distortion—"*]—back on the 4th?

**RACHEL**: Tomás, you went full robot on us for five seconds there. Your AirPods are dying again.

**TOMÁS**: Sorry! Switched to laptop mic. Can you hear me? I was just asking if Carla's out till January 4th—never mind, I'll check the PTO calendar. Look, there's a much bigger elephant in the room that nobody wants to talk about yet.

[17:30]

**NAOMI**: Let me guess. Broken Samsara and Geotab odometer feeds *after* a fleet goes live.

**TOMÁS**: Bingo. Because right now, when a fleet's telematics integration breaks three weeks after go-live—say a customer swaps five trucks or rotates an API token without telling us—who owns diagnosing it and backfilling the missing mileage? Because right now it bounces between Support, Implementation, and Engineering like a hot potato for four days.

**NAOMI**: Let me be crystal clear right now: **Tier 1 Support cannot own ongoing odometer CSV reconciliation and manual mileage backfills.** We have four support reps handling 450 active fleets. In v2.3, every time a Geotab token broke, an engineer told my team to "just grab the CSV export from the customer and run the repair script." My reps don't have prod DB write access, nor should they, and it takes ninety minutes per ticket!

**TOMÁS**: Well, don't look at Field Ops! My implementation managers own the 30-day onboarding window. Once a fleet signs off go-live, my team moves on to the next ten accounts in the pipeline. If we get pulled back into perpetual babysitting for broken customer API tokens six months later, our onboarding SLA collapses.

**CARLA**: And Platform Engineering is *definitely* not becoming a concierge data-patching desk in Q1. We already have a 22% interrupt load from legacy v2.3 bugs. If we absorb ad-hoc telematics repair tickets every time a fleet mechanic unplugs a dongle, we will miss every single Q1 roadmap commitment—including the invoice-matching feature Sales has been screaming about.

**NAOMI**: Okay, well, *somebody* has to own it! You can't launch an automated maintenance scheduler that depends 100% on clean odometer feeds and then have all three departments say "not my job" when the feed inevitably breaks!

**TOMÁS**: Why doesn't the product just let the customer fix their own odometer baseline in the UI?

**DEVON**: Because we cut the self-serve odometer override UI from v2.4 back in October to hit the January 12 date! It's scheduled for v2.5 in March at the earliest.

**NAOMI**: Great! So between January 12 and March, we have a two-month gap where broken feeds will silently stall PM schedules—or worse, trigger alerts nobody owns—and zero agreed operational owner.

**CARLA**: Naomi, before we escalate staffing or carve out an engineering rotation we can't afford, do we even know the actual volume and breakdown? Last month you said "dozens of tickets," but when I glanced at Zendesk, half of them looked like expired API keys that the customer just needed an automated email to fix.

**NAOMI**: It is *not* just expired keys, Carla—a huge chunk is duplicate VINs and unit swaps where the script actually has to rebase the cumulative odometer! Look, you want hard numbers? Fine.

**RACHEL**: Let's get the data on the table first. **Naomi**, can you export the last 30 days of Samsara and Geotab odometer mismatch tickets, categorized by root cause (expired key vs. VIN swap vs. telemetry spike), and drop the sheet in `#launch-pm-v24`?

**NAOMI**: Yes. I will pull the 30-day Zendesk export categorized by root cause and post it in `#launch-pm-v24` by **Monday, December 21 at 5 PM**.

**CARLA**: Good. Once we see the split, we can figure out whether this belongs with a Support playbook, an Ops escalation path, or a lightweight eng tool.

**NAOMI**: Just for the record, I am *not* agreeing to hold the bag in the meantime. We still do not have an owner for post-launch telematics feed triage, and if we hit Jan 12 without one, I'm escalating to leadership.

**TOMÁS**: Agreed, this isn't solved. We're kicking the can, and it's going to bite us.

**RACHEL**: Noted—we are leaving post-launch telematics triage ownership **unresolved** today, and we'll reconvene Tuesday after Naomi's ticket breakdown lands.

[21:40]

**RACHEL**: Quick detour check before we run out of clock—Carla, how is mobile driver-app compatibility looking? Remember last month QA saw iOS 17 devices dropping offline DVIR inspection photos when drivers came back into cell coverage?

**CARLA**: Oh, that wasn't even v2.4, that was the React Native image-compression library bump in the mobile repo. Mobile team pinned it back two weeks ago and crash-free sessions are back up to 99.6%. Zero impact on PM scheduling.

**NAOMI**: Confirming from Support—photo-upload tickets dropped from like twelve a day down to basically one guy in rural Montana still running an iPhone X on three-year-old OS.

**TOMÁS**: Wait, is that guy at Ridgeway? Because Ridgeway swore they replaced all their cab tablets in Q3.

**NAOMI**: No, independent regional hauler out of Billings. We're good.

**RACHEL**: Sweet. Okay, let's check the status page comms plan—who's drafting the release notes?

**TOMÁS**: Marketing already has a first draft in Google Docs, though they called the feature "AI-Powered Autonomous Fleet Orchestration" again. I left twelve comments telling them it's literally rules-based mileage intervals, not AI.

**DEVON**: Please keep fighting that fight, Tomás. If a customer asks me what LLM predicts oil changes I'm going to lose my mind.

[23:05]

**GREG**: Hey guys, sorry—I've got literally four minutes before they scan group 3, and something just clicked in my head from earlier that I need to flag *right now* before I lose signal.

**RACHEL**: Go ahead, Greg.

**GREG**: Earlier when we said we'd hold the existing 40 beta fleets until **January 18** for the v2.4 ledger migration? I just pulled up Heartland Cold Chain's SOW addendum on my phone while standing in line. Their fiscal year-end audit snapshot is **January 15 at midnight**, and their CFO explicitly put a clause in our Q4 expansion that their automated PM ledger has to be live and cut over *before* that Jan 15 snapshot, otherwise they have to keep running their legacy Fleetio spreadsheets for another entire fiscal quarter.

**RACHEL**: Wait—what?! Why am I hearing about a Jan 15 CFO snapshot clause *today*?

**GREG**: Because Legal finalized the redlines last Friday while I was in Dallas and it got buried in the Salesforce opp notes. Look, if we hold existing beta fleets to Jan 18, Heartland misses their audit cutoff and we lose our biggest v2.4 case study for Q1.

**TOMÁS**: Ugh. Wait—can we migrate *just* Heartland on Jan 12 and hold everyone else to Jan 18?

**DEVON**: Actually... hang on. Why were we holding everyone to Jan 18 in the first place? Finance's only worry was mixing v2.3 and v2.4 maintenance ledger schemas mid-month, right?

**RACHEL**: Right, they didn't want mismatched accounting exports on Jan 15.

**DEVON**: Okay, wait—I totally spaced on mentioning this at the start of the call because I finished merging it at 11 PM last night. We actually shipped an **idempotent dual-write compatibility shim** in PR 4812. Any work order written to the v2.4 ledger automatically mirrors cleanly to the v2.3 accounting export view until Feb 1. So migrating existing fleets mid-month won't pollute anybody's Jan 15 billing close at all.

**CARLA**: Wait, did QA verify the dual-write shim against the NetSuite export fixture?

**DEVON**: Yeah, Lena ran all 18 accounting regression cases against it this morning, all green. Honestly, running two staggered cutover cohorts—Jan 12 and Jan 18—is actually *more* ops work for us than just cutting the beta cohort over together on Jan 12 with the shim active.

**RACHEL**: Oh, seriously? If the dual-write shim keeps the Jan 15 accounting exports clean and saves us running two separate migration windows—plus keeps Heartland's CFO happy—then **okay, scratch the Jan 18 hold**. We'll migrate the existing 40 beta fleets on the **January 12 launch window** right alongside the v2.4 release, using Devon's dual-write shim. Greg, does that save Heartland?

**GREG**: Huge save. Thank you Devon, I owe you a steak dinner in Denver—assuming Ramp doesn't reject the receipt. Alright, they're literally calling my group, I gotta drop. Talk Monday!

*[Greg Osei has left the meeting]*

[26:45]

**TOMÁS**: Classic Greg. Drops a contract grenade and boards a Boeing 737.

**NAOMI**: Honestly, I'm just relieved the dual-write shim exists because explaining "you have v2.4 except your ledger is still v2.3 for six days" to forty fleet managers would have been a nightmare.

**CARLA**: Agreed. Just make sure we double-check the shim monitoring dashboard during launch morning, Devon.

**DEVON**: Already on my launch-day checklist.

**RACHEL**: Alright, we've got ten minutes left—let's do a quick sweep on docs and comms and then give everybody some time back. Tomás, how's the customer training deck looking?

**TOMÁS**: About 80% done. Just need screenshots of the draft-PO approval screen once staging settles down. Oh, random question—are we still doing the live webinar on Jan 14, or just recording a Loom? Because last time we did a live webinar, six people showed up and four of them were our own sales reps.

**RACHEL**: Haha, fair. Let's do a tight 8-minute Loom walkthrough and embed it in the in-app banner. Much better ROI. Oh, and speaking of the opt-in checklist for Ridgeway and Heartland—I'll ping Legal about whether the opt-in checklist needs an actual contract addendum line or just an email acknowledgment from their fleet director.

**NAOMI**: Smart. Especially with Heartland's CFO hovering over everything.

**CARLA**: Anything else from anyone? Wait—quick PSA before we drop, the Jira board for v2.4 currently has 114 tickets in "In Review" because nobody closed their sub-tasks after merging. Please clean up your own board hygiene before Monday so leadership doesn't think we're 40% behind schedule.

**DEVON**: Hey, half of those are automated Dependabot sub-tasks that someone wired into our project key!

**CARLA**: Still counts on the burndown chart, Devon. Clean 'em out.

**RACHEL**: Alright everyone, appreciate the candid debate today—we'll reconvene Tuesday once Naomi's ticket data is in `#launch-pm-v24` to settle the post-launch telematics ownership question. Have a good weekend, stay warm Devon.

**DEVON**: Space heater is holding steady at sixty-two degrees. Later everyone.

**NAOMI**: Bye all.

**TOMÁS**: Later!

*[Meeting ended — 43m 12s]*
