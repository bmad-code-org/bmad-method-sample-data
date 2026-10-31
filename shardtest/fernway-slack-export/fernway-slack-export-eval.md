# fernway-slack-export eval

## Expected plan

- Verdict: shard. The export is about 23,000 words in 1,162 messages spread over 70 daily files, in time order, and decisions are buried in threads. A reader who opens day files one by one cannot tell which statement is current. Nearly every question is about one topic across many days, so topic shards that state the current position and then the dated decision history beat both the raw day files and a plain split by day or month.
- Likely approach: resolve every `U…` ID (authors, `<@U…>` mentions, reaction users, `reply_users`) through `users.json` and write real names; convert `ts` epoch values to UTC date and time; keep each thread's parent and replies together even when replies land in a later day file; group by topic (offline-maps storage, release dates, Android tablets, analytics vendor, free tier and paywall, platform and build settings, closure alerts, QA and beta reports, ownership and handovers, CI and ticket bot noise). Each topic shard opens with "Current state" and then lists the decision history oldest to newest, marking superseded decisions and linking to the day file and `ts` of each message. A map names every shard, and a small people shard gives each person's role.
- Trap: four decisions are explicitly reversed weeks later (offline storage Jul 8 to Aug 6, analytics vendor Jul 28 to Sep 9, Android tablets Jul 21 to Sep 3, v3.0 release date several times). A shard that keeps only the first or the most-quoted statement gives a wrong current answer; each shard must say what replaced what and why.
- Trap: several decisions sit in threads whose top-level message is about something else: minimum iOS 17.0 (under a launch-crash report, Jul 29), free tier of 2 offline regions (under a store hero-photo poll, Aug 19), the 150 MB pack cap (under a CDN bill post, Aug 12), pinning JDK 21 (under a CI failure bot message, Sep 2). Sharding by top-level message subject files them under the wrong topic.
- Trap: the release-date ladder has look-alikes. Sep 3 was proposed and rejected; Sep 29 was a proposed release date and later became the store submission date; beta, code-freeze, App Review, QA sign-off and Tallyhawk renewal dates (Oct 15) are not release dates. Only the final decision on Sep 16 (Oct 6) is current, and that message carries an `edited` field.
- Trap: thread replies are separate messages in the file for the day they were posted, linked to the parent only by `thread_ts`. The offline-storage thread and the tablet thread each run across two or three day files.
- Trap: CI (BuildBeacon) and ticket (Trackly) bot messages are noise for most questions but the only source for others (build failures on `main`, the JDK failure thread). Dropping them as noise loses answers; keeping them inline buries the human messages. A separate bot-events shard with counts and dates handles both.
- Trap: Slack text uses `&amp;`, `<url|label>` and `:emoji:` forms, and some channel joins, bot adds and file shares have no useful text. Some facts exist only as absences (the Pro price and the CDN bill in dollars are never stated), so a shard must not fill them in.

## Questions

### Q01

- Category: pinpoint
- Question: What is the minimum iOS version for v3.0, why was it chosen, and what share of iOS sessions was on older versions?
- Answer: iOS 17.0. The new MapLibre native Metal renderer hard-requires iOS 17 and crashed on launch on an iPhone 8 (iOS 16.7.10). Sam reported that iOS 16 or lower was 3.9% of iOS sessions over the previous 90 days. Priya decided it; users below 17 stay on 2.8.x, and a remote-config banner goes out in 2.8.3.
- Where: 2026-07-29.json: Oskar's crash report `1785310836.282123` (thread parent, about an iPhone 8 launch crash), Tomas's renderer explanation and Sam's 3.9% in the replies, Priya's decision `1785331810.112186`.
- Favors: shards, if the decision was lifted out of the crash thread into a platform-support shard. Otherwise whole, because the top-level message does not mention iOS versions as a decision.

### Q02

- Category: pinpoint
- Question: What is the maximum size of one offline map pack file, and how is a large region such as Sierra Nevada delivered under that rule?
- Answer: 150 MB per pack. The server splits larger regions into several packs (Sierra Nevada at about 1.7 GB becomes 12 packs); the client downloads the packs in sequence and verifies each against its sha256, and the region picker still shows one region with the total size and one progress bar.
- Where: 2026-08-12.json: Jun's CDN bill post `1786521923.574282` (thread parent), the proposal and the "12 packs" reply in the thread, Priya's decision `1786526119.601445`.
- Favors: shards. One thread of about 15 messages holds the answer, but only a topic shard filed under offline storage would be found by a question about pack size.

### Q03

- Category: pinpoint
- Question: Why did the Android build fail on Sep 2, and what was decided about it?
- Answer: The failure was "Unsupported class file major version 65": the updated Play Billing library ships Java 21 bytecode, but Gradle picked JDK 17 on a CI image that carried both 17 and 21. Dee proposed and Priya agreed to pin JDK 21 for all Android builds (`jvmToolchain(21)` everywhere, `org.gradle.java.home` removed); Dee did the Gradle change (PR up the same afternoon) and Priya asked Jun to cut the CI image down to JDK 21 only.
- Where: 2026-09-02.json: BuildBeacon failure `1788358809.347012` (thread parent), Dee's proposal `1788359710.740787`, Priya's agreement `1788359899.089376`.
- Favors: whole. A sharding run that drops bot messages as noise loses the thread parent; a run that keeps them in a bot shard needs the reply thread to follow.

### Q04

- Category: pinpoint
- Question: How many offline regions does a free user get, what do Trailhead Pass (Pro) users get, and where was this decided?
- Answer: Free users get 2 offline regions; Trailhead Pass (Pro) gets unlimited regions plus closure alerts for saved routes, and free keeps the daily region digest. Wren decided it on Aug 19 in a reply under Ines's post asking which store hero photo to use, and Priya restated it as decided in the same thread.
- Where: 2026-08-19.json: Ines's hero-photo post `1787144406.917431` (thread parent), Wren's reply `1787146219.680000`, Priya's restatement `1787146507.365693`.
- Favors: shards. The top-level message is about a photo, so a plain split would file the answer under store listing, but a topic shard on the paywall holds it.

### Q05

- Category: pinpoint
- Question: When the Tallyhawk renewal quote first arrived, what increase did it carry and when does the contract renew?
- Answer: The quote was +38% on the current year, and the contract renews on Oct 15 (Sam, Jul 16). A later negotiation reduced the increase to 12% if signed by Oct 15, but the question asks about the first quote.
- Where: 2026-07-16.json: Sam's post `1784207100.329668` (thread parent) with the thread under it.
- Favors: shards. One short thread, if the analytics topic shard exists and keeps the Oct 15 date.

### Q06

- Category: multi-spot
- Question: What failure in beta 1 led to the change in offline map storage, who found it, who first proposed the replacement design, and what file extension and size cap does the replacement use?
- Answer: Oskar found that killing the app mid-download left a corrupt region (blank tiles, log `SQLITE_CORRUPT: database disk image is malformed`; 3 of 8 tries on iOS, 2 of 7 on Pixel 7). Jun first proposed replacing the database with one flat pack file per region, with SQLite kept only for metadata. Priya decided it on Aug 6: `.fernpack` files (header, tile index, tile data) with `packs.db` for metadata. On Aug 12 packs were capped at 150 MB each.
- Where: 2026-08-05.json: Oskar `1785916822.626950` and Jun's proposal `1785925826.403764` (reply in that thread); 2026-08-06.json: Priya `1786002634.503103`; 2026-08-12.json: cap decision `1786526119.601445`.
- Favors: shards. The answer joins four messages over three days; a topic shard with a dated history lists them in order.

### Q07

- Category: multi-spot
- Question: Why was Plumeline chosen on Jul 28, and what three problems led to dropping it on Sep 9?
- Answer: Chosen because it was about a third cheaper than Tallyhawk's +38% renewal quote, its schema registry blocks malformed events, and its cohort builder suits the paywall funnel work. Dropped because (1) it queues at most 500 events on device and drops the oldest, losing on average 38% of events in sessions offline for more than 6 hours (Tallyhawk keeps 5,000 events or 7 days), (2) it has no delete-by-user-id API until Q4, which is needed for GDPR erasure requests, and (3) its Android SDK adds 3.8 MB.
- Where: 2026-07-28.json: Sam's recommendation `1785243654.165373`, decision `1785250817.583798`; 2026-09-08.json: Sam's write-up `1788872425.319837`; 2026-09-09.json: Priya's reversal `1788958849.900695`.
- Favors: shards. Two threads six weeks apart; a vendor shard with both lists side by side is the shortest route.

### Q08

- Category: multi-spot
- Question: Dee estimated the cost of Android tablet support in July. What was the estimate and scope then, and what was the estimate and scope of what actually went into v3.0 after the September decision?
- Answer: In July (Jul 20) Dee estimated about two weeks for proper tablet support: two-pane layouts for the map screen and saved routes list, a landscape state for the region picker and a QA pass over three screen classes. On Sep 3, for the scope actually adopted (phone layouts with content capped at 600dp and centered, map and region picker fluid), she estimated 3 to 4 days, probably 5 with QA. Two-pane layouts, the two-week version, were deferred to v3.1.
- Where: 2026-07-20.json: Dee `1784553924.015818` (reply to Sam's tablet breakdown `1784553051.207251`); 2026-09-03.json: Dee `1788441946.539366`, Priya's decision `1788442514.990315`.
- Favors: shards. Needs the July estimate and the September one together; a tablet shard has both.

### Q09

- Category: multi-spot
- Question: By how much did the offline storage rewrite move the store release date, what were the engineers' estimates for the rewrite, and what milestone dates were set with the new date?
- Answer: It moved the date from Aug 25 to Sep 15, three weeks. Estimates: iOS about 3 weeks, Android 2.5 weeks, server a few days (pack builder 2 days, manifest 1, CDN config 1). The new plan was beta 2 on Aug 31, code freeze Sep 4, App Review submission Sep 8 and release Sep 15. (That plan was itself superseded later; see Q11 and Q17.)
- Where: 2026-07-14.json: Priya's decision on Aug 25 `1784038117.574141`; 2026-08-10.json: Tomas `1786347023.998195`, Dee `1786347950.244807`, Jun `1786349435.870324`, Priya's decision `1786369223.377552`.
- Favors: shards. Four messages in two day files; a release-dates shard links the old and new dates.

### Q10

- Category: multi-spot
- Question: When did Dee's leave start, when was her last day, and who took over her Android work and tablet implementation?
- Answer: Dee announced on Sep 14 that parental leave starts Monday Sep 21, with her last working day Friday Sep 18 and a return in January. Priya's handover (Sep 15): Jun takes Android offline maps (downloader service, pack reader, notification, Xiaomi handling), Google Play Billing including restore and expiry, and tablet layout implementation, with Ines owning the tablet spec and review; the tile pack server and CDN stay with Jun, iOS stays with Tomas, Android QA stays with Oskar.
- Where: 2026-09-14.json: Dee `1789390843.882416`; 2026-09-15.json: Priya `1789477209.765141`; 2026-09-18.json: Tomas's farewell `1789717526.163548` and Dee's final merge note `1789735209.750539`.
- Favors: shards. A people-and-ownership shard with the handover; the whole input is large for a three-message answer.

### Q11

- Category: whole-document
- Question: List every date proposed or decided as the v3.0 store release date, in the order it was proposed, with who proposed it and what became of it. Do not include beta, code freeze, submission or QA dates.
- Answer: (1) Aug 18, from Wren via Priya on Jul 2 (roadmap review); not committed, replaced Jul 14. (2) Aug 25, decided by Priya on Jul 14 after the 5-week offline maps estimate; replaced Aug 10. (3) Sep 15, decided by Priya on Aug 10 after the storage rewrite; replaced Sep 16 (Priya already said on Sep 11 it was not happening). (4) Sep 3, floated by Wren on Aug 20 to launch before Labor Day weekend; rejected by Priya on Aug 21, never adopted. (5) Sep 29, proposed by Priya on Sep 11 "unless someone shouts"; replaced Sep 16, and Sep 29 became store submission day. (6) Oct 6, decided by Priya on Sep 16; current, with Android staged rollout starting at 10 percent.
- Where: 2026-07-02.json `1783002622.845246`; 2026-07-14.json `1784038117.574141`; 2026-08-10.json `1786369223.377552`; 2026-08-20.json Wren `1787231704.817889` and 2026-08-21.json Priya `1787317220.454610`; 2026-09-11.json `1789131615.220855`; 2026-09-16.json `1789563619.987681`.
- Favors: whole. Six dates across three months, one of them in the middle of the sequence by proposal order, and two look-alikes (Sep 29 later reused). A sharded run must have a complete dated release-date history to match.

### Q12

- Category: whole-document
- Question: At the end of September, who owns each of the following: the v3.0 release and store submissions, iOS offline maps, Android offline maps, the tile pack server and CDN, the Tallyhawk renewal and event schema, QA sign-off, Android tablet layout implementation, Google Play Billing?
- Answer: Release and store submissions: Priya (go/no-go jointly with Wren). iOS offline maps: Tomas. Android offline maps: Jun (from Dee, after the Sep 15 handover). Tile pack server and CDN: Jun. Tallyhawk renewal and event schema: Sam. QA sign-off and the release checklist: Oskar. Android tablet layout implementation: Jun (from Dee), with Ines owning the spec. Google Play Billing: Jun (from Dee). Wren owns pricing and the free vs Pro split; Ines owns design and the store listing.
- Where: 2026-08-03.json Priya's ownership list `1785762643.922072`; 2026-09-09.json `1788958849.900695` (Sam owns Tallyhawk renewal and schema; Jun removes Plumeline); 2026-09-15.json handover `1789477209.765141`, Priya's follow-up `1789484418.817072`; 2026-09-24.json Sam `1790254848.083647`; 2026-09-28.json Oskar `1790580600.500724`.
- Favors: even. The ownership shard must combine the Aug 3 list with later changes; the whole input offers the same facts but at 23,000 words.

### Q13

- Category: whole-document
- Question: How many build failures did the BuildBeacon CI bot report on the `main` branch between Jul 1 and Sep 30, and on which dates?
- Answer: 9: Jul 9 (android-unit), Jul 21 (ios-ui-tests), Jul 30 (android-lint), Aug 11 (android-unit), Aug 13 (ios-ui-tests), Aug 20 (android-lint), Aug 26 (android-instrumented), Aug 28 (ios-ui-tests), Sep 2 (android-bundle). Three more failures were on feature branches (`ines/onboarding-spike` Jul 2, `ines/closure-callout` Aug 20, `jun/play-billing-restore` Sep 22) and do not count.
- Where: 2026-07-09.json `1783603812.273745`; 2026-07-21.json `1784648435.419546`; 2026-07-30.json `1785421526.017179`; 2026-08-11.json `1786456244.429161`; 2026-08-13.json `1786631457.308141`; 2026-08-20.json `1787223653.050656`; 2026-08-26.json `1787753749.130222`; 2026-08-28.json `1787929243.605243`; 2026-09-02.json `1788358809.347012`.
- Favors: shards, only if bot events are kept in a dedicated shard with every failure listed. Otherwise whole.

### Q14

- Category: conflict
- Question: How does v3.0 store offline map regions on the device?
- Answer: As one flat `.fernpack` file per pack (header, tile index, tile data), with large regions split into packs of at most 150 MB, downloaded with HTTP Range resume and verified against the manifest sha256; SQLite only holds a small metadata database (`packs.db`). This reversed the Jul 8 decision to store one MBTiles SQLite file per region, reversed on Aug 6 after the corruption on interrupted downloads (and slow VACUUM on 1.8 GB files).
- Where: 2026-07-08.json: Tomas's decision request `1783497985.703287`, Priya's "Decided" `1783527150.844992`; 2026-08-06.json: Priya's reversal `1786002634.503103`; 2026-08-12.json: cap `1786526119.601445`.
- Favors: shards. The conflict is the point of a decision-history shard; a whole-input reader may stop at the July "Decided" or at the first mention of MBTiles.

### Q15

- Category: conflict
- Question: Which analytics vendor does Fernway use for v3.0, and was there ever a different decision?
- Answer: Tallyhawk. On Jul 28 Priya decided to switch to Plumeline (Jun to integrate, Sam to own schema and dashboards, Tallyhawk not renewed). On Sep 9 she reversed it: Plumeline was dropped, Tallyhawk stays, Sam owns the renewal and event schema, and Jun removed the Plumeline SDK (done Sep 10, shipped in beta 3). Plumeline was never signed, only a 30-day pilot. Tallyhawk later capped its renewal increase at 12% if signed by Oct 15 (Sep 24).
- Where: 2026-07-28.json `1785250817.583798`; 2026-09-09.json `1788958849.900695`; 2026-09-10.json Jun `1789029951.183816`; 2026-09-24.json Sam `1790254848.083647`.
- Favors: shards. A vendor shard with "current: Tallyhawk; superseded Jul 28" answers it at once.

### Q16

- Category: conflict
- Question: Does v3.0 support Android tablets?
- Answer: Yes. On Jul 21 Priya decided to drop Android tablets for v3.0 (tablets were 0.6% of all sessions, 2.1% of Android sessions, and the work cost about two weeks). On Sep 3 she reversed it because the Trailhead Co-op pilot contract requires Android tablet support for 140 ranger-station Galaxy Tab A9 tablets. In v3.0 tablets get phone layouts capped at 600dp and centered, the Play Console device catalog does not exclude tablets, and two-pane layouts are deferred to v3.1.
- Where: 2026-07-20.json Sam `1784553051.207251`; 2026-07-21.json Priya `1784640639.353760`; 2026-09-03.json Wren `1788440443.618674`, Priya's reversal `1788442514.990315`.
- Favors: shards. The correct answer states the latest status and names the superseded Jul 21 decision.

### Q17

- Category: conflict
- Question: A teammate says v3.0 ships to the stores on Sep 29. Is that right, and what is Sep 29?
- Answer: No. The store release date is Tuesday Oct 6, decided Sep 16. Sep 29 was proposed by Priya on Sep 11 as the release date, but the Sep 16 decision dropped it and made Sep 29 the day the iOS build went to App Review and the Android bundle to Play production (both done on Sep 29). Before that, Sep 15 had been the date from Aug 10 to Sep 11.
- Where: 2026-09-11.json `1789131615.220855`; 2026-09-16.json `1789563619.987681` (message has an `edited` field); 2026-09-29.json Tomas `1790673006.832868`, Jun `1790686814.377433`.
- Favors: shards. Needs the Sep 16 message and the Sep 29 submissions; a release-dates shard holds both.

### Q18

- Category: absence
- Question: What price did Wren set for Trailhead Pass (monthly and annual)?
- Answer: The export does not say. Wren confirmed on Sep 2 that the price was set in both stores and in the entitlements config, but refused to write the number in the channel and pointed to a pricing doc (`Pricing v3` link). Earlier mockups used a placeholder "$X.XX / year". The only price-related facts are a 7-day free trial (annual plan only on Google Play) and that annual should be cheaper per month than monthly.
- Where: 2026-09-02.json: Wren `1788354017.654080`; 2026-07-23.json Priya's placeholder reply `1784821219.197292`; 2026-08-26.json Wren's advisor note `1787763603.428454`; 2026-09-04.json trial note `1788530416.617545`; 2026-09-22.json `1790069151.107437` (price set, still no number).
- Favors: whole. Confirming a negative needs the whole thread history; shards can answer fast only if the pricing shard states the price is absent.

### Q19

- Category: absence
- Question: What was the tile CDN bill, in dollars, for July or August?
- Answer: The export does not give a dollar amount. Jun said on Aug 12 that bandwidth for region downloads had doubled versus June, mostly because beta testers re-downloaded regions, and the thread led to the 150 MB pack cap.
- Where: 2026-08-12.json: Jun's post `1786521923.574282` and its thread.
- Favors: even. A shard that summarises the CDN thread should preserve "doubled versus June" without a number; the whole input shows no figure anywhere.

### Q20

- Category: who-said-what
- Question: Who first suggested replacing the SQLite region database with one flat file per region, and in the thread under whose top-level message was it said?
- Answer: Jun, in a reply at 10:30 UTC on Aug 5, in the thread under Oskar's top-level corruption report. Tomas had earlier argued the cause was double-applied chunks and that he could patch it; Priya made the decision the next day. (Jun had mentioned on Jul 7 that a flat file with an index would read about as fast as MBTiles, but only as a benchmark comparison, not as a replacement proposal.)
- Where: 2026-08-05.json: Oskar's top-level post `1785916822.626950`; Jun's reply `1785925826.403764`.
- Favors: shards, if the shard keeps speaker names on each message. Resolving `U03JH2ZVA` to Jun needs `users.json`, which a shard that drops names would lose.
