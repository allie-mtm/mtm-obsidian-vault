---
type: project
status: active
created: 2026-10-29
project: 2027 Strategic Planning
area: "[[02 - Areas/Leadership & Strategy]]"
tags: [geo, aeo, measurement, ai-visibility, website, demand-harvesting]
related:
  - "[[2026-10-22 Q4 Progress — Website, GEO & AI Content Engine]]"
  - "[[2026-10-20 GA4, CRO & GEO — Master Project Plan]]"
  - "[[Perrill AI Visibility (Apr 2026) - text]]"
---

# AEO/GEO Measurement — Deep Dive

**One line:** How we measure whether MTM is winning in AI answers, built on a prompt list *harvested from the demand we can already see* — Google Ads, Search Console, GA4, CallRail, social, HubSpot — instead of a list an agency guesses at or one we invent to make ourselves look good.

This note does two things: (1) designs the measurement tool itself, and (2) maps every platform we already run as a demand-harvesting source, grounded in a real analysis of the 61,310-row Google Ads search-terms export pulled 2026-10-29.

> Nothing here authorizes a build. This is the design and the evidence to decide with MJ. Decision items are at the bottom.

---

## 1. The system is two layers, not one

People collapse "AI visibility tracker" into one thing. It's two, and keeping them separate is what makes it defensible:

- **Layer A — Demand harvesting.** Build and maintain the *prompt list*: ~50 real buyer questions, pulled from what buyers actually search, ask reps, and type into forms — weighted by how much real demand sits behind each. This is where all our platforms come in.
- **Layer B — Measurement.** Run that locked list through the AI engines every quarter, record whether MTM is cited, who's cited instead, and how we're described. This is the scoreboard.

Layer A is the hard part and the honest part. Anyone can run prompts through ChatGPT; the value is that **our** prompts mirror **our** buyers, and that we can prove where each one came from.

### The translation that connects them
Our platforms give us **keywords** — `aluminum end dump weight`, `end dump trailers for sale near me`. AI engines are asked **questions** — "How much does an aluminum end dump trailer weigh?", "Where can I buy an end dump trailer near me?" Layer A's real job is clustering thousands of raw keywords into ~50 canonical **questions**, each tagged and weighted. That's the bridge.

---

## 2. Harvest sources — every platform we already run

Each of these is already in the building; most need only an export, not a new tool.

| Source | What it uniquely gives | How we pull it | Status |
|---|---|---|---|
| **Google Ads search terms** | Real queries + which ones *convert*. Commercial-intent language, at scale. | Monthly export (just did one: 61k rows) | ✅ Have it today |
| **Google Search Console** | *Organic* queries where MTM impresses/ranks + position. Shows the gap: high-impression, low-position questions = exactly where we're invisible. | GSC export (done) / API | ✅ Access confirmed; lifetime pulled 2026-10-30 |
| **GA4** | On-site: site-search box queries (what visitors type *into our site*), top landing pages, what content holds attention. Later: AI-referral traffic (sessions from chatgpt.com, perplexity.ai, gemini). | GA4 explore / API | 🟡 Site-search tracking + key events not live yet |
| **CallRail** | What callers *say* — the least-filtered buyer voice we own. ~123 calls/week. | **Recordings yes, transcripts NO** (see below) | 🟠 Transcription off; needs trial or DIY |
| **Facebook / Instagram comments & DMs** | Questions and objections in buyers' own words; competitor name-drops; price pushback. | Manual pull + Meta inbox; periodic sweep | 🟡 Manual for now |
| **HubSpot form messages + conversations** | Buyers' questions in their own words — the `message` field on form fills (1,074) is the richest, already sentence-form. | CRM query (`message`), conversations (SMS) | ✅ Pulled 2026-10-30; form messages are the trove |
| **Configurator export** | Which options people actually configure = demand for specific specs. | IT (Daniel) recurring export | 🟡 Request sent, not landed |
| **Reddit / trucker forums** | r/Truckers, TheTruckersReport — unfiltered pain points and phrasing we'd never see in ad data. | Light manual / search | 🟡 Manual |
| **Autocomplete + People Also Ask** | Question-shaped phrasing Google itself suggests — free demand signal. | Manual / light scrape | 🟡 Manual |
| **Competitor FAQ / comparison pages** | Gaps — questions competitors answer and we don't. | Manual review | 🟡 Manual |
| **AI engines themselves** | Ask ChatGPT/Perplexity "what do buyers ask about end dumps" to surface *candidate* questions — then validate against the real demand above, never ship un-validated. | Part of Layer B runs | 🟡 With the tool |

**The point:** Ads + GSC + HubSpot carry real weight and are already usable today; CallRail carries real weight but needs transcription turned on first (below). The rest sharpen phrasing. We are not short on demand data — we've barely looked at what we have.

### CallRail — what's actually there (checked 2026-10-30)
Logged in and looked. The account takes ~123 calls/week with clean *source* attribution (Google Organic, Bing Organic, Paid Search, Direct), downloadable MP3 recordings, and call metadata (duration, first-time vs. repeat, talk ratio). But the thing we most want — the **words callers use** — is **not text yet**:
- **Transcripts/AI summaries are OFF.** They're CallRail's "Premium Conversation Intelligence" add-on: 14-day free trial, then **$110/mo**. Its own pitch is "spot common questions and trending topics across all calls" — i.e. the harvest, pre-built — but it's behind the paywall.
- **Keyword-per-call is blank** and will stay that way — Google stopped passing per-click keyword data to call trackers years ago. Not a setup gap.
- **Tags aren't used**, so no ready-made topic breakdown.

Two ways to get the caller questions into the harvest: **(A)** run the free CI trial and mine the auto "commonly asked" view during the window (zero cost, richest, decide on $110/mo after); **(B)** pull recordings via the CallRail API and run cheap speech-to-text (~$0.006/min) on a sample — MTM-owned, pennies, more wiring. Pitching the trial to MJ is in [[2026-11-03 Marketing Management]].

Also noted: CallRail's **GA4 integration shows Pending** (the call→GA4 event link conversion tracking needs), and a live alert that Website-pool numbers are "swapping too fast," so some web calls may be mis-attributed right now.

### Google Search Console — what's there (checked 2026-10-30)
Access confirmed (domain property `sc-domain:mtmtrailers.com`). Pulled the full non-branded query history to a Drive sheet: **"mtmtrailers.com-Performance-on-Search-2026-10-30"** (1,000 queries + Pages/Countries/Devices tabs).

The organic picture is the exact mirror of the paid data, and it's the clearest statement of the gap yet:
- **Branded vs. non-branded split:** organic top queries are almost all branded navigation ("mtm trailers," etc.). Filter those out and **non-branded = 374K impressions but only 5.26K clicks, 1.4% CTR, average position 9.6** over the property's lifetime (data starts Feb 21, 2026 — ~8 months). We are *seen* for category questions constantly and almost never *clicked*, because we sit at the bottom of page one / page two.
- **Head terms we lose:** `end dump trailer` (9,481 impr, 0.40% CTR, pos 7.2), `end dump` (5,109 impr, 0.12%, pos 5.5), `end dump trailers` (pos 13), `frameless end dump trailer` (pos 4.4), `semi dump trailer`, `dump trailer`, `steel dump trailer`, `quarter frame end dump`. High demand, low rank — the same places AI engines won't cite us.
- **Spec questions we win:** we already rank #1–2 for `end dump capacity`, `end dump truck capacity`, `semi dump trailer capacity`, `full frame end dump trailer`, `short end dump trailer`. MTM owns the narrow spec answers; it loses the broad category terms where the volume and citations live.
- **New themes GSC surfaced** (lighter in the Ads data): **asphalt hauling** (`asphalt trailer`, `asphalt dump trailer`) and **demolition** (`demo trailer`).
- **Caveats:** GSC's non-branded classifier is AI-based and let a few "mtm" terms through (strip them); and there's no data before Feb 21, 2026, so ~8 months is the true lifetime here.
- **AEO bonus:** GSC now has an **"AI features on Google Search" / Search-appearance** view — a free, first-party read on whether MTM shows in Google's AI surfaces. Worth wiring into the quarterly check alongside the API engines.

### HubSpot — what's there (checked 2026-10-30)
Two different things, and one of them is the single richest harvest source we've found.

**1. Form `message` field — 1,074 buyer-written inquiries.** Unlike Ads keywords, these are full questions in the buyer's own words, already in prompt form. (Records carry PII — names/emails/phones — which stays in HubSpot and out of this note; themes only below.) The dominant themes, straight from real submissions:
- **Price — the #1 ask by far:** "Price?", "How much does this trailer cost?", "Price for this unit with electric tarp, delivered to [zip]?" Buyers want a number the site deliberately doesn't show — validates the quote-routing strategy and the "why no prices" FAQ.
- **Financing / lease / rent-to-own — very heavy:** "Will you finance this?", "Do you offer financing?", "How hard is lease-to-own for a new company?", "Does this qualify for your lease-to-own program?" Note: buyers themselves say *"lease to own" / "rent to own"* — the banned framings. Content has to answer that intent without adopting the term (Pathway).
- **Rental + requirements:** "What's required to rent — does MTM go off credit?", "Rental period time restrictions?", "cost to rent this trailer?"
- **Specs, concrete and model-specific:** "What's the GVWR on this? Difference between this and the EL28?", "34–40 ft end dump, barn door, 45-yd min for green waste & demo debris", "Full frames that can gross 80,000, aluminum preferred", "26 ft to haul asphalt, rock & storm debris." Perfect AEO-prompt and FAQ seeds.
- **Come-see-it / location, incl. Spanish:** "Where can I come see the trailers?" — some submitted in Spanish (ties to the stalled site-translation CRO item).
- ~10% noise: vendor/supplier solicitations and web-design spam — easy to filter out.

**2. Conversations = SMS, low volume.** 93 SMS threads, 1 live chat. Real but thin, and the fact base already mined SMS. The `inquiry_type` dropdown is effectively unused (19,303 "Unassigned," ~63 categorized) — not a usable harvest field.

**2b. Logged email = big, but bottom-of-funnel.** 6,965 incoming + 18,926 outgoing emails are logged (readable via CRM; I'm super admin). But inbound subjects are overwhelmingly active-deal replies — "Re: MTM Trailers Quote #Q17559," "30' Quad steel dump," "aluminum frame / steel tub," "credit application," "stock trailer quote." That's **negotiation, not discovery** — so email is a strong source for *objection / sales-friction / config-vocabulary* mining (fact base + sales coaching), and a weak one for AEO prompts, which need the first question, not the fifth reply. The form `message` field (point 1) beats it for harvest. Not worth crawling ~7k PII-heavy threads for marginal prompt value; mine it later for objections if useful. (Gmail: the buyer emails are already captured here in HubSpot — reading individual mailboxes adds privacy exposure for little new signal unless there's a separate unlogged sales/info inbox.)

**2c. Call transcripts + AI summaries — 376 calls (available now via CRM).** HubSpot transcribes and AI-summarizes the calls dialed *through HubSpot* (not the CallRail website numbers): 376 have transcripts, ~321 have summaries. These are real spoken buyer-discovery conversations — "28 ft aluminum dump, top swing gate, lightweight for more payload," "40 ft end dump, 72-in sides, for scrap," "quad/tri axle 28 ft steel," plus financing and new-vs-used questions. So the spoken-question source is **partially open already**, without the CallRail trial (which would add the inbound website-call side). Two caveats: **quality is mixed** (inbound need calls are gold; many are outbound rep voicemails with no buyer content; some transcription garble), and **confidentiality** — summaries embed customer names and internal pricing/discount/financing/lead-time specifics, so harvest extracts only anonymized buyer-*need* themes, never those internal details into public content.

**3. HubSpot's native AEO tool is LIVE on our plan — and it is probably our Layer B.** Checked it in the UI via super-admin login (the MCP connector can't reach it — a scope gap, not a plan gap). It's a full AI-search-visibility product — Dashboard (brand visibility + sentiment), Prompts, Citations, Competitor share, Recommendations, Insights, Impact — across ChatGPT/Gemini/Claude/Perplexity/Google AI, **included in our Marketing Hub Professional plan as a beta**, capped at **25 tracked prompts** (10 configured). It had been **paused** after the beta preview; **Allie re-enabled tracking 2026-10-30**, so it's running again and visibility data will populate over the coming days (it runs weekly). No live data to read yet at time of writing.

It auto-generated a **30-prompt "prompt bank" from our own Customer conversations + product/ICP** that maps almost 1:1 to our harvest themes. Real examples:
- "Which aluminum short frameless end-dump trailers suit tight urban jobsites?"
- "What end-dump trailer configurations work best for new owner-operators with tight financing?"
- "Which quad-axle end-dump trailers maximize legal payload for shredded steel or aggregates?"
- "Which end-dump trailers are best for hauling 70,000-pound bulk steel loads safely?"
- "Which tarp and bow systems are best for semi-waterproof end-dump coverage?"

It also identified **12 ICPs and 33 products** (tracking only 1 of each today) — e.g. Scrap/Waste/Recycling Haulers, Construction & Aggregates Fleets, Regional Construction Fleets, Owner-Operators & Small Trucking Firms.

**Build-vs-buy — this likely settles the measurement question:** we probably should NOT build our own Layer B. Use HubSpot AEO as the scoreboard (free on our plan) and keep the harvest as the layer that **chooses and authors the 25 prompts** — the cap *forces* prioritization, which is exactly what the harvest ranking is for. Caveats: 25-prompt cap (below our ~50 target, so prioritize hard, or rotate), it's **beta** (could change, sunset, or move behind a paywall), the **MCP can't export it yet** (results are read in-UI), and we author prompts into it rather than controlling the engines ourselves (less of a pure bias-control story than our own run — mitigated because we still author every prompt from harvested demand). **Status (2026-10-30):** Beta resumed and the **25 slots are now filled with the harvested, demand-driven set** — kept the original 10 (full-frame/durability/aggregates) and added 15: steel-vs-aluminum, price (×2), financing, rental/rent-to-own, best semi end dump, capacity, weight, full-frame-vs-frameless, quarter frame, frameless jobsite restrictions, scrap/steel, asphalt, factory-direct, MTM-vs-Mac. Runs weekly → **first real baseline to read ~Nov 6** (Dashboard + Citations). Leaving it to bake. Also surfaced today: Recommendations tab (content guidance) + a High-priority "allow AI crawlers in robots.txt" fix (→ [[2026-10-22 Website Optimization — Triage List]], [[2026-11-03 Marketing Management]]).

---

## 3. What the Google Ads export actually shows (2026-10-29 pull)

Analysis tab added to the shared sheet ("AEO Harvest Analysis" tab — keyword-contains buckets + top-term lists, all computed in-sheet). Read it as **relative** demand, with three caveats up front:

> **Caveats (so we use the numbers honestly):**
> 1. The report embeds Google's own `Total:` roll-up rows, so any *grand total* is double-counted and inflated. Bucket-to-bucket and term-to-term comparisons are clean; the grand sum is not. I did not rely on it.
> 2. Keyword-contains buckets are approximate — "ton" catches place names, "used"/"lease" catch minor noise, and "east manufacturing" *under*-counts East (buyers type "east trailers").
> 3. Generic "dump trailer" demand includes small bumper-pull dump trailers that aren't MTM's semi end dumps — treat that bucket as partly off-target.

### Findings that actually change decisions

**1. Buyers don't know us — the whole GEO case in one number.**
Of 61,310 distinct search terms, **271 mention "mtm"** — under half a percent. Branded search is a rounding error (~24K impressions). People search by *need and category*, not by our name. Whoever the AI engine cites in those non-branded answers wins the consideration before MTM is ever in the room. This is the argument for GEO, in our own data.

**2. Commercial + local intent dominates.**
"For sale" sits behind **15,997 terms / ~266K impressions / 503 conversions**; "near me" behind **2,937 terms / ~35K impressions**. These are people in buying mode, often looking locally. Our product/comparison pages and our local presence have to be what AI pulls.

**3. "End dump" is our real lane; "dump trailer" generic is noisy.**
"End dump" = **5,421 terms / ~167K impressions / 419 conversions** — strong and on-target. Generic "dump trailer" is bigger but muddied by bumper-pull units. The prompt list should center on *semi end dumps*, not generic dump trailers, or we'll measure ourselves against a category we don't sell.

**4. Steel converts better than aluminum in the ad data — relevant to the Pillar 1 call.**
Steel terms: **~11K impr, 1,671 clicks, ~53 conversions** (≈3.2% of clicks convert). Aluminum terms: **~24K impr, 2,637 clicks, 33 conversions** (≈1.3%). Aluminum draws more top-of-funnel interest; steel searchers buy. That's a real signal for the open "steel-first vs. aluminum-forward" decision on the comparison page — steel intent is closer to the sale, even though aluminum pulls more lookers. (Not decisive alone; pairs with margin and strategy.)

**5. Spec questions are low ad-volume but high AEO-value — this is the Perrill gap.**
Weight (104 terms), capacity (99), "how much" (209) are modest in *ad* volume because they're research, not purchase clicks — which is exactly why they belong in **content and AI answers**, not ad spend. These are the comparison/spec questions Perrill found dealers getting cited for instead of us. Low ad clicks ≠ low importance here.

**6. Warranty and financing are near-zero as *search* themes.**
Warranty: **2 terms.** Financing: 115 terms / ~357 impressions. Nobody searches these — they're **trust and closing levers** (reassurance on-page and in AI answers), not content magnets. Don't build pillar content chasing warranty search volume; do keep the warranty/financing FAQ answers tight for the buyers already talking to us.

**7. Parts demand is real — validates the new Parts & Service page.**
Parts: **507 terms / ~8K impressions / 21 conversions.** The Parts & Service FAQ page we just scoped is pointed at genuine demand, not a hunch.

**8. Used is a big channel.**
Used: **3,651 terms / ~52K impressions.** "used end dump trailers for sale on craigslist," "used end dump trailers for sale in texas" — real, geographic, and a reason the Used Equipment page and its FAQs matter.

**9. The competitor buyers compare us to — publicly nameable — is Mac.**
Mac Trailer: **385 terms / ~9.6K impressions / 23 conversions** — the biggest competitor-brand demand we can name publicly (Mac + East are our only public comparison names). "MTM vs Mac" style comparison content is a defensible AEO target. Also appearing with conversions: Coras, Buffalo, Palmer, Dierzen, Clement, Travis — real demand, but most are off-limits for public comparison copy (Coras especially — keep off public materials).

### Real phrasing to harvest (straight from top converting/high-impression terms)
`end dump trailers for sale` · `end dump trailer for sale near me` · `aluminum dump trailer` · `semi dump trailer` · `steel end dump trailer for sale` · `26 ft end dump trailer for sale` · `24 ft end dump trailer for sale` · `used end dump trailers for sale` · `scrap trailer` · `demolition trailer` · `dump trailer rental` · `end dump trailers for sale in minnesota` · `mtm trailers kewanee il`

These convert into AI prompts like: *"What's the best end dump trailer for hauling scrap or demolition debris?"* · *"Where can I buy a used end dump trailer?"* · *"How long is a standard end dump trailer — 24 or 26 ft?"* · *"Can I rent an end dump trailer?"* · *"Who builds end dump trailers in the Midwest?"*

---

## 4. From demand to a locked prompt list (Layer A process)

1. **Collect** from the sources in §2 — Ads and GSC first (they carry demand weight and are on).
2. **Normalize** — strip match-type noise and Google's roll-up rows, lowercase, dedupe near-identical terms.
3. **Cluster** thousands of keywords into ~50 canonical **questions** (the keyword→question translation).
4. **Weight** each question by the real demand behind its cluster (impressions/clicks and, where we have it, conversions) so the list reflects what buyers actually ask, not what we wish they asked.
5. **Tag** every prompt: Perrill theme bucket (so we can still cross-check against their April percentages) + branded/non-branded + buyer stage + product line.
6. **Lock & version** — a dated master list. Changes are tracked, not silent, so quarter-over-quarter stays comparable.

The weighting step is the bias control with teeth: a prompt earns its place because measurable demand sits behind it, not because MTM happens to win it.

---

## 5. The measurement tool (Layer B design)

**Input:** the locked ~50-prompt list.

**Engines (API, not the consumer apps — automating those breaks their terms):**
- ChatGPT (OpenAI web-search API) — ~$9/quarter
- Perplexity (Sonar API) — ~$1
- Google AI Overviews (SerpApi, free tier → $25 if we exceed it)
- Claude (optional 4th engine) — ~$15
- Grading pass (one model reads every saved answer and scores) — ~$2–7

**Method:** each prompt run **3 passes per engine** (AI answers vary run to run), capturing the **raw answer text + the cited URLs** every time. We keep the raw answers — they're the audit trail *and* they feed the next pillar's research.

**Scoring — mechanical and symmetric, never judged:** for a fixed brand set (MTM + Mac, East, and the others that appear), every brand is scored on the same prompts for:
- **Mention** — is the brand named? (yes/no)
- **Position** — where in the answer / rank order
- **Citation** — is the brand's *own domain* cited as a source?
- **Sentiment** — how it's described (MTM's was lowest of visible brands in April — track it)

Scoring MTM exactly like every competitor is the symmetry that keeps the scoreboard honest.

**Outputs, per quarter and per theme bucket:**
- MTM visibility % (share of prompts that mention MTM)
- Citation rate (our domain cited, not just named)
- Average position & sentiment
- Who gets cited instead of us, by theme
- Free cross-check against Perrill's published per-theme percentages (semi end-dump 100%, aluminum 67%, etc.)

**The outcome metrics that matter more than the scoreboard** (measure these alongside):
- **AI-referral traffic** in GA4 — sessions arriving from AI domains
- **SQLs** from the Sales Performance sheet (staged copies) — the business result, not a vanity count

**Cadence:** quarterly full run; first run January (measures us against ourselves from there forward).

**Cost:** ~$5/run lean (ChatGPT + Perplexity, one pass) → $30–60 full. Subscription tools agencies use for this run ~$100–500/month. Keys in a locked file with hard spend caps at each provider.

**Architecture (if/when we build):** this is the same shape as tools we already run — a scheduled script + the engine APIs + a small datastore (Google Sheet to start, or Cloudflare Pages + D1 like the media tracker and Uptime Club) + a simple dashboard. Nothing exotic; the lift is Layer A discipline, not Layer B plumbing.

---

## 6. Bias controls (the trust layer)

Because the whole credibility of this rests on not gaming our own scoreboard:
- **Harvested, not invented** — every prompt traces to real demand (now with Ads/GSC weighting behind it), not to questions MTM wins.
- **Symmetric scoring** — every brand scored identically on the same list.
- **Raw answers saved** — anyone can re-read what the engine actually said.
- **Locked, versioned list** — no quiet mid-quarter edits to flatter a trend.
- **Tagged to Perrill's buckets** — an external cross-check we don't control.

---

## 7. How this fits the current plan

Nothing here reverses the direction already set in [[2026-10-22 Q4 Progress — Website, GEO & AI Content Engine]] — build our own prompt list as primary, Perrill's free PAVE trial only as optional corroboration. What's **new**:
- The harvest layer is now concrete and sourced, not aspirational — we proved it against 61k real terms today.
- The Ads data gives us an early, independent read on two open calls: **steel intent converts closer to the sale** (Pillar 1 steel-vs-aluminum), and **spec questions are the AEO gap** (what the pillars should answer).
- It confirms the new FAQ pages (Parts & Service, Used) sit on real demand.

---

## 8. Decisions / what I need

- **Confirm build-own as primary** (recommended) — this note is the evidence it's viable with data we already own.
- **Green-light Layer A as a no-cost start:** I can assemble the first harvested, weighted prompt list from Ads + GSC + CallRail + HubSpot without building anything or spending a dollar. That's the long pole; it needs no budget, just a yes.
- **Budget line for Layer B:** ~$30–60/quarter (under $5 lean) when we start running engines in January.
- **Unblock two harvest sources:** GSC export access, and the configurator export from IT (already requested).
- **Steel-vs-aluminum (Pillar 1):** fold the "steel converts closer to the sale" signal into that call.

---

## Appendix — where the analysis lives
- **Shared Google Sheet** "Search terms report" → new tab **"AEO Harvest Analysis"**: summary metrics, 35 keyword-theme buckets (#terms / impressions / clicks / conversions), and three top-150 term lists (by impressions, clicks, conversions). Non-destructive — the raw report tab is untouched.
- Source export: Google Ads search terms, all-time, pulled 2026-10-29 (61,310 rows).
