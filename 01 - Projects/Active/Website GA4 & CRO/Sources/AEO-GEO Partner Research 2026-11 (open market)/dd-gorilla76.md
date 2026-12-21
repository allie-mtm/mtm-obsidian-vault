# Deep dive: Gorilla 76 (gorilla76.com)

Researched 2026-11-03. Everything was re-fetched directly. WebSearch ran out partway through this pass, so a few items are marked "Not checked."

## Snapshot
| Item | Finding | Label |
|---|---|---|
| HQ | 408 N Euclid Ave, 3rd Floor, St. Louis, MO 63108 [3]. HubSpot directory lists "Remote" [4] | VERIFIED (Clutch + own site) |
| Founded | July 2006 per the Mizzou alumni profile (Feb 25, 2020) [6] and Clutch [3]. Clutch notes the Missouri LLC was formed Jan 5, 2007 [3] | VERIFIED |
| Size | 10–49 employees; 16–20 at the St. Louis office [3] | SELF-REPORTED (Clutch) |
| Leadership | Co-founders Jon Franko and Joe Sullivan [6]. Sullivan's current title not confirmed. The /about/ page returned 404 [7] | VERIFIED (founders); titles UNVERIFIED |
| Ownership | Independent and founder-led as far as found. No acquisition found | UNVERIFIED (Not checked beyond the above) |
| Positioning | Industrial-only agency for mid-sized manufacturers [2][5] | VERIFIED (own site) |

## What they actually sell for AEO/GEO
They have a dedicated "AI Search Optimization" page [1]. VERIFIED (own site).

**The loop.** Each cycle runs baseline audit → prioritized action plan → execution, **or consulting while the client's team executes** → re-audit monthly or quarterly [1].

**The audit asks three questions:** can AI read the site, can it lift clean answers, and does it trust the company as a source? [1]
- **Technical crawl:** robots.txt, schema, metadata, sitemap, content locked in PDFs or JavaScript, response speed, internal linking [1].
- **Page scoring:** 10–15 priority pages, each checked against 7 answer-extraction criteria. One example is a 40–60 word standalone answer under each heading [1].

**Prompt testing** [1]:
- One prompt per buying intent: category research, comparing suppliers, solving a problem, vetting a shortlist, checking a specific company. Prompts come from sales calls and expert interviews, not only keyword tools.
- Run **logged out** so that "nothing remembers who we are."
- Each answer is put in one of **4 states**: named and recommended / cited only / used without credit / absent. Competitors recommended and sources cited are logged too.
- The page names ChatGPT, Claude, Perplexity and Gemini in the method. Copilot appears only in the dashboard section, so the engine list is inconsistent. **Google AI Overviews and AI Mode are not named.**
- **No runs-per-prompt figure is given.** Re-tests are described only as "continual."

**Off-site authority review** [1]:
- Covers trade-press and referring-domain footprint, the public presence of named experts, review and community platforms, and two or three competitors that AI recommends instead of the client.
- **No outreach, PR or link-earning execution is described.**

**"Bets" with kill criteria** [1]:
- Each recommendation is written up before spend, with an expected result and a stop condition.
- Example given: a comparison page was killed at cycle 3.

**Client dashboard** [1]: scorecard, measurement grid, trends, bets, a "graveyard" of killed bets, an evidence locker, run history and captured answers.

**Tools** [1]: Google Search Console and GA4. Otherwise only "purpose-built tools and AI-enabled skills." No tracking vendor is named.

**Not emphasized:** llms.txt is not mentioned, and schema is just one crawl item [1].

**Timing claims (FAQ)** [1]: "first citations in one to two weeks," pipeline impact in "three to four months." No supporting data. SELF-REPORTED.

## Pricing & engagement
| Item | Finding | Label |
|---|---|---|
| Road Map | **$12K flat**, "regardless of company type or size." About 3 weeks of analysis between a discovery session and a review session. No further commitment required [2] | VERIFIED (own pricing page) |
| Coaching/consulting for in-house teams | **"typically fall into the $4–5K/month range"** [2] | VERIFIED (own page) |
| Year-one spend | Partial program $50–100K. Full program $200–250K/yr, including ad media [2] | VERIFIED (own page) |
| Can AI search be bought without the Road Map? | **No.** "Every engagement starts with the Road Map." "We don't price AI search visibility on its own, because we've never seen it be the only thing a manufacturer needed" [1]. AI search can be delivered in consulting mode, but only after the Road Map [1] | VERIFIED |
| Clutch | Min project $10,000+. Hourly rate not listed [3] | VERIFIED |
| HubSpot directory | Budget "$5,000+" [4] | VERIFIED |
| Term / exit | Not published. The only stated term is that the Road Map carries no further commitment [2] | Not found |
| Tool costs | Not disclosed [1] | Not found |

**Implied minimum entry for MTM.** $12K Road Map plus $4–5K/mo coaching works out to about **$36–42K for six months** or **$60–72K in year one**. That is my arithmetic from the published figures. It assumes AI search is folded into coaching, which needs confirming.

## Proof
**Case studies (all SELF-REPORTED, no dates on the index page) [5]:**
- Davron Technologies (industrial ovens) [8]:
  - 8 new customers in 2020, against a usual 1–2 a year.
  - +20% revenue and $9M marketing-sourced pipeline in 2021.
  - **The data is from 2020–21 and is SEO/paid-media work, not AI search.**
- CK Power (from the URL slug): $800K Q2 revenue, +150% online leads in one month.
- The Korte Company (construction): headline says +650% monthly contacts, body says 600%. That is an internal inconsistency.
- American Piping Products: inbound leads more than doubled.
- Thomas Industrial Coatings: traffic up over 60%.
- **No case study reports any AI-search, GEO or AI-citation result.** The 12-month dashboard figures on the AI page are illustrations, not client data [1].

**Independent reviews:**
- Clutch: **5.0 from 1 review**, dated **Feb 25, 2026**. Reviewer is the CEO of Mactech (manufacturing, 51–200 employees); project started Jan 2023 and is ongoing [3].
- HubSpot: **Platinum Solutions Partner, 0 reviews** [4].

**Press and talks:**
- Mizzou alumni profile (2020) [6].
- A 2020 Ohio State OMI mention appeared only as a search excerpt in the scout file and was Not checked.
- Joe Sullivan's podcast work came up only in a search snippet. Not checked.
- No awards found.

## Red-flag check (criteria.md)
| # | Red flag | Result | Evidence |
|---|---|---|---|
| 1 | Guarantees | **Pass** | No guarantee. Kill criteria are internal rules. The "first citations in 1–2 weeks" timing claim is unsupported, so challenge it on the call [1] |
| 2 | Self-promotional listicles as a tactic | **Pass** (pages reviewed) | Not part of the stated method [1]. Blog not checked |
| 3 | Inauthentic third-party activity | **Unknown** | The off-site section names review and community platforms but describes no tactics [1] |
| 4 | Scaled AI content as main deliverable | **Pass** | The deliverables are audits, bets and priority pages, not volume [1] |
| 5 | llms.txt / AI schema as core | **Pass** | llms.txt is not mentioned. Schema is one crawl item [1] |
| 6 | Single-run / "AI rank" reporting | **Unknown** | Uses 4-state classification, not rank (good). No runs-per-prompt figure and no app-vs-API statement [1] |
| 7 | Refusal to disclose methods / special relationship | **Pass** | Method is published in detail [1] |
| 8 | Pressure to publish pricing | **Unknown** | Nothing found either way. Ask directly |
| 9 | Self-ranking "best agency" lists as proof | **Pass** (pages reviewed) | None used as proof on the pages reviewed |

## Scores
| # | Criterion (weight) | Score | Rationale |
|---|---|---|---|
| 1 | Earned mentions & citation sources (20%) | 3 | Audits trade press, referring domains, review platforms and competitor sources [1], but no PR or outreach execution is described |
| 2 | Measurement rigor (15%) | 3 | Logged-out testing and a recommended-vs-cited split are strong [1]. No run count, no app-vs-API statement, AIO/AI Mode not named, engine list inconsistent |
| 3 | Technical SEO & crawler foundation (15%) | 4 | Full crawl covering robots, PDFs/JS, schema and speed [1]. CDN/WAF bot rules not named explicitly |
| 4 | Content strategy feeding in-house engine (15%) | 4 | Consult-only mode, page scoring and prompts sourced from sales calls fit MTM's in-house model [1][2] |
| 5 | Verifiable results (10%) | 2 | No AI results. One Clutch review [3], 0 HubSpot reviews [4]. Main named case is from 2020–21 [8] |
| 6 | B2B / industrial fluency (10%) | 4 | Industrial-only, CapEx equipment and manufacturing clients [5]. No trailer or heavy-equipment client |
| 7 | Commercial fit (10%) | 4 | Published $12K Road Map and $4–5K/mo coaching [2]. Minus: no standalone AI option, exit terms not published |
| 8 | Stack integration (5%) | 4 | HubSpot Platinum [4]. Uses GSC/GA4 [1] |
| 9 | Tactics hygiene (gate) | **Pass** (provisional) | Method disclosed, no guarantees. Confirm off-site tactics in writing |

**Weighted total: 345 / 500** (3×20 + 3×15 + 4×15 + 4×15 + 2×10 + 4×10 + 4×10 + 4×5).

## Fit for MTM
**Strengths**
- The best-documented method in this group.
- It keeps "recommended" separate from "cited," which matches the 69% cited-not-recommended evidence.
- The kill criteria and evidence locker suit a CEO audience.
- A published coaching tier fits MTM's in-house content engine.
- HubSpot Platinum partner.
- St. Louis is about 3.5 hours from Kewanee, so in-person meetings are realistic.

**Watch-outs**
- No AI-search proof at all.
- One independent review.
- MTM must buy the $12K Road Map first, and it is a whole-marketing diagnostic, not GEO-only.
- AI Overviews and AI Mode are not tracked by name.
- Off-site work is diagnosed, not executed, so MTM would still need a PR or citation partner for criterion 1.
- The coaching price applies to coaching in general. Whether AI-search cycles fit inside $4–5K/mo is unconfirmed.

**Best use:** **technical/strategy partner on a pilot basis.** Run the Road Map as a paid pilot, then use coaching mode with MTM's in-house content team. Pair it with a PR or earned-mention specialist.

## Intro-call questions
1. Can the $12K Road Map be weighted mostly to AI search, and does the AI-search baseline audit (prompt grid, 4-state classification, crawl) come fully inside that $12K?
2. After the Road Map, can AI-search cycles run inside the $4–5K/mo coaching tier, with MTM's team doing all the writing? What exactly is included each month?
3. How many times do you run each prompt per cycle? Do you sample the logged-out app UI or an API? Do you track Google AI Overviews and AI Mode separately, plus Copilot?
4. We have an April 2026 audit summary but not its 49 prompts. How would you rebuild a comparable prompt set, and will you export raw run data to our internal tracker?
5. Show us one real client dashboard (redacted) with AI-search results over at least 6 months. Your public case studies predate AI search.
6. What do you actually do off-site (trade press, directories, dealer pages, community)? Who executes it, and what tactics do you rule out?
7. What are the contract term and exit notice for coaching? Are any tool costs passed through?

## Sources
1. https://www.gorilla76.com/industrial-marketing-services/ai-search-optimization (fetched 2026-11-03)
2. https://www.gorilla76.com/industrial-marketing-services/ (pricing, fetched 2026-11-03)
3. https://clutch.co/profile/gorilla-76 (fetched 2026-11-03)
4. https://ecosystem.hubspot.com/marketplace/solutions/gorilla-76 (fetched 2026-11-03)
5. https://www.gorilla76.com/case-studies (fetched 2026-11-03)
6. https://journalism.missouri.edu/alum/alumnus-jon-franko-has-success-with-gorilla-76-takes-ms-diagnosis-in-stride/ (Feb 25, 2020)
7. https://www.gorilla76.com/about/ (returned 404 on 2026-11-03)
8. https://www.gorilla76.com/case-study-driving-9m-in-pipeline-for-an-industrial-oven-manufacturer/ (fetched 2026-11-03)
