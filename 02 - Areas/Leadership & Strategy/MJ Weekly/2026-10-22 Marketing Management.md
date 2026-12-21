---
type: meeting
status: raw
created: 2026-10-19
attendees:
project:
area:
tags:
---
 
## 4D
- fourdegreetrailer.com
	- 1 yr hosting with godaddy renewal $179.88
	- renew by 11/17/2026
- LoRiser Demo Video: https://crm.mtmtrailers.com/hubfs/LoRiser%20Demo%20(2).mp4
	- Current LAL video  but will update once we have our demo LAL
		- https://crm.mtmtrailers.com/hubfs/Lift%20a%20Load%20-%20Short%20Demo.mp4
	- Updated Hubspot Message Templates for each LoRiser & LALspec to include demo videos
## Direct Mail Campaign
- 134 Returns
- 8 form inquiries
- 1 confirmed purchase

## Cultivate Spring Photoshoot
- Meeting 10/27 @ 2pm
	- Also can discuss GEO optimization with website if we decide Cultivate can do some of the updates we decide on
- MJ requests: 

## Ad Exclusions
- confirmed that we are excluding Alliance and Randolph locations account wide 

## GEO
- Progress + plan: [[2026-10-22 Q4 Progress — Website, GEO & AI Content Engine]] 
- Website optimization triage (from the Session + AI Visibility audits — what to assign to Cultivate / do in-house / hire out): [[2026-10-22 Website Optimization — Triage List]]
- **Decisions how we measure AI visibility going forward.** Perrill's April audit tracked 49 buyer prompts, but we only have the themes and counts, not the prompt list. Two options:
	1. **Reconnect with Perrill (Nate Tower):** ask for the 49 prompts + per-prompt results, and take the 30-day PAVE trial they offered in August (their own engine, same one that produced the April numbers). Apples-to-apples with April. Risk: it's a sales motion for Perrill; expect a pitch for ongoing service.
		1. no guarantee perrill will hand over prompts
	2. **Build our own prompt set:** ~50 prompts from Perrill's theme structure + the questions buyers actually ask our reps; run quarterly on ChatGPT and Perplexity (Google AI Overviews optional). Under $5 a run lean, ~$30–60 full. Not comparable to April; comparable to ourselves from January on.
		- How it would work:
			- Harvest real buyer questions from: Reddit/forums (r/Truckers, TheTruckersReport), search (Google autocomplete, “People Also Ask,” our own GSC query data), our platforms (Gravity form inquiries, sales-call questions, social comments, the configurator export), competitor FAQ/comparison pages, and candidate questions the AI engines surface — then validated against real demand
			- Tag each prompt: Perrill theme bucket + branded vs. non-branded + buyer stage; dedupe into a locked, versioned master list
			- Run quarterly on ChatGPT + Perplexity (Google AI Overviews optional), score every brand on the same list, keep the raw answers
		- Why it’s better:
			- Built from how our buyers actually talk — agencies run templated prompt sets and miss niche phrasing
			- Harvested, not invented — can’t cherry-pick prompts MTM wins, which is the main bias risk
			- We own it; no agency dependency; ~$5 lean to $30–60 full per quarter
			- Auditable: raw answers saved, every brand scored identically (symmetry), mentions/positions counted not judged
			- Still cross-checks for free against Perrill’s published per-theme percentages (semi end-dump 100%, aluminum 67%, etc.)
		- Tradeoffs / why not:
			- Not apples-to-apples with April’s baseline — measures us against ourselves from January on
			- No independent third-party stamp unless we also run the PAVE trial
			- Quality depends on disciplined harvesting; junk sources in = junk list
			- Adding Google AI Overviews later needs a paid SERP tool (~$0–25/mo at our volume)
- Pillar 1 (steel vs. aluminum page) is drafted and in my review: [[P1 — 1a THE ARTICLE (clean read)|the article]] (start with [[P1 — 0 READ ME FIRST (cover, your decisions)|the one-page cover]]); the other pieces (LinkedIn, trade-pub version, video, social, email) are separate files in the same folder, and [[P1 — 8 Review record (what the critics challenged)|the review record]] shows what the critics challenged. Publish target ~Dec 1. Two product calls needed from MJ: steel-first vs. aluminum-forward, and whether any price language goes on the page.
- **Earned trade-pub placements:** working toward a regular process for getting MTM articles run free in TBB, Construction Equipment and RER by pitching their editors directly (not ad sales, not mass-sending). Roughly one pitch per outlet per quarter, timed to their editorial calendars, plus news as it happens (COMEQ could be first). Nothing pitched or sent yet; still to decide who signs and how often. [[2026-10-22 Earned Media — How Trade-Pub Placements Work]]
- 

## AI content department (what it is) - TESTING
- **What:** an in-house system of AI agents that produces our GEO content drafts (pillar page, LinkedIn article, trade-pub version, video script, social set, email blurb) and argues with itself before I see it: research → two independent drafts → editor → five critics (facts and sources, buyer's view, brand voice, AI-citability, "would Allie send this back") → rebuttal → judge. I review a one-page cover and the draft, not a pile of questions.
- **Guardrails:** it cannot publish, send email, touch HubSpot, the website, ads, or any live system. It only writes drafts into a review folder. Every factual claim carries a source back to our own documents or meeting transcripts; anything it can't source is a visible placeholder, never a guess. Nothing goes anywhere without my approval.
- **Status:** built and tested this week. First output (Pillar 1, steel vs. aluminum) is in my review: [[P1 — 1a THE ARTICLE (clean read)]], with [[P1 — 0 READ ME FIRST (cover, your decisions)]] as the one-page cover. 
	- It's fed by a fact base built from our sales-meeting transcripts and docs; that base is a first version and needs engineering's spec documents and the configurator export (IT) before specs can be trusted.
- It's a draft machine, not an autopilot. The quality depends on the questions buyers actually ask, which we pull from three places: 
	- the team's recorded sales calls and HubSpot conversations (what buyers ask our reps)
	- search data (keyword volumes and live Google results for those questions)
	- AI-visibility data (Perrill's audit themes now; direct queries to ChatGPT and Perplexity once the quarterly check is running). 
	- The team's weekly meeting is where open product questions get answered, since those answers have to come from us, not the internet.

## Reporting Metrics — SQLs, Cost & Channels
**Already in the media tracker (mtm-paid-media-tracker.pages.dev)**
- **Total SQLs** — auto-pulled from HubSpot every weekday 6am, by day; matches HubSpot's "SQL Contacts by Source [First Touch]" report exactly. 
- **Cost per SQL** — "Avg CPL (SQL)" KPI with trendline + MoM/YoY.
- **SQLs by channel** — "Leads & SQLs by Source" table: leads, CPL, SQLs, SQL CPL for Google, Microsoft, YouTube, Meta, LinkedIn, TikTok, TruckPaper.
- **Headline KPI row** — spend, leads, SQLs, CPL, SQL CPL, MER, New-Customer MER, Marketing Cost % — for MTD / QTD / YTD / custom range.

**Gaps**
1. **Channel breakdown is paid-only.** The HubSpot sync deliberately drops non-paid sources (organic, website, email, referral, previous customer, direct mail, trade shows). The source table won't add up to Total SQLs.
2. **Only ad-platform costs are tracked.** Direct mail, billboards, trade magazines, Cultivate, trade shows aren't in the app — so no cost per SQL for those and no true all-in cost per SQL.
3. **Headline cost per SQL is blended.** Ad spend ÷ *all* SQLs (incl. free organic/referral SQLs) — makes paid look cheaper than it is. Needs a clearer label or a paid-only version alongside.
4. **SQLs lag.** SQLs are counted in the month the contact was *created*; leads keep qualifying for months. Recent months (October) will look low until they mature.

**What it takes to close them** *(nothing changed yet — pending MJ's answers)*
- Gap 1 → small cron-worker change to keep all lead sources + an "All sources" dashboard view (first: read-only check of which lead-source values HubSpot contacts actually use).
- Gap 2 → monthly manual entry for non-platform costs (direct mail, billboard, print, agency, events) feeding cost per SQL.
- Gap 3 → show "Paid cost per SQL" and "All-in cost per SQL" side by side.

**Questions:
- [ ] When you say "channels," do you mean **paid ad channels only**, or **every source** (organic, referral, email, direct mail, billboard, trade shows, previous customer)?
- [ ] Should cost per SQL include **non-ad costs** (direct mail, billboards, trade mags, Cultivate, trade shows)? If yes — which costs count, and who supplies the numbers (me vs. finance)?
- [ ] For the headline number: **paid-only cost per SQL, all-in, or both?**



MEdia tracker
- Add last quarter, last month
- 
## Claude + Sales Team
- Ken's automation for checking missed leads/deals
	

## Action Items
- [ ] Report on RPL billboard area quotes, calls, etc

## Related