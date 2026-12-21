# Buyer's comparison: AI-visibility measurement tools MTM could own

Researched 2026-11-03, mostly from vendor pricing pages fetched today. Labels: VERIFIED (vendor's own page, for what it sells) / SELF-REPORTED / UNVERIFIED. "Not checked" means I could not reach the source. These prices change often (Profound, Ahrefs and Peec all repackaged in 2026), so re-check before buying.

**Target engines for MTM:** ChatGPT, Gemini, Perplexity, Claude, Copilot, Google AI Overviews (AIO) and Google AI Mode, with AIO and AI Mode counted separately (criteria.md §1b).

## Side-by-side

| Tool | Entry price (current) | Prompts at entry | Engines covered | Gaps vs. MTM's 7 engines | Export / API | Key caveats |
|---|---|---|---|---|---|---|
| **HubSpot AEO** | $50/mo, or $45/mo billed annually, standalone [1][2]. Also included in Marketing Hub Pro/Enterprise [2]. | 25 standalone [1][2]. Pro/Ent: see the conflict below. | ChatGPT, Gemini, Perplexity [1] | Claude, Copilot, AIO, AI Mode (publicly) | Not mentioned on public pages [1]. Native to MTM's CRM. | **Beta** [1]. One daily run per prompt per engine [2][3]. Claude's HubSpot connector got a **permissions error** on AEO data today, so MTM's portal status is Not checked. |
| **Scrunch** | Starter $250/mo annual, or $300 monthly. Growth $417 annual / $500 monthly (adds "strategy reviews"). Enterprise custom [4]. | 350 custom + 1,000 industry prompts (Starter) [4] | ChatGPT, Claude, Gemini, Perplexity, AI Mode + AIO, Meta, on all plans [4] | **Copilot not listed** [4] | Export not described. Data API on **Enterprise only** [4]. | 7-day trial on Starter [4]. Note that the lean scout's "all six engines" claim was wrong, because Copilot is missing. Sitecore acquisition report: Not checked (no mention on the pricing page). |
| **Peec AI** | Starter $95 / Pro $245 / Advanced $495 per month. Enterprise custom, annual [5]. | 50 / 150 / 350 [5] | Core on all plans: ChatGPT, AI Mode, AIO, Copilot, Gemini, Naver. **Only 3 active models below Enterprise** [5]. | **Perplexity and Claude are Enterprise-only** [5]. Only 3 of the core models run at once. | CSV on all plans. API from Pro. Data Studio (Looker) connector from Advanced [5]. | Currency symbol "$" with no code stated [5]. Claude is listed as "Claude Sonnet 4 (API)," which is API-sampled [5]. No trial stated. |
| **Semrush AI Visibility Toolkit** | $99/mo per domain, with extra domains $99 each. No free trial [6]. Also bundled in Semrush One plans: Starter $199 ($165 annual) with 50 prompts; Pro+ $299 ($248) with 100 [7]. | 25 (Toolkit); +50 for $60/mo [6] | ChatGPT and Google AI Mode confirmed in the KB. Gemini appears in a promo line [6]. The pricing page shows "Google Search, ChatGPT, Perplexity, Gemini & more" [7]. | Claude and Copilot **not confirmed** [6]. AIO not explicitly listed in the KB. | CSV export, 1,000 rows, 10 exports/day [6]. No Toolkit API described [6]. | Engine list is vague. It earns its place mainly if MTM wants a Semrush SEO suite anyway. |
| **Ahrefs Brand Radar** | Needs an Ahrefs base plan: Lite $129 / Standard $249 / Advanced $449 / Enterprise $1,499 per month [8]. Brand Radar AI index add-on from $199/mo [8][9]. Custom-prompt packs: Basic $50 (2,500 checks), Growth $100 (7,000), Scale $250 (25,000) [8]. | Lite includes 5 prompts / 150 checks; beyond that, buy packs [8][9] | Index: AIO, AI Mode, ChatGPT, Perplexity, Gemini, Copilot. Custom Prompts: the same plus Claude [9]. | None for Custom Prompts. Grok is not mentioned [9]. | The page mentions export (testimonial). No Brand Radar API described; the SEO API is separate [9]. | Billing per check (prompt × platform × location). Claude uses 8 checks per update [9]. Strongest market-wide index for competitive benchmarking. **The $699 figure is unexplained**; see the conflicts below. |
| **Otterly.AI** | Lite $29 / Standard $189 / Premium $489 per month, or $25 / $160 / $422 on the discounted (likely annual) toggle. Enterprise custom [10]. | 15 / 100 / 400 [10] | Base on all plans: ChatGPT, AIO, Perplexity, Copilot. Paid add-ons: AI Mode ($59/mo on Standard), Gemini ($59), Claude ($109) [10]. | None once add-ons are bought | Reports and export on all plans. Looker Studio connector from Standard. **API from Standard (2,000 requests/mo)**. MCP from Standard [10]. | Monthly, cancel anytime [10]. **Full 7-engine coverage on Standard costs about $416/mo monthly** ($189+$59+$59+$109), or about $353/mo on annual add-on pricing (my calculation from [10]). No managed strategy service. |
| **Profound** | Free 7-day trial, then **Enterprise custom only** [11]. An "Agency Growth" self-serve plan exists, but its price isn't shown [11]. | Trial: 50 prompts daily for 7 days [11] | Trial: ChatGPT, Gemini, AIO. Enterprise: up to 9, including ChatGPT, Perplexity, AI Mode, Gemini, Copilot, Claude, AIO, DeepSeek, Exa [11]. | None at Enterprise | Trial: **no exports, no API**. Enterprise: CSV, JSON, API [11]. | Enterprise-priced. The scout's AWS Marketplace figure ($100K/yr package) was not re-checked. Broadest coverage, but not a mid-market buy. |
| **Bing Webmaster Tools: AI Performance** | Free (no cost mentioned) [12] | Not applicable (first-party) | Microsoft Copilot, Bing AI summaries, select partner integrations [12] | All non-Microsoft engines | Not mentioned [12] | **Public Preview** since Feb 10, 2026 [12]. Shows total citations, cited pages, sampled "grounding queries" and page-level citations. **No clicks** [12]. The only first-party AI citation data found, and worth enabling now. |

## Conflicts the scouts flagged, re-verified

1. **HubSpot AEO prompt limits: still inconsistent across HubSpot's own pages. Unresolved.**
   - **Standalone: 25 prompts.** The product page says "Includes 25 prompts — buy more anytime" [1]. The Marketing pricing page says "Track 25 prompts across 3 answer engines daily. Purchase additional prompts anytime" [2]. **VERIFIED**
   - **Marketing Hub Pro/Enterprise:** The pricing page says "Get started with 50 prompts, each run daily across 3 engines, for 5,000 answers per month" [2]. The other product page says these tiers "start with a set of 25-50 prompts" and "there's no limit to how many prompts you can add" [13]. Stream Creative (a HubSpot partner, Apr 14, 2026) says Pro 25 / Enterprise 50, with add-on packs of 10 prompts [3]. The scout's knowledge-base figure (Pro 50 / Ent 100) could not be re-fetched (KB URLs returned 404). **Best current reading: 50 prompts included in Pro/Enterprise per the live pricing page [2], with more purchasable.** UNVERIFIED until Allie checks MTM's portal (Settings → AEO → usage).
   - **Trial:** The product page offers a free trial, no card needed, that tracks 25 prompts [1]. Stream Creative said 10 prompts, ChatGPT only, for 28 days, as of April [3]. The trial has probably changed since April. UNVERIFIED
   - **Engines:** Every public page says **ChatGPT, Gemini, Perplexity** [1][2][13]. But the HubSpot connector Claude uses in this session accepts **CLAUDE, GOOGLE_AI_MODE and GOOGLE_AI_OVERVIEWS** as assistant filters, with model IDs such as CLAUDE_5_SONNET (observed in the tool schema on 2026-11-03). That suggests wider coverage is live or coming, but it is **UNVERIFIED**. The call to MTM's portal failed on permissions, so I couldn't confirm what MTM's portal actually returns.
   - **Beta:** Yes, it is labeled "AEO (Beta)" [1][13].

2. **Which Peec tier includes Perplexity: only Enterprise. VERIFIED.** On the live pricing page, Perplexity appears only in the Enterprise column, and Claude ("Claude Sonnet 4 (API)") likewise [5]. Starter, Pro and Advanced run 3 active models chosen from ChatGPT, AI Mode, AIO, Copilot, Gemini and Naver [5].

3. **Ahrefs at $699: not a current published tier. Treat it as stale or unexplained.** The Brand Radar page still shows the text "$699/MO FOR ALL MODELS" next to Custom Prompts, with no explanation [9]. The live Ahrefs pricing page shows no $699 or $398 figure. Brand Radar AI starts at $199/mo, and custom prompts are sold in check packs of $50 / $100 / $250 [8]. Ahrefs restructured this pricing at least twice in 2026 (per the lean scout). **Do not quote $699 to the CEO.** The realistic MTM cost is:
   - **Custom prompts only:** Lite $129 plus a Growth or Scale pack ($100–$250) = **about $229–$379/mo**, for roughly 50 prompts daily across 6–7 engines. Claude's 8-checks-per-update rule pushes this toward the Scale pack.
   - **With the market-wide index:** add $199, for **about $428–$578/mo**. My calculation from [8][9].

4. **Profound Starter: no longer exists. VERIFIED.** The live pricing page lists only a free Trial and Enterprise (custom) [11]. PricingSaaS logged on Sep 21, 2026: "Profound kills $99 and $399 paid tiers for a single free trial plan." On Sep 28 the trial grew to 50 prompts run daily for 7 days, across ChatGPT, Gemini and AIO [14]. The $99 Starter in criteria.md is **stale**.

## What MTM would actually pay for full coverage (monthly, self-serve)

| Option | ~Cost/mo | Covers all 7 engines? | Data MTM owns/exports |
|---|---|---|---|
| HubSpot AEO (standalone) | $45–$50 | No (3 public) | Stays in MTM's HubSpot; export method not documented |
| Peec Starter–Advanced | $95–$495 | No (3 active at a time; no Perplexity or Claude) | CSV all plans; API from Pro |
| Semrush AI Toolkit | $99 per domain | Unclear | CSV (1,000-row cap) |
| Scrunch Starter / Growth | $250–$500 | No (no Copilot) | API Enterprise-only |
| Ahrefs Lite + prompt pack | ~$229–$379 (+$199 for index) | Yes on Custom Prompts | Export yes; no Brand Radar API |
| **Otterly Standard + 3 add-ons** | **~$353–$416** | **Yes** | **CSV, Looker connector, API, MCP** |
| Profound | Enterprise only | Yes | CSV/JSON/API (Enterprise) |
| Bing AI Performance | Free | Copilot/Bing only | Not mentioned |

## Measurement caveats that apply to every tool
- **API vs. app:**
  - Peec labels its Claude feed "(API)" [5].
  - No vendor page I read states whether the other engines are sampled through the real app or through the API.
  - criteria.md [20] shows API and app results can differ sharply.
  - Ask every vendor this question in writing.
- **Run counts:** Every tool here runs each prompt about once a day per engine [2][5][9][11]. A month of daily runs gives about 30 samples per prompt per engine. That's enough for an appearance-rate figure if it's reported as a rate over the period, not as a daily "rank" (criteria [19]).
- **No tool is ground truth.** They disagree with each other (criteria [19][20]). Pick one primary tool, keep it stable and reconcile it with MTM's internal tracker. Don't switch tools mid-year.
- **The 49-prompt baseline is not in hand.** Any tool starts a new baseline. Size the prompt allowance at about 50 or more so MTM can rebuild a comparable set, plus 4 Degree prompts if tracked separately.

## Buyer's read for MTM (inference, not measured)
1. **Turn on now, at no cost:**
   - Bing AI Performance [12].
   - Confirm HubSpot AEO status and limits in MTM's portal [1][2]. This needs Allie or a HubSpot admin, because the connector lacks AEO permission.
2. **If one paid tool is needed for full coverage on a mid-market budget:** Otterly Standard with the AI Mode, Gemini and Claude add-ons. It is the cheapest option that covers all 7 engines, includes an API for MTM's internal tracker and can be cancelled monthly [10]. Ahrefs Lite plus a prompt pack is the stronger choice if competitive benchmarking against the market index matters more [8][9].
3. **Peec** is the cleanest exporter, but its 3-model cap and Enterprise-only Perplexity make it a poor fit unless MTM accepts partial coverage [5].
4. **Scrunch** has good coverage and strategy reviews, but misses Copilot and locks its API to Enterprise [4].
5. **Profound** is out of scope below Enterprise [11].
6. **Whatever a partner uses:** require the account, prompts and raw responses to sit in an MTM-owned login.

## Sources
1. HubSpot AEO product page: https://www.hubspot.com/products/aeo
2. HubSpot Marketing Hub pricing page (AEO box and Agent Hub table): https://www.hubspot.com/pricing/marketing
3. Stream Creative (HubSpot partner), "HubSpot AEO pricing and overview," updated Apr 14, 2026: https://www.streamcreative.com/hubspot-aeo-pricing-and-overview
4. Scrunch pricing: https://www.scrunch.com/pricing
5. Peec AI pricing: https://peec.ai/pricing
6. Semrush KB, AI Visibility Toolkit: https://www.semrush.com/kb/1493-ai-toolkit
7. Semrush pricing: https://www.semrush.com/pricing/
8. Ahrefs pricing: https://ahrefs.com/pricing
9. Ahrefs Brand Radar: https://ahrefs.com/brand-radar
10. Otterly.AI pricing: https://otterly.ai/pricing
11. Profound pricing: https://www.tryprofound.com/pricing
12. Bing Webmaster Blog, "Introducing AI Performance in Bing Webmaster Tools (Public Preview)," Feb 10, 2026: https://blogs.bing.com/webmaster/February-2026/Introducing-AI-Performance-in-Bing-Webmaster-Tools-Public-Preview
13. HubSpot Marketing AEO page: https://www.hubspot.com/products/marketing/aeo
14. PricingSaaS, Profound pricing history (captured Nov 2, 2026): https://pricingsaas.com/companies/tryprofound
15. Rankability (competitor), HubSpot AEO review, Jun 23, 2026: https://www.rankability.com/blog/hubspot-aeo-review/ (corroborates 25 standalone prompts and 3 engines)
