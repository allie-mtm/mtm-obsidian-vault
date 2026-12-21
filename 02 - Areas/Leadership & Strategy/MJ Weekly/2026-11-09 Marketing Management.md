---
type: meeting
status: raw
created: 2026-11-04
attendees:
project:
area:
tags: [promotions, dealers, hubspot, pricing, warranty, website, domains, geo, aeo, measurement, demand-harvesting, partner, speed-dating, spec-sheets, aluminum, engineering, sales-enablement]
---

## Dealer Communication for Marketing Promos
- when a promotion is announced to the sales team (a week before launch), marketing provides a communication reps can send to applicable dealers (e.g. Tracey Road)
- **Purpose:**
	- Gives dealers a heads-up that the promo is being marketed
	- Equips them with the value of the promo so they can offer it
		- MTM Capital promo → MJ provides the cost
		- Free upgrade example → if it has a $2K internal value, dealer can offer the free upgrade at the additional $2K
- **Discuss:**
	- **Sales team's part (HubSpot):** to know which dealers are "applicable," reps need to mark the **dealer property/tag** on every dealer record and fill in all the required info on those records 
		- confirm what the required fields are and that they're actually being completed
			- Mailing Address?
				- Sales team is not entering addreses into hubspot 
		- I use these for exclusions
- **Template (Christmas Comes Early):** [Dealer Promo Notice (Drive)](https://drive.google.com/file/d/15lOXjhYUzDrWeHmYIbh4LTATneOlTur7/view)
	- Open: dealer value of the 3.99% MTM Capital rate; how the $3,000 tarp value is credited to dealers
		- Extensions? 
- Have Bob send me the warranty list
	- Set Up a custom property for Dealer Customers
		- Sales is responsible to maintain dealer customer status
	- 
- **Outcome (11/9 meeting):**
	- **No flyer or dealer template.** MJ meant the opposite: **dealers' customers should NOT get our promos** (it creates noise and dealer friction; it already happened once when a dealer's customer saw a promo and wanted it)
	- **Not territory-based:** exclude people who **bought from a dealer**. We only know who they are from the **warranty card** dealers submit (goes to Drake)
	- **Fix:** create a **"Dealer Customer" checkbox property** in HubSpot; checked = excluded from promotional emails. **Bob/sales own keeping it current** from warranty cards (MJ: then it's on them, not marketing)
	- Dealers themselves also stay excluded (existing dealer property + the Breeze dealer-enrichment automation, which errs toward non-dealer)
	- If a dealer customer asks about a promo, the dealer quotes the price without it, or the price with the promo item added (MJ provides the promo's cost)
	- Co-marketing with dealers = separate topic; no manufacturer promos for dealers right now (not enough margin in the relationship)
	- **Next:** build the property + promo-email exclusion, tell Bob (on the desk)

## Promo
 - Prices either go up Dec 1st
	 - Maybe half now half later
 - 
- **Outcome (11/9 meeting):**
	- MJ will **not run the holiday promo without a price increase**; leaning **raise prices Dec 1 + run the promo** (option for Brian: no promo and no discounts)
	- Likely **~2% base raise now**, component-level adjustments in **January**
	- **2028 model year starts in February** (reps can pick 2028 in the quote dropdown → helps the increase)
	- Brian back Thursday; **decision next week**. MJ: I can **reliably count on the promo**, so design can proceed (lower priority until then)
	- **Sales announcement Mon 11/23**: MJ will present with charts (steel, aluminum, supplier increases, margin). Idea: give reps one last week to quote at current prices
	- MJ pushing Brian on discount limits (recent 5% discounts to Brizer and White River Hauling); over the limit = show the competitor quote

## Warranty
- 2028 models are not for 7 year warranty
	- only 2027 models get the 7 warranty
- **Outcome (11/9 meeting):**
	- 2028 model year in February **shortens the 2027 7-year-warranty window** (less exposure). The 7-year warranty stays a 2027-model offer
	- **To do:** check every website/marketing mention says **"2027 model"** so it doesn't read as open-ended (no need to announce an end)

## mtmbuilt.com Domain: What Should Visitors See?
- Daniel asked if the current experience when someone goes to mtmbuilt.com is intended (screenshots in his email)
- ![[Pasted image 20261109070710.png]]
- **Outcome (11/9 meeting):**
	- **Fixed in the meeting:** mtmbuilt.com is a Squarespace domain that forwards to mtmtrailers.com; the https version had no SSL certificate (Squarespace generic cert). Cleaned up DNS / deleted the Squarespace defaults so it redirects properly; SSL propagating
	- Credit to Daniel for flagging it. People do visit mtmbuilt.com (we use it as a hashtag and in intros)

## AEO/GEO Factbase — Source Inventory (pulled / not yet / add)
**Pulled — compiled into a sheet/file in the Drive folder**
- **Google Ads search terms** — all-time export 10/29, 61,310 rows; "AEO Harvest Analysis" tab built. In folder.
- **Google Search Console** — lifetime non-branded query history pulled 10/30 (sheet "mtmtrailers.com-Performance-on-Search-2026-10-30"). Data only goes back to Feb 2026. Confirm it's filed in the folder.
- **Facebook comments** — scraped back to ~2024 (extension + Claude, ~45 min run); MTM_Facebook_Comments sheet. In folder. Fed the first HubSpot AEO prompts.
- **Dialpad full transcripts** — landed 11/5: 12 weekly .md exports, 8/14 → 11/4/2026, plus manifest. In folder. This closes the 11/3 "ask Dan" item for the recent window.
- **Website FAQs** — "Website FAQs Pages & Proposed Q&A" sheet (our own pages + proposed Q&A). In folder.

**Needs to pull — looked at or identified, but not compiled into a sheet yet**
- **HubSpot form `message` field** — 1,074 buyer-written inquiries, reviewed 10/30 for themes only. Richest written source; still lives in CRM. Export to a sheet (themes/questions, no PII).
- **HubSpot call transcripts + AI summaries** — 376 HubSpot-dialed calls, reviewed 10/30. Mixed quality. Not exported.
- **HubSpot SMS** — 93 threads; thin. Not exported.
- **HubSpot AEO prompt bank** — 30 auto-generated prompts; 25 slots live since 10/30, first baseline ~11/6. Can't export via API; copy the prompts + readings into a sheet by hand.
- **Reddit / other AI platforms / general web** — Allie's research pass for the FAQ worksheet (10/29). Done as research, never filed as a raw dataset. Needs a systematic pull (r/Truckers, TheTruckersReport).
- **Perrill April audit** — partial prompt list only; what we have should be logged in a sheet as corroboration.
- **GA4 site-search queries** — site-search tracking not live. **GA4 AI-referral traffic** — needs a custom channel group (chatgpt.com, perplexity.ai, gemini, Copilot shows up as Bing referral).
- **CallRail** — recordings only, transcripts off ($110/mo after trial). **Question:** now that Dialpad transcripts are in, does Dialpad cover the website tracking-number calls, or is CallRail still the only voice on marketing-driven inbound? If Dialpad covers it, the CallRail trial is moot.
- **Configurator export** (IT / Daniel) — requested, not landed.
- **Instagram comments + FB/IG DMs** — Meta inbox not swept; FB pull was post comments only.
- **HubSpot logged email** (6,965 inbound) — deliberately skipped; bottom-of-funnel, mine later for objections only.
- **Google autocomplete + People Also Ask**, **competitor FAQ/comparison pages** (Mac, East), **AI engines as candidate generators**, **GSC "AI features" search-appearance view** — all still manual / not done.

**New sources to add 
- **Bing Webmaster Tools → AI Performance report** — free, public preview since Feb 2026; shows Copilot + Bing AI citations by grounding query and cited page. The only first-party AI query data any platform hands site owners. Setup: verify site, import from GSC, ~24 hrs. No ChatGPT/Perplexity coverage. **Easy yes.**
- **Microsoft Ads search terms report** — we run Bing paid with Merve; same shape as the Google Ads pull, never exported. Ask Merve.
- **GA4 custom channel group for AI referrals** — the outcome metric. Caveat: Google stopped passing the AI Overviews parameter in May 2026, so AIO clicks undercount.
- **Google Business Profile Q&A + reviews** — Kewanee listing questions and reviews in buyers' words; also competitor GBP reviews for pain points.
- **YouTube / TikTok / Reels comments** — MTM's channels plus competitor and industry videos; the vertical-video audience we don't see in ad data.
- **TheTruckersReport forum** — real end-dump buyer threads surfaced (used end dump inspection, hopper vs. end dump, aluminum vs. steel, low sidewalls). TractorByNet is mostly bumper-pull, off-target. r/Truckers still worth a pass.
- **Rep + service interviews** — Brian, Bob, Carl, Eduardo, Ken (rentals/used), Drake (parts/service), Jill (4D): "what do you get asked most, where do calls stall." Every AEO playbook calls sales-call objections the highest-value comparison prompts.
- **Marketplace listing inquiries** — TruckPaper / Commercial Truck Trader messages. Where do those land today? If reps' inboxes, they're untapped.
- **Cloudflare bot analytics / server logs** — which AI crawlers actually hit us and which pages; also proves whether the robots.txt / bot-protection fix worked.
- **Modeled prompt-volume tools** (Semrush Prompt Research, AlsoAsked for PAA trees) — directional only, paid; AI logs aren't public so volumes are inferred. Not a priority while we have real demand data.
- **Spanish-language queries** — showing up in form messages; worth its own bucket.


## AEO/GEO Partners to Research — 
Budget? 
**Speed-dating six 
- **[DEJAN AI (Dan Petrovic)](https://dejan.ai)** — Pure research shop: ~3 years studying how LLMs store and surface brands, publishes its own AI-rank and citation-mining tools and open models; SEO-first stance (if you don't rank, AI won't cite you). Still our technical + measurement lead. Clear the paid-placement disclosure flag on the call.
- **[iPullRank (Mike King)](https://ipullrank.com)** — Author of "Relevance Engineering" and the public AI Search Manual (query fan-out, embeddings, retrieval); still the most-cited technical voice in 2026 talks. Cutting edge, but $50K+ minimum.
- **[Seer Interactive](https://www.seerinteractive.com)** — Measurement-first: built SeerSonar (an AI-search volatility tracker, the "MozCast for AI"), ran a 231K-response study across 7 AI platforms, and publishes skeptical takes on AI-visibility KPIs. Strongest fit for our scoreboard question. No PR arm.
- **[Graphite](https://graphite.io)** — Growth agency that brands its work AEO; programmatic content + AI-visibility monitoring, with big SaaS logos (Notion, Rippling, Upwork). Legit, but SaaS-skewed and no independent results found. Ask for a non-SaaS case.
	- At capacity, not looking for new customers
- **[Fractl (Kelsey Libert)](https://www.frac.tl)** — Data-driven digital PR now pitched as earned-media-for-AI-citations, with in-house AI agents; industry data backs the thesis (earned media is a top LLM citation source). No published AI-citation case studies yet. Ask for one.
- **[Stratabeat](https://stratabeat.com)** — Productized B2B GEO/SEO agency; claims 478% AI-engine traffic lift and a client reaching #1 most-cited in 90 days, but the "best GEO agency" ranking that puts it first is its own blog. Keeps its role as the all-in-one benchmark, not a leader.

**Backups — verified, worth keeping on the list**
- **[Walker Sands](https://www.walkersands.com)** — More cutting-edge than its #11 rank suggested: released a B2B AI Search Visibility Benchmark (Apr 2026, 45M keywords / 828 companies), an AI Domain Impact Index tying PR to AI visibility, and is hiring SEO+GEO leads. Enterprise B2B-tech skew. **Discuss:** swap in for Fractl as the PR seat?
- **[Momentic](https://momenticmarketing.com)** — SEO consultancy with a technical bent: public MCP server, AI-agent skills for GEO/AEO, and a prompt-target framework; launched "Atlas" Aug 2026 (what it does is unclear). Measurement add-on only; confirm Atlas on the call.
- **[Algorythmic (Lily Ray)](https://lilyray.nyc)** — Launched spring 2026 as a solo SEO + AI-search audit practice while she stays VP at Amsive; top E-E-A-T voice. One-time technical audit, limited capacity.
- **[Siege Media](https://www.siegemedia.com)** — Pivoted to GEO: Mentimeter case (250K ChatGPT visits), SEO/GEO team leads, $5K+/project. Also sells Reddit marketing, so ask how they do it (Discovered Labs failed our gate on Reddit seeding).

- Same technical question set for everyone → [[2026-11-06 GEO Partner Speed-Dating Question Bank]]
- **Outcome (11/9 meeting):**
	- No budget cutoff before calls: **get quotes from everyone, then filter**. Scheduling speed-dating calls this week
	- ChatGPT brand visibility read **8.666** last week in the measurement tool (still assessing the tool)

## Warranty App
- First build live
- need to walk through a few claims with drake

## 4D 
- Email Blast
	- Going through file cabinets to add addresses is not going to be time efficient
		- Invoices do not have emails on them 
	- Brian should have some log book that Jill says has emails
- 50 midwest rental prospects
	- Set up Email sequence and enrolled the list 
	- Initial 10 only 1 has opened
- **Outcome (11/9 meeting):**
	- Jill says **Brian has a dealer/registration log book with emails**; I'll check with Brian (or Carl) and photograph pages to confirm they're in HubSpot (file cabinets would take a week)
	- Carl's manual outreach: 1 open, so I set up an **automated HubSpot sequence**. Carl keeps flip-flopping between end dumps and 4D; prioritization is Brian's call
	- MJ meets Brian **Thursday (4D)**; expects **Carl back to full-time end dumps** and 4D needing a dedicated salesperson. Alternative: **paid social/search that goes to Jill**
	- MJ will likely **scale back Q1 production** either way. I keep going as-is until told otherwise

## Temp Spec Sheets for Designed-but-Unbuilt Trailers
- New system: engineering TOP LEVEL drawings → clean one-page branded spec sheet, reviewed by Joel, then released to Sales
- Gives reps literature on trailers engineering has already designed but we haven't built yet (no part numbers, no weight until a unit is weighed, no photos - uses engineer drawings)
- Pilots: 30' AL Full Frame + 39' AL Frameless, approved by Joel (11/4) and Bob (11/6)
- Examples: [[_Attachments/MTM 30ft Aluminum Full Frame End Dump - Spec Sheet DRAFT.pdf|30' AL Full Frame]] · [[_Attachments/MTM 39ft Aluminum Frameless End Dump - Spec Sheet DRAFT.pdf|39' AL Frameless]] · [Drive folder](https://drive.google.com/drive/folders/1qkG1F5cW845YdW7oSQVqsbPv-lT98JED)


## HubSpot Lead Status Cleanup
- **Problem:** reps make contact but forget to move Lead Status to Connected — makes our lead/SQL numbers look worse than reality
- **Backlog sweep:** Claude checked blank / New / Attempting / Unable contacts for proof of contact
	- Evidence used: rep notes (visits, conversations), email replies, logged/Dialpad calls, 2+ quotes close together (blind quotes alone don't count)
	- [Review sheet](https://docs.google.com/spreadsheets/d/1BXBPIzwYLSASNRDk8SsAbYGeUDuGvUawWy2FhzZKcsI)
	- I review + approve → Claude applies only approved rows and logs every change
	- Lenders, vendors, shippers, staff excluded
- **Ongoing:** monthly check

## Next: SQL Projection (make QTD actually work)
- **Why:** QTD/MTD SQLs always read worse than reality — SQLs lag, and HubSpot back-dates each one to the lead's *original* date, so a live quarter keeps growing later. MJ wants a **projected** SQL number so we can compare quarters apples-to-apples in-flight (target **+30% YoY**).
- **The fix — a maturation (aging) curve:** from history, learn what % of a month's eventual SQLs have shown up by +1 / +2 / +3 months, then project the live quarter → show **Actual → Projected (±range)**. Data-derived version of MJ's "+10–15%" instinct.
- **Order of operations (data quality FIRST — can't build a curve on bad data):**
	1. **Clean up lead statuses** — run the missed-Connected sweep (above) and flip the genuine misses, so the SQL base is actually complete
	2. **Capture the true "became-SQL" date, two buckets:**
		- Normally-flipped → use HubSpot's real status-change timestamp
		- Cleanup-flipped → flip date is artificial (= the day I fix it), so anchor to the **closest qualifying activity** (first email reply / connected call / rep note)
		- *Design point:* the cleanup "apply" step tags each corrected contact, so the timing step knows which bucket it's in and doesn't trust the fake flip date
	3. **Then** build the curve + projection on cleaned, correctly-timed cohorts — and back-test it against a known finished quarter before trusting it
- **Related dashboard asks from MJ (10/29), separate builds:** organic-traffic *engagement* metric (visits over an engagement threshold, any source) + CallRail calls as a signal on the tracker
- **Outcome (11/9 meeting):**
	- Told MJ I'm doing a **final manual audit** of the last ~2 years of lead statuses first; conversion timing will use the real activity date, not the date I flip it
	- **About halfway through the sheet**; finish in the next few days → **reliable SQL metric update next week** (may need a quick review of the method with MJ)

## TAS Full-Frame Order (MJ update, 11/9)
- The last **20 full-frame trailers are at risk**: TAS bought trucks too heavy for them (TAS has Facebook ads out for lighter day cabs)
- The 20% sign-off (~$300K order) was due last Friday, still unsigned. Mark's email implied the $1K/trailer fuel discount only applied to the final quarter-frames; MJ confirmed the full frames are coming with the discount
- If it falls through: build **stock trailers for spring** at full retail (better margin than this deal) and it eases the aggressive production schedule

## Granola Recap
**Granola ID:** not_g61bnlvfburzrc  
**Recorded:** 2026-11-09  
**Attendees:** MJ Leman  
**Transcript:** [[_Granola Inbox/Transcripts/2026-11-09 Marketing Management-transcript.md]]  
**Granola link:** https://notes.granola.ai/d/c39f9336-6c7b-49cf-9cde-801abbbcd167

# TAS Full Frame Trailer Order Risk

- 20 full frame trailers at risk: TAS bought trucks that are too heavy for the trailers
  - TAS has Facebook ads out looking for lighter day cabs, suggesting the issue is real
  - Final 20% sign-off (\~$300K) was due last Friday; still unsigned as of today
  - Mark sent a sketchy email implying the fuel discount applies to the quarter-frame trailers only, as if full frames don’t exist
  - Replied confirming full frames are coming, with $1K discount per trailer
- Outcome if order falls through: pivot to building stock trailers for spring retail
  - Margins on TAS order were thin (triaxial full frame, heavily discounted)
  - Stock trailers at full retail in spring would be better margin
  - Also provides cover to ease the aggressive production schedule

# Price Increase and Holiday Promo

- All suppliers have raised prices; margins compressed to the point of losing money
- Plan: raise prices December 1 (vs. January) and pair with a holiday promo
  - Two options to present to Brian: no promo with no discounts, or raise prices and run the promo
  - Preference is to raise prices and do the promo
- Brian is out until Thursday; decision expected next week
  - Base price raise (\~2%) to go first; component-level adjustments to follow in January
  - 2028 model year to launch in February (aligns with competitors like Tempe)
- Sales team announcement planned for the Monday meeting (November 23)
  - Will present with charts: steel prices, aluminum prices, supplier increases, margin compression
  - Framing: “we’ve held on as long as possible; this is necessary for a viable company”
- Competitors likely need to raise prices too; expectation is broad industry acceptance by spring

# Dealer Channel and HubSpot Segmentation

- Promo should not reach dealer customers: creates noise and dealer relationship friction
  - Already happened once: a customer saw a promo, wanted it, caused unnecessary conflict
- Solution: create a “dealer customer” property in HubSpot
  - If box is checked, contact is excluded from promotional emails
  - Responsibility falls on Bob (and dealers) to maintain the list via warranty card submissions
  - Warranty cards go to Drake; Bob to provide the exclusion list
- Dealer enrichment automation already running via HubSpot Breeze
  - Flags potential dealers based on email domain and contact data
  - Errs on the side of caution (non-dealer); considered accurate enough for now
- Dealer channel still unproven: only 7-8 resellers total, co-marketing not yet funded
  - No exclusive dealer agreements; no committed volume
  - Experimenting and validating, but not yet a proven sales channel

# Carl / 4D Sales Effort and Q1 Planning

- Carl’s outreach results weak: only one email opened from last week’s manual sends
  - Set up an automated HubSpot sequence to replace manual sends
  - Carl flip-flops between end dumps and 4D focus; Brian is the decision-maker on prioritization
- Brian meeting Thursday: expectation is Carl reverts to full-time end dumps, 4D needs a dedicated salesperson
  - Sales team accustomed to inbound leads; outbound prospecting is a harder model
  - If no dedicated sales hire, alternative is paid social/search driving leads to Jill
- Q1 production likely to scale back regardless of outcome

# [mtmbuilt.com](http://mtmbuilt.com) SSL Fix and SQL Metric Update

- [mtmbuilt.com](http://mtmbuilt.com) had an SSL certificate issue: Squarespace was not issuing a cert for the domain
  - Fix: clean up DNS, delete Squarespace defaults, ensure proper redirect to [mtmtrailers.com](http://mtmtrailers.com)
  - Appears resolved during the meeting; propagation in progress
- SQL metric audit underway: manually reviewing last two years of contact/lead status
  - Goal: accurate baseline before updating the SQL projection tracker
  - Conversion timestamps will reflect actual activity, not audit date
  - Roughly halfway through; reliable metric expected by next week
- GEO (Generative Engine Optimization) outreach list ready; speed-dating calls to be scheduled this week
- Brand visibility in ChatGPT measured at 8.666 last week; still assessing measurement tool quality
- Spec sheet workflow built with Joel: agent reads engineering specs, drafts flyer, Joel and Allie review before sending to sales team

# Next Steps

- **Confirm promo design can proceed**

  Price increase decision pending Brian's return Thursday; promo is likely a go, but finalize next week.
- **Create "dealer customer" property in HubSpot and notify Bob**

  Bob to maintain the list from warranty card submissions; exclusion from promos is then his responsibility.
- **Audit warranty language on website and marketing materials**

  Confirm every reference specifies "2027 model" so the 7-year warranty is not read as open-ended.
- **Complete SQL audit and deliver reliable metric update**

  Finish reviewing the contact sheet and implement corrected conversion logic; target: next week.
- **Schedule GEO partner speed-dating calls**

  Work through the list this week; get quotes from all before filtering by budget threshold.

---

Chat with meeting transcript: [https://notes.granola.ai/t/bc62680e-1441-4f99-b70a-8a00edc5f867](https://notes.granola.ai/t/bc62680e-1441-4f99-b70a-8a00edc5f867)
