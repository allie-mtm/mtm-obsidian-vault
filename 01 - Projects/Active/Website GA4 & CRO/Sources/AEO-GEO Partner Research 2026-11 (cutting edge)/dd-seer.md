# Seer Interactive — research-heavy AI-search measurement and strategy shop (Wil Reynolds)
Scores: [5, 4, 4, 2, 2, 3, 3, 3] → 350/500 · Gate: Pass (no red flags found; Wil Reynolds publicly warns against "silver bullet" GEO claims [1])
Type: technical strategy lead + measurement specialist (needs a separate PR partner)

## Snapshot
- Philadelphia digital agency, founded 2002, 50–249 staff; Clutch lists a $10K+ minimum and $200–300/hr [5] (independent).
- Key people: Wil Reynolds (Founder/CEO); Alisa Scharf (Chief AI Officer); John Lovett (VP Analytics); Nick Haigler (R&D Lead); Chad Gingrich (Sr. Mgr SEO); Alex Ramadan (Sr. Mgr Technical SEO) [1][4][6][7] (self-reported).
- Claims 130+ enterprise clients and 92% retention, and says 15% of its own inbound conversions since Jan 2025 came via LLMs [1] (self-reported).

## Why they're cutting edge
- **Independent press coverage of original research.** SEL covered its AIO CTR studies in Nov 2025 (3,119 queries, 42 orgs) and Apr 2026 (53 brands, 5.47M queries) [8][9]. SEJ also covered them [10]. SEL featured its AI-metadata experiment on Aug 20 2026 [2]. Inc. (Oct 21 2026) and Forbes (Oct 12 2026) cited Seer research [2]. Independent.
- **Large, pre-registered AI-visibility study.** "GEO Olympics" (Apr 27 2026): 231,347+ responses across 7 platforms over 52 days, with 5 hypotheses and thresholds set before data collection. Wikipedia 7-day views were the top predictor (rho 0.81). Third-party, news and Reddit sources mattered more on judgment queries. Runs per prompt not stated [3] (self-reported).
- **Variance-aware measurement.** SeerSonar (Oct 13 2026) re-runs 625 fixed prompts in ChatGPT about every 3 days, 50K+ responses so far. It scores 0–100 volatility between back-to-back runs and weights cited-source change most heavily (about 50%). The prompt set includes an Industrial & Manufacturing slice. ChatGPT only; API vs app not stated [4] (self-reported). Its fan-out research covered 617 prompts, plus a single prompt re-run 30 times [1] (corrected in fact-check).
- **Crawler / Cloudflare / WAF work: yes, as published know-how, but it is not a listed service.**
  - Aug 7 2026 post: separates GPTBot (training) from OAI-SearchBot (search) and ChatGPT-User / Perplexity-User (user-initiated, which don't reliably honor robots.txt). Names Cloudflare AI Audit and Cloudflare-level blocking, and says WAF/server rules are the only reliable control for live retrieval. Recommends a test-then-monitor-logs 30–90 day approach [6] (self-reported).
  - May 2025 log-file method: compares OpenAI bot status codes with Googlebot's and maps crawl volume against schema gaps. It does not cover Cloudflare or CDN logs [7].
  - Posts document that GPTBot and ClaudeBot don't execute JavaScript (rendering risk) [11].
  - "AI Log File Analysis" is listed as a GEO deliverable [1].
- **Retrieval mechanics.** Its ChatGPT 5.5 study found fan-out sub-queries "increasingly contain brand names" [1] (self-reported). No embeddings or vector work found.

## What they'd do for MTM
- A diagnostic first: prompt development and tracking plan, AI citation and source analysis, AI log-file analysis, and an AI Readiness Assessment [1].
- Scrunch tracking included, with no separate procurement [1]. AI-referral conversion analysis and Looker Studio dashboards [1].
- A structured test framework and test-prioritization matrix: run controlled tests rather than "best practices" [1].
- Crawler and bot-access review (GPTBot / OAI-SearchBot / ChatGPT-User, Cloudflare rules) based on its published method [6][7]. Ask whether this comes as a formal spec for Cultivate.

## Price & terms
- **Diagnostic price: not published.** The GEO page says many clients start with a diagnostic phase and need not commit to "a 12-month program" [1]. A web search turned up no published diagnostic price [12].
- **Minimum:** Clutch lists $10K+ minimum and $200–300/hr [5] (independent directory; set by the firm).
- Reviewed project sizes on Clutch run $10K–$49,999 up to $50K–$199,999 [5].
- Term, exit and retainer levels: not published.

## Proof
- Clutch: 3.8/5 from 4 reviews. The newest is Dec 10 2025 (Drexel School of Education, which said "Seer has also helped us stand out in AI overview") [5] (independent, thin).
- Named client AI-visibility results: not found [1].
- Its research and press coverage are strong, but they are evidence of method, not client outcomes [2][8][9].

## Strengths / Watch-outs
- **Strengths:**
  - The most independently covered original research in the set.
  - The only firm measuring answer volatility across repeated runs.
  - A test-first, anti-silver-bullet stance, with published Cloudflare, WAF and bot-taxonomy know-how.
- **Watch-outs:**
  - **No PR or earned-media service, and no PR partner found**. A search for a PR partnership returned nothing [1][13].
  - Enterprise orientation, no named AI-visibility client results, and a thin Clutch footprint.
  - SeerSonar is ChatGPT only. Raw data export to the client is not stated.

## Questions to ask them on the intro call
1. What does the diagnostic cost and include, and will it deliver a written Cloudflare/WAF and bot-access spec (GPTBot vs OAI-SearchBot vs ChatGPT-User) that Cultivate can implement?
2. In client tracking via Scrunch, how many runs per prompt do you use, do you split AI Mode from AIO, and do we get the raw response export, not only dashboards?
3. You don't sell PR. Which earned-media partner do you hand off to, and how do you measure whether those placements move AI citations?

## Sources
1. Seer, GEO page: https://www.seerinteractive.com/generative-engine-optimization (accessed 2026-11-06)
2. Seer news page (items Aug 19–Oct 21 2026): https://www.seerinteractive.com/news (accessed 2026-11-06)
3. Seer, "What AI thinks about your brand is already written" (GEO Olympics), Apr 27 2026: https://www.seerinteractive.com/insights/what-ai-thinks-about-your-brand-is-already-written
4. Seer, "Introducing SeerSonar," Oct 13 2026: https://www.seerinteractive.com/news/introducing-seersonar
5. Clutch, Seer Interactive: https://clutch.co/profile/seer-interactive (accessed 2026-11-06)
6. Seer, "Do LLMs Respect robots.txt?" (Chad Gingrich), Aug 7 2026: https://www.seerinteractive.com/insights/do-llms-respect-robotstxt
7. Seer, "Are Log Files the New Impressions?" (Ramadan, Haigler), May 13 2025: https://www.seerinteractive.com/insights/are-log-files-the-new-impressions-how-were-tracking-ai-visibility
8. SEL, AIO CTR drop study, Nov 2025: https://searchengineland.com/google-ai-overviews-drive-drop-organic-paid-ctr-464212
9. SEL, AIO CTR recovery study, Apr 2026: https://searchengineland.com/google-ai-overviews-ctr-recovery-study-475566
10. SEJ, "AI Overview CTR Fell 61%, But Clicks Didn't Collapse": https://www.searchenginejournal.com/ai-overview-ctr-fell-61-but-clicks-didnt-collapse/572993/
11. Seer, "The New Analytics Blind Spot: AI Traffic & AI Agents": https://www.seerinteractive.com/insights/how-will-you-know-when-open-ais-operator-agent-hits-your-website (date not checked)
12. Web search for Seer diagnostic pricing, 2026-11-06: no Seer figure found
13. Web search for "Seer Interactive digital PR partner," 2026-11-06: no partnership found
