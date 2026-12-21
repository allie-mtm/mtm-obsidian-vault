# DEJAN AI — founder-led Australian AI-search lab; deepest retrieval and grounding research found
Scores: [4, 5, 4, 3, 2, 4, 3, 3] → 80+100+60+45+20+40+15+15 = **375/500** · Gate: **Flag** (its outreach method uses AI-written placements, some of them paid, and screens them through a "paid link detector" so the link can't be identified as paid. There is no rel=sponsored or disclosure policy. This must be cleared in writing.)
Type: technical strategy lead plus measurement, with in-house outreach and PR

## Snapshot
- **Who and where.** DEJAN (DEJAN SEO Pty Ltd), registered in Brisbane, with staff in Brisbane, Melbourne, Sydney and Perth. Works with "clients worldwide" [1][3]. Operating since 2008, now rebuilt around AI search (scout-practitioners).
- **Size.** 14 named staff [1]:
  - Dan Petrovic (Founder & AI SEO).
  - Mike Jolly (Director of Strategy).
  - Martin Reed and Dragan Grubacki (Technical SEO).
  - Bianca Hall (Public Relations).
  - Finn Arrowsmith (Outreach).
  - Josip Ivanovic (Developer).
  - Several senior SEOs.
- **Own tooling.** app.dejan.ai, with a Grounding Inspector, an Optimizer, Citation Mining, an outreach workflow and fan-out heatmaps [4][5] (self-reported).

## Why they're cutting edge
- **Research cadence (self-reported).** No other firm checked publishes on retrieval internals this often [2]:
  - Nov 2: two posts, one of them a new sentiment-classification model.
  - Oct 28: Knowledge Graph facts sent to AI Mode as uncited "Biography" results.
  - Oct 20: a Grounding Snippet Ablation tool.
  - Oct 8: Chrome DecisionModel.
  - Sep 24: "Fanout Vectors."
  - Sep 16: "Fanout V2."
  - Sep 15: parametric memory vs grounding in brand ordering.
  - Aug 25: 196,692 OpenAI fan-out queries captured (scout).
  - Aug 15: a crawler census. Google, Anthropic and OpenAI crawlers fetched robots.txt 1,150 times and llms.txt 4 times (0 from OpenAI) in a 30-day window that held only 20 days of logs, since logging began Jul 27 [2] (corrected in fact-check).
- **Measurement design (self-reported) [4]:**
  - Tracks canonical "core entities" rather than freestyle synthetic prompts, using one fixed probe prompt.
  - Takes up to 100 samples per brand-entity pair.
  - Reports share of answers, not single answers: "one answer is one sample."
  - Runs a parametric baseline with web search off.
  - Covers Google, OpenAI and Anthropic with web search on.
- **Retrieval tooling built in-house.** Grounding inspector, page grounding optimizer, citation mining, and LinkBERT and 200k wiki-embedding datasets released openly [4][5] (self-reported).
- **Recognition is mostly self-reported, but some is real.**
  - Has a Search Engine Land author page, with a column dated Mar 13, 2025 [6] (independent byline).
  - Talks at Ahrefs Evolve, Semrush Spotlight (2025 Amsterdam keynote) and SEO Week, per its own bio [3][7] (self-reported).
  - Its bio says SEL "routinely" cites its research. **I found no recent independent SEL, SEJ or SER news coverage in 3 searches (not found).**

## What they'd do for MTM
- **A$5K Strategic AI Search Audit.** A baseline across AI Overviews, ChatGPT and Perplexity, isolated by market [1].
- **Entity mapping and content work.** Maps MTM's core entities (end dump, dump trailer, side dump…) to pages, mines citations, and runs Content Optimizer sessions to fix grounding gaps. This is the same playbook as the OWAYO case [8].
- **Specs for Cultivate.** Crawler-access and machine-readable fixes as specs Cultivate can implement. The Cloudflare and crawler-census work is in-house [1][2]. llms.txt is one line item, not the core offer [1].
- **Off-site work.** Citation mining, then outreach and PR by Bianca Hall and Finn Arrowsmith [1][5]. The placement method needs a gate check (below).

## Price & terms
- Strategic AI Search Audit: **A$5,000 one-time**. AI Search Vulnerability Audit: also A$5,000 [1] (self-reported, published).
- Commercial AI SEO Retainer: **from A$5,000/mo** (about US$3.3K; exchange rate not checked). Enterprise "Model Steering" is priced custom [1].
- A free analysis form offers "United States" as a target market [1].
- **Term, minimum and exit: not published.** Pricing is in AUD, plus GST for Australian firms [1].

## Proof
- **The OWAYO conflict is RESOLVED: two different windows of the same engagement, with one leftover inconsistency.**
  - The case-studies page reports monthly averages from **Mar 19 to Jul 29, 2026**: mention share 1.5% (Mar) → 3.8% (Apr) → 5.2% → 6.5% → **8.0% (Jul)**. Average position fell to 2.9. 28 of 31 entities improved. The share of answers naming OWAYO rose from 21% to 52% [8].
  - The homepage table is a **point-to-point snapshot from Apr 15 to May 31**: 2.06% → 4.37%, which is the "+112%" figure [1]. The FAQ's "1.5% to 8.0% over four months" is the full window [1][8]. These are not contradictory.
  - **Leftover inconsistency:** both windows claim the same "6,776 tracked AI answers" [1][8]. Ask which window that count belongs to.
  - The source is DEJAN's own "AI Rank" tracker; Search Console was not used [8]. All of this is self-reported.
- **Other cases.** Four SEO cases with percentages but no dates or names: +60% revenue YoY, +139% revenue YoY and others [8] (self-reported).
- **Client names.** Logos (Atlassian, Zendesk, Xero, Expedia) appear per the scout, not tied to results. **No US client is named** on the about or case pages [3][8].
- **Clutch or G2 reviews:** not checked. No independent client review found.

## Strengths
- The most original retrieval, grounding and fan-out research in the market, published weekly in 2026 [2].
- The most defensible sampling design published by any firm reviewed: up to 100 samples, share-based reporting, and a parametric-vs-grounded split [4].
- A published, mid-market-reachable price with a A$5K entry audit [1].

## Watch-outs
- **Gate issue: the paid-placement method.**
  - The outreach post says "the red team… writes the article and places your link. The blue team is our paid link detector… If it finds it, the article is discarded."
  - It also says "Paying to lubricate a deal is fine in certain commercial contexts, though never on listicles." (full sentence; corrected in fact-check)
  - Counterweight: the same post quotes Anthropic's usage policy against content that would "Misrepresent or intentionally conceal the sponsorship of content or messaging" and treats concealed paid placements as a risk. The post does not say outright that it hides paid links; the concern is that the detector keeps only articles where the paid link can't be spotted (corrected in fact-check).
  - Paid links are therefore engineered so they can't be detected as paid, and no rel=sponsored or disclosure policy is stated [5].
  - That is undisclosed paid-link work (a Google spam-policy risk) and AI-written placement content.
- **Measurement gaps.**
  - Tracker engines are Google, OpenAI and Anthropic [4]. Perplexity is in the audit [1], but Gemini app, Copilot and an AI Mode vs AI Overviews split are not stated.
  - Whether answers come from the API or the app is not stated [4].
  - Raw data export: not found.
- **Practical gaps.**
  - Australian team: no US office or named US client, and time-zone handling is not stated anywhere [3] (not found).
  - Proof is self-reported only.
  - The site publishes a "Best AI SEO Agencies in 2026" list that profiles its own founder first [9]. It is not used as proof, but note it.

## Questions to ask them on the intro call
1. Your outreach post says the red team writes the article and places the link, and the blue team discards anything detectable as paid. For MTM, will every paid placement carry rel=sponsored and a visible disclosure? Will you commit in writing to no undisclosed paid links and no AI-written placement articles?
2. Does app.dejan.ai query engines through the API or the consumer apps? Does it track AI Mode separately from AI Overviews, and does it cover the Gemini app, Perplexity and Copilot? Can MTM export raw answer-level samples?
3. You have no US office and no named US client. Which US clients do you serve today, who would be MTM's day-to-day lead, and what Central-time meeting overlap do you guarantee? Also, which OWAYO window do the 6,776 answers belong to?

## Sources
1. https://dejan.ai/ (homepage: services, pricing, team, OWAYO table, FAQ). Fetched 2026-11-06.
2. https://dejan.ai/blog/ (post list with dates, Jul–Nov 2026). Crawler census: https://dejan.ai/blog/crawler-census-robots-llms-okf/ (Aug 15, 2026). Fetched 2026-11-06.
3. https://dejan.ai/about-us/ (locations, "clients worldwide", talks). Fetched 2026-11-06.
4. https://dejan.ai/blog/prompt-tracking/ ("Why we don't do prompt tracking", Oct 4, 2026). Fetched 2026-11-06.
5. https://dejan.ai/blog/outreach/ ("Link Building & Outreach for AI Search", Oct 6, 2026). Fetched 2026-11-06.
6. https://searchengineland.com/author/dan-petrovic (SEL author page; column dated Mar 13, 2025). Via search, 2026-11-06.
7. https://dejan.ai/dan-petrovic (bio: 2025 Semrush keynote). Via search, 2026-11-06.
8. https://dejan.ai/case-studies/ (OWAYO monthly table, Mar 19–Jul 29, 2026, and method). Fetched 2026-11-06.
9. https://dejan.ai/best-ai-seo-agencies/ (undated, 2026). Fetched 2026-11-06.
