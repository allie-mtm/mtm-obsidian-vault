# knowledge/README.md — MTM fact base index

Consolidated 2026-10-22 from the seven fact-base files below. This README indexes them, lists every disagreement found between or within them, consolidates the "never publish" and "pipeline" lists, and names the gaps a writer will hit. It does not rewrite the files and does not resolve anything. File tags used in this README: **[products]** **[weights]** **[programs]** **[positioning]** **[buyers]** **[sales]** **[regional]**; the original `[src: …]` tags are kept beside them.

---

## 1. File index

| File | What it holds |
|---|---|
| `knowledge/products-and-configurations.md` **[products]** | Every line MTM sells (steel/aluminum end dumps, hybrid, 4D, rentals, used, parts, dump bodies) as published on mtmtrailers.com 2026-10-22 and as discussed internally; how configs get made (stock vs BTO vs ad hoc), 2027 slot strategy. <br>Only file that successfully fetched the live site on 2026-10-22; all live-page figures live here. |
| `knowledge/weights-and-specs.md` **[weights]** | Every weight number on record (Weight Reference.md EL rows, AL-vs-steel frame table, notable configs), how MTM derives weights (Acumatica BOM, lightest standard config), dimensions/gauges, cubic-yard calculator logic. <br>Live site NOT read (Cloudflare 403); published ranges come from the 2026-10-02 Geo Spec Cheat Sheet snapshot. |
| `knowledge/programs-warranty-and-what-may-be-said.md` **[programs]** | Uptime Protection 7-yr warranty terms and proration, 4D 2-yr warranty, Uptime Club (public but paused), MTM Capital promo history, leasing rules, Rentals/Pathway to Ownership, used, parts & service. <br>Longest internal-only section (aluminum economics, discounts, credit tiers, Northland, Club economics). |
| `knowledge/positioning-voice-and-competitors.md` **[positioning]** | Four pillars, voice fingerprint, banned phrases, taglines/CTAs, exemplar lines, audience definition, competitor set (Mac/East primary; Brazos, Ranco, Clement, Travis, Armor-Lite, Coras, etc.), which competitors may be named. <br>Carries market-share and AI-visibility numbers and the "Mac and East only" naming rule. |
| `knowledge/buyer-questions-and-objections.md` **[buyers]** | How buyers actually ask (vocabulary, SMS verbatims, Spanish share), the objections by theme (weight/payload, steel vs aluminum, frame type, price, financing, lead time, trade-in, warranty, rentals, used, parts, product gaps) and the rep answers on record. <br>Sources are paraphrased VoC summaries, Granola auto-transcripts and HubSpot SMS; speaker labels unreliable. |
| `knowledge/sales-process-leadtimes-and-territories.md` **[sales]** | Inquiry→quote→sign→deposit→finance→build→pickup flow, dated build-slot and lead-time snapshots, stock-vs-BTO policy, dealer relationships (Tracey Road, Yancy, Michigan), rep roster/titles/territories, phone routing, whitelisted rep pages, 4D channel decisions. <br>Includes change-fee rules and the deposit/scheduling rules reps follow. |
| `knowledge/regional-specs-and-regulations.md` **[regional]** | Published regional steel series (NY/NE/Chicago/Michigan), field detail for NY, Michigan (train), Texas/South-Central, other states' spec asks and law points as reps explain them (REPS-SAY / VERIFY), site-access restrictions, data-center push, ad/sign placement. <br>Has a status key (PUBLISHABLE / REPS-SAY-VERIFY / UNDER REVIEW); live site not read (403). |

---

## 2. Cross-file conflicts (for Allie to resolve — highest impact first)

Each item quotes both sides with their tags. Nothing is resolved here; a writer who touches any of these uses a `[NEEDS SME]` placeholder that names the conflict.

1. ~~**Rentals → ownership language.**~~ **RESOLVED 2026-10-22 by Allie: not a conflict.** Pathway to Ownership is offered through rentals; the live line is correct. The rule bans *rent-to-own* framing only: renting builds credit with MTM, then the customer buys a NEW trailer financed through MTM Capital; the rented unit is never the one owned and payments don't convert to equity. Original text kept for the record: **Rentals → ownership language.** Live site copy positions rentals as short-term plus "a clear path to ownership through our rental programs" [products: src: https://www.mtmtrailers.com/rentals/, 2026-10-22] vs standing rule "Rental does NOT automatically lead to Pathway to Ownership enrollment. These are separate, intentional agreements. Never imply one leads to the other." [programs: src: MTM Rentals/Overview.md L7–8; CRITICAL_FACTS.md L17] and "Pathway to Ownership Program is separate and intentional; never conflate with rent-to-own" [products: src: CRITICAL_FACTS.md L16-17]. The live page violates the rule as written.

2. ~~**Uptime Club: confidential vs publicly launched vs paused.**~~ **RESOLVED 2026-12-17 by Allie: public but paused, not confidential; no new Club copy unless she revives it.** [src: Allie, 2026-12-17; CRITICAL_FACTS.md | 2026-12-18] The 2-day-decision wording question below is still open. Original text kept for the record: "the Uptime Club stays confidential" [programs: src: ~/mtm-ai-dept/CLAUDE.md rule 4; Word & Phrase Bank.md L170–172] and "Club stays confidential" [positioning: src: Word & Phrase Bank.md L170-193] vs approved public launch copy incl. perks and "first 3 years FREE" [programs: src: Meta/Social Copy.md L543–776 | July 2026] vs MJ "PAUSE the Uptime Club for now … revisit as a Q4 engagement play only" [programs: src: MJ Weekly/2026-08-11 Marketing Management.md L44,206]. Also whether the "2-day warranty decision" is public or Club-only: "The '2-day warranty approval' is a Club perk, not the public warranty" [programs: src: Word & Phrase Bank.md L183] vs public competitor chart row "Warranty Claim Decision MTM 2 days" [programs: src: 2026-06-30 Warranty details for dump trailers.md L18–34] vs "2 days" [programs: src: 2026-06-30 Warranty details L22] vs "two business days" [programs: src: _Review/2026-07-09 Uptime Club Quick TB.md L16–18; Meta/Social Copy.md L590].

3. **Warranty transferability (three versions) and eligibility cut.** Documents "made solely to the first purchaser" vs 2026-10-02 decision that MTM end dumps ARE transferable with the 30-day registration gate [programs: src: Phase 1 Spec L227; START HERE.md L25] vs rep on a call: "we will honor that warranty if Joe blow sells this trailer to another Joe blow… That is for the life of the product regardless of owner" [buyers: src: SW 2026-06-01 L175] (no gate). Eligibility: "Standard on every new 2027 MTM end dump and forward" [programs: src: Uptime Club Overview.md L39] vs rep "7-year for 2027 models 'June one build'" [buyers: src: SW 2026-06-01 L167; SW 2026-06-08 L712] while "Inventory moved to '2027 inventory' model year in early Aug 2026" [products: src: 2026-08-12 TruckPaper Visit.md L28-30] — model year vs build date is unstated.

4. **Competitor warranty length used in public comparison.** "Mac has three year. I have a hard time believing [East] as one year, but I guess they do." [buyers: src: SW 2026-06-15 L2480; positioning: src: same L2480; programs: src: Sales Weekly/2026-06-15 L99] vs "Mac/East: 1 year each (verify before publishing)" [programs: src: 2026-06-30 Warranty details L20] vs MJ "one-year or a two-year warranty" [programs: src: Uptime Club — MJ Messaging & Voice.md L58] vs "Seven times our competitors (vs. typical 1–2 yr coverage)" [positioning: src: MJ Messaging & Voice.md L60, L125] vs approved email "Most manufacturers still hand you a one-year warranty." [programs: src: Email Copy/Email Copy.md L634] vs competitor "lifetime warranty" offer from Viper [buyers: src: SW 2026-06-15 L2064]. No authoritative source for either competitor's current term.

5. **Published steel line ranges (live site vs vault snapshot vs internal sheet) and site provenance.** Full-frame: index "56" to 72" wall height", "Flat-bottom tubs" [products: src: /trailer-lines/, 2026-10-22] vs detail "23' to 45'", "48" to 96" wall height", "Half-round or Flat-bottom tubs" + body "elliptical tubs" [products: src: /trailer-lines/full-frame-end-dump/, 2026-10-22] vs "26'–36', walls 56"–72", flat-bottom" [weights: src: MTM Geo Spec Cheat Sheet.md L30 | 2026-10-02; regional: src: same L28–L35] vs "Covers 26, 28, and 30 foot models" [products: src: 2026-05-28 Full Frame (Short) Spec Sheet Review.md L26]. Quarter-frame: index "23' to 28'" vs detail "23' to 45'", "56" to 100" wall height" [products: both pages, 2026-10-22] vs "23'–28', walls 56"–62"" [weights: src: Geo Spec Cheat Sheet.md L31]. Frameless: index "40'" vs detail "40' to 45' long", "60" to 96" wall height" [products: 2026-10-22] vs "40', walls 60"–84"" [weights: src: Geo Spec Cheat Sheet.md L32]. Provenance: [products] states every live page was fetched 2026-10-22, while [weights], [programs], [regional] state "every fetch … returned Cloudflare HTTP 403 on 2026-10-22" — two files cite the 2026-10-02 snapshot as "published" where [products] cites different live values.

6. **102"-wide aluminum: published range vs what is built.** Site/cheat sheet: Aluminum Frameless "96" - 102" Width" [products: src: /trailer-lines/frameless-aluminum-end-dump-trailer/, 2026-10-22], Aluminum Full Frame "box tub 96"–102" wide" [weights: src: Geo Spec Cheat Sheet.md L35] vs "Frameless aluminum currently offered at 102" wide only at 36' and 39'" [products: src: 2026-10-05 Sales Team Weekly Meeting-transcript.md L1118-1222] and "102"-wide boxes on aluminum under 34 ft: not offered; losing some deals to Mack/East who go down to 28 ft" [weights: src: Sales Weekly 2026-10-05 L102; products L91, L102-103; regional §10]. Also Aluminum Quarter Frame published "24' - 30'" [products: site 2026-10-22] vs "30-foot aluminum quarter frame … being laid out; configurator open for 24/26/28/30 ft" [weights: src: _Review/2026-09-21 L38-41].

7. **28' aluminum full-frame weight.** "28' Aluminum Full Frame 10,750 lbs" [products: src: Weight Reference.md L33; weights: L33] vs "28ft EL FF AR SL Tandem 14,460 lbs" [weights: src: Weight Reference.md L13] (also 14,700 / 15,350 SP rows L15-16) vs frame table "28': AL FF 3,680.92" [weights: src: Weight Reference.md L22] with "whether rows are frame-only or complete trailer is not stated". [products] lists 10,750 without the conflict flag. Same family: 26' triple air ride "15,600 lbs" [weights: src: Weight Reference.md L10] vs "15, 6 20" read aloud [weights: src: 2026-05-28 FF Short transcript L18]; "32' AL FF Triaxle … 15,620" and "32' AL FF Quad Axle … 15,620 lbs (identical … as written)" [weights: src: Weight Reference.md L34-35]; published short-FF weights had "some differentials … backwards (700 vs 400 pound variations)" and were "pencil whipped" [weights: src: Steel/2026-05-28 … Review.md L32-34; transcript L18].

8. **Lead-time messaging.** VoC copy angle "Ready-to-go trailers ship in 3–5 days" and "'ready in 3–5 days' vs. '6–8 week build'" [buyers: src: VoC L65, L83] vs "7-9 weeks minimum, 10-14 weeks for aluminum, 16-20 weeks for custom builds" [products: src: 2026-07-20 Sales Team Weekly Meeting.md L60-61; sales: same] vs new-variant "16 to 18 weeks" [products/sales: src: 2026-10-05 …-transcript.md L1014] vs "any new sales for the most part are the first week of January" with "steel full frames booked to last week of January" [sales: src: 2026-10-19 …-transcript.md L341; note L40-45]. 4D: "5+ month lead times" (Apr 2026) [sales: src: 2026-04-10 Brian Anderson … .md L50-57] — current 4D lead time marked [NEEDS SME: Jill/Carl].

9. **Available stock on 2026-10-19.** "Current stock: only 4 available units" [products/sales: src: 2026-10-19 Sales Team Weekly Meeting.md L51] vs "There's 17 right now. Yeah, we have for available stock units." [products/sales/buyers: src: 2026-10-19 …-transcript.md L477]; [buyers] cites "17" as stock without the 4.

10. **What "Texas spec" is, its weight claim, and the hybrid family's dimensions.** Approved copy "Texas Asphalt Spec — a full frame tri-axle designed to meet the demands of Texas bridge laws … Lightweight (12,500 lbs) | 48" RB sidewalls" [regional: src: Social Copy.md L254–L258; weights: L257-258 "ad copy, derivation not stated"] vs LSJ: MTM's Texas asphalt spec "is not recognized as Texas spec by the market"; operators call it a Louisiana trailer; Texas prefers quarter frame [regional: src: 2026-07-30 LSJ - Visit.md L35, L40–L41] vs engineering rename "hybrid lightweight steel" [regional: src: 2026-09-21 Review Current Specs and Roadmap.md L56]. Hybrid dimensions: "23-foot (Texas) to 36-foot (Hanson)" with interim "23 and 26 foot options (48 and 56 inch tall)" [products: src: 2026-05-28 … Review.md L48-57] vs "26, 28, 30 ft round bottom steel on aluminum full frames" [products: src: 2026-06-15 Review Current Specs and Roadmap.md L42] vs "sidewall heights 48" and 54"; lengths 23, 26, 28, 30 ft" [weights: src: _Review/2026-09-21 … L54-55; regional: L52–L56]. Standard-line or quote-only is [NEEDS SME] in [products].

11. **Indiana/Ohio scrapyard "full frames only" claim — publishable or not.** Listed as "PUBLISHABLE as trend statements; name no customer" [regional: §6, src: 2026-10-05 … -transcript.md L1674; note L118] vs "is one rep's field report, not a cited rule" [buyers: ⚠ CONFLICT, src: SW 2026-10-05 L1674].

12. **Standard warranty scope and curve as reps describe it vs the signed document.** Document: "labor, freight and downtime not covered"; "parts only" [programs: src: Phase 1 Spec L115, L221] vs rep pitch "instead of one year bumper to bumper. Now you get three years… the two-year extension of bumper to bumper" [buyers: src: SW 2026-06-08 L880] vs "our pistons are only a one year… bumper to bumper second years remainder" and aftermarket parts "three years" [buyers: src: SW 2026-05-11 L3913] vs rep "They're getting a new trailer, five year warranty" (May 2026) [buyers: src: SW 2026-05-11 L3737]. Years at 100%: 4 years [programs: src: 2026-05-04 Uptime Club + May Strategy.md L50] vs 3 years [programs: src: same L52; Uptime Club Overview.md L40]. Proration after year 3: "TBD" [programs: src: Uptime Club Overview.md L40,120] vs 100/100/100/90/60/40/20 [programs: src: Phase 1 Spec L115,224]. 4D term: 2 years vs owner's-manual PDF 1 year [programs: src: START HERE.md L13; Phase 1 Spec L115]. 2026-and-earlier 5-year curve "100%, 100%, 80%, 60%, 40%, 20%" (six values for a 5-year term) [programs: src: 2026-05-04 … L49].

13. **Lease terms as pitched.** Down payment: "zero money down" [programs: src: 2026-Q2 Sales Strategy.md L34; Sales Weekly/2026-05-11 L88] / "no money down if they sign a two, three, four year contract" [buyers: src: SW 2026-05-11 L2577] vs "No down payment required unless credit challenges exist" [programs: src: Sales Weekly/2026-06-15 L65] vs a lease that "required $5K down" [programs: src: Sales Weekly/2026-08-31 L47] vs "custom trailer flagged upfront with 20% deposit → approval letter serves as deposit for standard trailers" [sales: src: 2026-06-15 Sales Team Weekly Meeting.md L66-72] vs used-equipment leasing partner "requires 20% down" [programs: src: Brian collab 2026-08-28 L85]. Monthly savings: "$300-400 lower" [programs: src: 2026-Q2 Sales Strategy.md L34] vs "$400-500 less" [programs: src: 2026-05-01 Trailer Leasing Program Update.md L20] vs "$500-1000 less" [programs: src: Sales Weekly/2026-05-11 L89] vs rep "two to three hundred dollars a month less" [buyers: src: SW 2026-05-11 L3521].

14. **Financing thresholds and deposit (internal, but reps say them to buyers).** "20% down (640+ credit)" [buyers: src: VoC L64] vs "650+ qualifies for standard MTM Capital rates" [programs: src: 2026-04-14 Customer Financing Process Map.md L44] vs "credit… around that 650", "a hard no for… under 650" [buyers: src: SW 2026-04-13 L1498–L1584]. Deposit: "MTM Capital requires 20% down" [sales: src: 2026-09-11 MTM _ Tracey Road - Meeting.md L71] vs "10% option for 750+ credit" [programs: src: Process Map L44-58]. Standard rate: "Regular MTM Capital rate 13.99% with exceptions to 8.99%; promo rates 12.99% / 10.99%" [programs: src: MJ Weekly/2026-04 April Finance Promo.md L11–13] vs "standard rate '10.99… down to 8.99'; '700 under our standard financing is 1199'" [buyers: src: SW 2026-04-06 L3273; SW 2026-06-08 L1112].

15. **Rental fleet facts.** Site "27 listed, Available 5 / Rented 22" [products: src: /rentals/, 2026-10-22] vs "We have 35 trailers, 34 currently rented" [buyers: src: SW 2026-06-15 L3344] vs "no available units currently" (Aug) [products: src: 2026-08-19 … L56-57]. Model years in approved copy: "2024–2025 trailers" [programs: src: Meta/Social Copy.md L116] vs "2024 and newer" [programs: src: Meta/Social Copy.md L214] vs live rental listing "26′ Elliptical | Quarter-Frame | 2027 MTM" [products: src: /rentals/, 2026-10-22]. Rental page URL: "https://www.mtmtrailers.com/equipment-rentals/" [programs: src: MJ Weekly/2026-06-16 Marketing Management.md L101] vs "https://www.mtmtrailers.com/rentals/" fetched live [products: 2026-10-22].

16. **Aluminum lengths at the top of the range.** "39' is the correct spec term for the aluminum long frameless (not 40')" [products/weights: src: Weight Reference.md L42-43] vs promo note "even 40-foot" [products: src: 2026-08-19 Sales Team Weekly Meeting.md L109] vs Hansen article "40-Foot Aluminum Full-Frame" scrap build [weights: src: Hansen article L23 | 2026-06-04] while published Aluminum Full Frame tops at "26' - 38'" [products: site 2026-10-22; weights: cheat sheet L35]. Farmer-spec 39' frameless: "39 ft, 102 in wide, 48 or 54 in tall ... targeting Q3" [products: src: 2026-06-15 … L34] vs "Q4 this year in 96 wide ... That'll be the farmer spec" [products: src: 2026-10-05 …-transcript.md L918].

17. **Current vs pipeline status of specific options.** 28-ft quad / mechanical suspension: "28-foot quad axle now available"; "Mechanical air ride suspension option added" [products: src: 2026-05-28 … Review.md L38-41] vs listed under Pipeline [weights: src: same L38-42; 2026-06-15 Roadmap L37] vs "Mechanical suspension: first stock trailer targeting end-of-October build" [sales: src: 2026-09-28 … L105]. 40-ft spread-axle scrap: "available to sell now, one or two sold" [products: src: 2026-06-15 … L41] vs placed under Pipeline [weights: src: L41]. Aluminum frameless 22/28/32 ft: "in progress"/"in the queue" [products/weights] with no later status; Q2 roadmap listed "22 ft frameless, 32 ft frameless" releases [buyers: src: SW 2026-04-20 L513–L737].

18. **Lo Riser® specs.** Site "12'8" - 29'11" Deck lengths", payload "6,000 - 22,00" [sic] [products: src: /trailer-lines/lo-riser/, 2026-10-22] vs "usable deck 12–16 ft"; "payload 6,022–22,000 lbs" [weights: src: 2026-04-10 4D Website Updates.md L5-11; products: same L5]. [weights] states 12–16 ft as fact without the flag. 4D competition: "Air Tow is the only real competitor on Lift-a-Load" [products: src: 2026-04-06 4D Planning Meeting.md L27-29] vs "You just don't have the competition for something like that." [positioning: src: 2026-10-07 Four Degree Q4 Kickoff-transcript.md L23].

19. **Tub interior widths and calculator constants.** Steel short full frame "standard tub width 96", inside width 90"" [weights: src: 2026-05-28 FF Short transcript L18] vs calculator hard-codes "elliptical 96"" interior and "round bottom 102"" interior [weights: src: 2026-06-03 CY note L17-20; products: L13-24]. Aluminum box "93 for a full frame… 96 for the aluminum box frameless… maybe that 93 is a misprint" [weights: src: 2026-06-03 transcript L16] vs site aluminum quarter frame "96" Width" [products: 2026-10-22]. Doghouse correction 2% [weights: src: CY note L36] vs "It's 3%… like 2%" [weights: src: transcript L16]. Live FF page claims "elliptical tubs that accommodate more cubic yards than traditional round bottoms" [products: src: /trailer-lines/full-frame-end-dump/, 2026-10-22] while the calculator gives round bottom the wider interior (102" vs 96") and treats "elliptical/flat-bottom (terms used interchangeably)" [weights: src: CY note L13-16].

20. **Weight difference, 24' aluminum quarter frame vs 23' steel quarter frame.** "it should be two, two, three thousand pound" [buyers: src: SW 2026-04-20 L313] vs quarter frames "weigh 10 400" with aluminum "lighter" by "90, some hundred pounds" [buyers: src: SW 2026-06-08 L1288–L1304]; [weights] records "Brian's two quarter-frame 'ribby' trailers 'weigh 10,400'" [src: Corrections Log.md L210] and no 24' AL QF weight anywhere.

21. **Michigan train.** Material: steel line extension (~$175k MSRP, 20/yr) [regional: src: 2026-08-17 Review Current Specs and Roadmap.md L27–L31] vs "Michigan trains (aluminum full-frame): decision pending" [regional/weights: src: 2026-09-21 … L42–L47]. Coras: "Coras DOES build trains" [positioning: src: memory coras-trailer-context.md | 2026-08-24] vs "no explicit 'Michigan Train' marketing … fit unverified" [positioning: src: Michigan Train Acquisition Screen.md L38, L134]. Dumping method: "never dump hooked up" (Tim, Pace) vs others have seen connected dumping [regional: src: 2026-08-24 …-transcript.md L18].

22. **Market position numbers.** "#5 nationally" (July data) [positioning: src: 2026-07-24 Allie _ Brian-transcript.md L699] vs "tied #4" / "MTM moved back ahead" [positioning/products: src: 2026-10-19 …-transcript.md L2009; note L95]. "~80–90% in core territories (e.g., Chicago area)" [positioning: src: filed 2026-09-11 MTM _ Tracey Road - Meeting.md L52] vs "Illinois 50%" YTD [positioning/products/regional: src: 2026-10-19 … L96]; transcript adds "Mississippi, 13%" absent from the note [regional: src: 2026-10-19 …-transcript.md L2049]. Mac pricing: "Mac hasn't been as aggressive … yeast still maintains a lower pricing" [positioning: src: 2026-08-31 …-transcript.md L159] vs "Mac is determined to not let us win … dropping their prices" [positioning: src: 2026-10-16 Marketing Managment-transcript.md L470].

23. **Discount ceilings (internal; dated series, not one number).** "all discounts … capped at 5% effective immediately — Previous dealer standard was 7%" [products/sales/programs: src: 2026-10-19 … L108-110] vs "up to 3% without approval; up to 5% with Brian's sign-off" [src: 2026-08-31 … L36] vs "stock trailers zero discount, build-to-order max 7%" [programs: src: Sales Weekly/2026-05-11 L54–55] vs "BTO 8% / stock 6% (fuel promo), BTO 3% / stock 1% (finance promo)" [sales: src: 2026-04-06 … L114-125] vs "steel stock no discounting, aluminum stock 1–3%" [programs: src: MJ Weekly/2026-05-11 … L47–48] vs Tracey Road "discounts to 5% floor when needed" [sales: src: 2026-09-11 … L91] vs Bob "Pricing for steel would be 7%" [sales: src: 2026-10-19 …-transcript.md L2681] vs "Dealer pricing unchanged during retail promotions" [sales: src: 2026-05-11 … L57] vs dealers in promos "very much a gray area … MJ's discretion" [programs: src: 2026-10-19 …-transcript.md L1309–1321].

24. **Roster names and titles.** Bryan Byers: "Sales Rep" [sales: src: CRITICAL_FACTS.md L38] vs "General Sales Manager" [sales: src: Bryan Byers.md L4]. "Brian: 29" in promo approvals and "Brian's territory" [sales: src: 2026-10-05 … L70; 2026-08-28 … L25-43] vs quoting reps "Bob, Bryan, Eduardo, Carl" [sales: src: 2026-03-30 HubSpot Quote Lists.md L1-7]. Ken Mecum: "Rentals & Used Inside Sales" [products: src: CRITICAL_FACTS.md L36] vs "Inside Sales Representative" [sales: src: Ken Mecum.md L4] vs "used-trailer manager" [programs: src: Brand/Quick Reference.md L37]. Dealer spelling "Tracey Road" [sales: src: Tracey Road Build Spec Sheet.md L11] vs "Tracy Road" [sales: src: 2026-09-11 … L20; 2026-10-19 … L62].

25. **Lead-response promise.** "2-hour outreach SLA on new leads" [sales: src: 2026-09-11 MTM _ Tracey Road - Meeting.md L120] vs confirmation-page line "a sales rep will reach out within one business day" [sales: src: Master Project Plan.md L261].

26. **"MTM does not publish prices" vs prices given.** "MTM does not publish prices (exception: aged lot clearance)" [sales: src: 2026-09-11 … L80] vs rep SMS "Our lowest tier trailers prices are in the 53-55k out the door price" [buyers: src: HubSpot thread 9975690789] vs used-inventory emails "(sale price + market strikethrough format)" [programs: src: Paid Media/Campaigns/Email/Code/README.md L52–53].

27. **Deposit-before-schedule rule vs practice.** "Orders require a deposit before being placed on the production schedule (eliminates phantom slots)" [sales: src: 2026-04-06 … L134] vs "Deposits not yet paid on many January slots; those can be bumped" and quarter frames "Everything in January … does not have deposits paid" [sales/products: src: 2026-10-19 … L40-45; transcript L245].

28. **Sidewall matrix.** Quarter-frame published walls "56"–62"" [weights: src: Geo Spec Cheat Sheet.md L31] vs live QF detail "56" to 100"" [products] vs 28' steel full frames "built at 56-inch sides; competition builds them at 60. Or it might be 62" and heights "don't start changing … till 32" [products/weights/regional: src: 2026-10-05 …-transcript.md L2086-2146]; "no single current sidewall matrix on record" [weights].

29. **Promo eligibility wording across promos.** Sept 2026 "valid on all trailers incl. stock and 4D (4D not marketed)" [programs: src: Sales Weekly/2026-08-19 L103–116] vs HubSpot reply "Only valid on New in stock or build to order end dump trailers and dump bodies." [buyers: src: HubSpot thread 9974631461 | ~2025-11-10] vs June 2026 "2027 build-to-order only" [programs/sales]. Dated; a writer must confirm which promo is live.

---

## 3. Internal only — never publish (consolidated)

Anything below appears under an "Internal only" heading in at least one file. Do not put it in any customer-facing deliverable, in any form.

**Profitability, cost, pricing**
- Aluminum cost of production ≈ 77% of revenue; steel "mid to upper 50s, 60%"; "not even profitable at MSRP" on aluminum; "steel right now is subsidizing aluminum"; "we're bleeding money"; the three options under discussion. [products; programs; sales; buyers]
- MTM "running $4,000-$5,000 above competitors on comparable quotes"; "3% price increase this year"; price gap vs East ($4–5k); "They want Hendrickson"; galvanized suspension upcharge puts MTM above Mac/East. [products; buyers; positioning]
- MJ: "they've got more staying power than we do. And we're not profitable"; go "under the radar" (exclude ads 30 mi around Alliance OH, 20 mi around East). [positioning]
- Aluminum pricing strategy (position below East/Mac initially); Mac's volume drives lower material cost. [programs]
- MTM Capital cost of capital 6–7%; promo adds ~2–3% to trailer cost; promo cost added to sale price for a dealer-channel customer. [sales; programs]
- Used trailer margins 4.3% vs 10% budgeted; dealers make $2,000–2,500 on a new trailer; used pricing "low-to-mid $40s"; trade-in bridge math. [programs; sales; buyers]
- Rental pricing formula ($1,000 + 2% MSRP), 6/12-month rates, aluminum rental target ~$2,400/mo, Mississippi fleet rates. [programs; regional]
- Michigan train economics (TAM, $175k MSRP, ~$280–400k investment, $250K beta, intentional loss); Texas frameless half-round economics (~$2.2M, break-even ~211 units, $55k MSRP, margins); elliptical runner savings ("50 to 100k"). [regional; products; weights]
- 4D "requires selling 2 trailers per deal to be financially viable"; gov-bid partner pricing (10% default, +3% hidden markup). [products; sales]

**Discounts and dealer pricing**
- Every discount cap and authority figure (5% cap effective 2026-10-19; prior 7% dealer standard; 3%/5% with Brian; BTO/stock caps by promo; "aggressive on aluminum … against Mac or East — bring it to me"); dealer list ~20% over cost ("don't quote me"); dealer MSRP structure in development; "I can give you a 50% discount … That just means I raise my price". [all seven]
- MSRP held in Midwest on stock; wide discount range elsewhere; 10% spread between competitors common; Hale denied dealership and now aggressive. [positioning; sales]

**Financing / credit / leasing partner**
- Credit tiers (650+/750+/600+ used; sub-650 admin review), 20%/10% deposits, Brian's exception authority (200 bps, deferrals), standard rate 13.99%→8.99% / promo tiers, 3.99% only 800+, origination fee $795 flip-flop, Sept promo approvals (51/2), October promo honored only if mailer is mentioned, lending-capacity/credit-line concerns, third-party lenders (First Citizens, Priority Capital, BMO), repossessions/eBix/GLBA, Sales–Capital trust breakdown. [programs; buyers; sales]
- Leasing partner Northland Capital, Michelle, authorization-letter-as-deposit, 1% kickback, buy-back at residual; used-equipment leasing via ELGA (20% down); "palana lease" decline. Never name partner or process. [programs; sales; buyers; positioning; CLAUDE.md rule 4]

**Uptime Club and warranty operations**
- Club pricing ($795/$495, $300+$495 split), 3-years-free promo value (~$2,385), loaner $500 deposit / $2,000 rental credit / 72-hr target, 1% points, perk vocabulary (advocate, 2-day approval, 15% off parts) — Club is public but paused: no new Club copy unless Allie revives it. [programs; positioning; products; buyers]
- Club economics (MTM Technologies books, deferral, Hail Trailer loaner payments); market reaction (reps/dealers not selling it; "warranty-focused messaging was the misstep"); advocate phone = Drake's cell; weekly digest to MRP + Engineering only. [programs]
- Warranty consumed ~80% of Drake's time; vendor issues (Hyva "never approved a warranty claim", Vanguard/Custom Hoist unresponsive); Acumatica WR/25.90; Mike Sulfaro and Greg Longardo not testimonial fits. [programs; sales]
- Ridewell 6K "cheater" axle: no warranty from Ridewell or MTM; "they will destroy them"; 7-yr compatibility unresolved. [products; weights; positioning; buyers]

**Quality and weight provenance**
- Q3 post-delivery issue tallies (72% of steel issues found post-delivery; liner upside down; loose axle bolts; cylinder; gate), rework counts, $700/trailer alignment complaints, $8,000 test equipment. [products; programs; buyers; sales]
- Marketing base weights are deliberately the lightest standard config, BOM-calculated not scale-weighed; short-FF weights "pencil whipped" pending Jim's corrections; calculator width and doghouse % are placeholders. [weights]
- AR450 supplier switch (Valast trial) not disclosed to customers; brand names kept on sheets with "OEM parts may change". [products; weights]
- Sims Gen 2 changes (~1,600 lb cut) are customer-specific, pending approval. [weights]

**Market data, competitors, customers**
- Polk/Hulk registration counts (MTM 278 YTD vs Mac 901; 6.47%; IL 50%, MA 23%, RI 71%, MS 13%; Coras 52; Brazos down 85%); territory opportunity counts (Midwest 3,500+ vs NE 400+). [positioning; products; regional; sales]
- "We reverse engineer east and Mac designs"; trade-in Mac/East units studied. [positioning]
- Brazos acquisition brief; Michigan Train build-vs-buy screen (E-Pak candidate); Coras off lists. [positioning; regional]
- Customer/deal specifics: 80-trailer Houston (PTS), Tracey Road ($40M Micron attribution), Yancy/Vulcan, Michigan dealer contingency, Syracuse 8/2 Clement split and "they hate Clement", H.I. Stone, LSJ flipped trailers, named credit situations, deposit disputes, rep performance rankings. [products; positioning; regional; buyers; sales]
- Data-center tracker (Brockovich sheet, tiers, contractor call lists, DOT#s), billboard terms ($900 + $600/mo), "zero tracked calls in 30 days"; 269 Michigan HubSpot contacts; Texas Asphalt launch volumes. [regional]
- Sales pace (Q3 >$9M; QTD $844,994, $761K behind pace), promo approvals by rep, lost-quote data 75% missing. [sales]
- Personnel: Drake wants sales path; Carl's thin territory; Michigan spend pulled; Texas rep paused; aluminum production "two a month"; kickback warning; direct mail is expensive/test. [sales; buyers; programs]
- Aluminum pipeline share (29 of 144 deals, $2.01M of $9.52M; 517 all-time). [products]

---

## 4. Pipeline / not current (consolidated)

Nothing below is sellable or quotable as a current product/program unless a file's current section says otherwise (see conflict #17).

**Product / engineering**
- 2027 platform: "No major new platform committed yet"; room for accessories and proliferations. [products]
- Triaxle quarter frame 26/28/30 ft (~2,000 lb lighter than FF triaxle; TX/KS/OK/MO/LA; 6–8 wk engineering; stock unit → Texas beta). [products; weights; regional; sales]
- Aluminum frameless 22 / 28 / 32 ft (28/32 "in progress", 22 bumped ahead); HD spec and farmer spec 39' (Q3 → Q4; 102" vs 96"); half-round aluminum frameless (shorter walls); 102"-wide aluminum under 34 ft; variable side heights (62" on 30-footers, 48" MO/OK); defined lighting packages (Peterson, 5–10, Q1–Q2 2027); 4" high-lift cylinder test. [products; weights; buyers; regional]
- Hybrid "Texas asphalt" family consolidation / "hybrid lightweight steel" rename; separate spec sheet. [products; weights; regional]
- Texas frameless half-round steel program (28–38 ft, $55k target, alpha end-2026, beta H1 2027) — proposal. [products; weights; regional]
- Southern "frameless short side" spec; Texas/Southern "low profile" spec; heavy-duty tub spec (9" top rail, double hinges, XL cylinder) pending MJ. [positioning; buyers; regional]
- Steel: 28 ft quad + mechanical suspension (status disputed, #17); 36 ft FF 60" sidewalls "parked"; 40 ft round-bottom no-suspension quad ("one phone call"); lighter floor without cross members (~50%); elliptical runner program (decision pending). [products; weights]
- Michigan train (lead + dolly + pup; steel vs aluminum unresolved; pups "building by Q3 next year"); Michigan-only inquiry form. [products; weights; regional; positioning]
- Belly dumps ("2027 project at earliest"; acquisition route), belt/live-bottom ("different animal"), side dumps west of the Mississippi, flatbed/step-deck, grapple hooks, 4D enclosed/Conestoga, 4D 80"-wide Lo Riser, power jack, wireless remote, rock guards. [products; positioning; buyers; regional]
- 6K auxiliary axle via Ridewell (needs a customer; install via Mike Austin). [products; weights; sales]
- Tip-over sensor accessory; electric-over-air lift-axle control; GVWR on VIN tags (80,000 GCWR; do not publish any GVWR claim until resolved). [products; regional; weights]
- 38-ft aluminum FF quad order (2 Nov + 2 Dec); 30-ft aluminum QF layout; Sims Gen 2. [weights]
- Dump bodies: deprioritized, leads not marketed. [products]

**Programs / commercial**
- Uptime Club restructure options ($300 Club + $495 loaner; points-only; ESA-like downtime product); Club roadmap (PM program, telematics, tiers, loaner fleet growth, guaranteed retail value). [programs]
- Warranty App (planning done 2026-10-02, nothing built); online transfer/registration form; public claim form EN/ES. [programs]
- Weight calculator "nearly ready to push to the website" (June); cubic-yard calculator is a private Drive/HubSpot LP module, not on site. [programs; weights]
- Q4 2026 promo rerun idea ("Christmas Came Early — Free Tarp or 3.99% APR", discuss Oct 29); dealers in retail promos (gray area); dealer MSRP/list structure (Q1 2027); rent-to-own for Mississippi (exploration). [programs; sales]
- PayNet soft pull (Q1 2027), LoanPro verbal applications, OFAC screening, MTM Capital threshold guide. [programs; sales]
- Rentals: 26-ft aluminum QF with liner for the South; fleet scaling in 2027; loaner fleet growth. [programs; products]
- Parts: online store paused; ~10-part Shopify email; dealer parts network/onboarding packet; merch store; white-label cylinders; SureCo tarp partner evaluation. [programs; products]
- Website custom-build photo library / dummy inventory pages; post-purchase automated flow; Messenger→HubSpot per rep page; dedicated 4D CallRail number; CSAT→HubSpot sync unconfirmed. [products; sales; buyers]
- 4D: 150 trailers by end-2027 stretch; Carl route trips; spec-sheet reprints; rental-company targeting. [sales]
- Sales org: Texas rep paused; Southeast junior rep proposal; light/air-decay test equipment before year-end. [sales]
- Price-match guarantee vs Mac & East = contingency only. [programs; positioning]

---

## 5. Gaps the base cannot answer

Writers hit these on the four core topics. Use the placeholder verbatim; never fill with industry knowledge.

**Steel vs aluminum**
- [NEEDS SME: What is the tare-weight difference, by length, between a steel and an aluminum MTM end dump of the same frame type and config (the frame table only gives frame deltas and may be frame-only), Jim / Nick Ballard]
- [NEEDS SME: What is the payload or cost-per-load benefit MTM will state publicly for aluminum vs steel, and from what figures (the "967 lbs lighter" line is REMOVED per Allie 2026-10-26; never use it), Allie / Brian Anderson]
- [NEEDS SME: Is an all-aluminum (aluminum chassis) quarter frame offered or is the aluminum quarter frame always an aluminum tub on a steel quarter frame, Nick Ballard]
- [NEEDS SME: What does the aluminum maintenance guide require (and does non-compliance void the 7-year warranty) so copy can say it accurately, Drake Stevens]
- [NEEDS SME: Is polished aluminum offered, and is there an approved answer to sun-glare on air lines/hoses, Brian Anderson]
- [NEEDS SME: Do dump bodies carry the 5-year warranty shown on the live page or the 7-year Uptime Protection, and does 4D's 2-year term ever get described alongside "every 2027 MTM trailer" copy, Allie]

**Weights / payload**
- [NEEDS SME: Jim's finalized 26/28/30-ft short full-frame weights and the corrected spec sheet, Jim]
- [NEEDS SME: Which 28' aluminum full-frame weight is the base (10,750 vs 14,460) and what AR/SP/SL/50K/70K mean on Weight Reference rows, Jim / Nick Ballard]
- [NEEDS SME: Are the AL-vs-steel frame-table rows frame-only or complete trailers, Jim]
- [NEEDS SME: A weighed tare for the 24' aluminum quarter frame vs the 23' steel quarter frame (reps' first question; "2,000–3,000" vs "90-some hundred"), Nick Ballard]
- [NEEDS SME: Is any published weight a scale weight; may copy state "base weight" with the lightest-config caveat, and in what words, Allie / Jim]
- [NEEDS SME: What GVWR/axle ratings may be stated publicly while the VIN-tag research (80,000 GCWR vs competitors' higher stamps) is open, Jim]
- [NEEDS SME: Where does the 12,500 lb / 25T Texas Asphalt Spec figure come from and may it be reused, Nick Ballard / Allie]
- [NEEDS SME: Approved cubic-yard capacities per line (the site capacity page gives 22.8–68.7 cy; calculator constants are placeholders; 96.4 cy for 45'/100" scrap is the only confirmed figure), Jim]
- [NEEDS SME: Tarp, liner and option weights to quote (tarp "200–300 lbs per Granite State" is the only figure), Nick Ballard]

**Frame types**
- [NEEDS SME: The approved plain-language difference between full frame, quarter frame and frameless (stability, weight, dump angle, site acceptance) and whether frameless may be described as less stable, Brian Anderson / Nick Ballard]
- [NEEDS SME: Which steel full-frame length and wall range is public (26'–36' / 23'–45' / 26-28-30 short + HD), and which quarter-frame/frameless ranges, Nick Ballard / Brian Anderson]
- [NEEDS SME: Is the aluminum quarter frame sold at 30', and is 102" width available on any aluminum box under 36', Nick Ballard]
- [NEEDS SME: Is the half-round tub offered on steel full frames (detail page says yes, index says flat-bottom only), Nick Ballard]
- [NEEDS SME: Is the hybrid steel-tub-on-aluminum-frame a catalog line or quote-only, and what is its public name, Brian Anderson / Allie]
- [NEEDS SME: Current status of 28/32/22-ft aluminum frameless, 28-ft quad mechanical suspension, 40-ft spread-axle scrap — sellable or roadmap, Nick Ballard]
- [NEEDS SME: May the Indiana/Ohio scrapyard "full frames only" and quarry "no frameless" reports be stated publicly as trends, Allie]

**Aggregate hauling (quarries, asphalt, data-center dirt)**
- [NEEDS SME: Which of the state law statements (NY steerable lift axles, Georgia lift axles not recognized, Florida inner/outer bridge, Texas bridge law, 18" underride grandfathering, Illinois 59,900 history) may appear publicly and from what citable source, engineering / legal]
- [NEEDS SME: Is there a written "what can my truck legally pull" guidance or wheelbase-matching rule reps use that copy can reference, Brian Anderson]
- [NEEDS SME: The recommended MTM spec for quarry/aggregate work vs asphalt vs data-center dirt (liner, tarp, tub shape, axle count) by region, Brian Anderson]
- [NEEDS SME: Is the "elliptical tubs accommodate more cubic yards than traditional round bottoms" site claim correct given calculator geometry, Jim]
- [NEEDS SME: Does the Asphalt & Paving line (insulated tub, asphalt rear, 18" overhang) ship as a standard line today, and what lengths, Nick Ballard]
- [NEEDS SME: Whether northern sites keep hauling frozen dirt in winter (open question) before any seasonality claim, Brian Anderson]
- [NEEDS SME: Rental rate card and used-pricing page that copy may cite (none sourced), Ken Mecum]

---

## 6. How to use (writers and critics)

1. Open the file for your topic first; search the other six for the same noun before writing a number — most facts appear in two or three files with different dates.
2. Every claim you lift keeps its `[src: …]` tag; copy the tag, do not paraphrase it.
3. Prefer the newest dated tag; if a newer live-site value and an older vault value differ, that is conflict #5 territory — placeholder, don't pick.
4. If the fact appears in §2 of this README, write `[NEEDS SME: <the conflict, both numbers>, <who>]` in the draft and move on.
5. If the fact appears in §3, it does not go in a deliverable in any form, including "industry sources say."
6. If the fact appears in §4, it may be described only as a plan, with its date, never as available.
7. Live mtmtrailers.com figures came from one fetch on 2026-10-22 ([products]); three other files could not reach the site that day — treat site numbers as unverified until the next pull.
8. Transcript quotes ([buyers], [sales], [regional]) are rep speech, not policy; attribute as "reps report" and never by name.
9. Warranty: say Uptime Protection, 7 years on 2027 models only (never "2027+" or "evergreen"; nothing about 2028), 3 years at 100% then prorates; never Club perks, never "ESA," never "when it breaks."
10. Critics: an objection that cites a number not in these files is itself a defect; cite the file and line you are checking against, and flag any new conflict you find for the next README refresh.