# What an AEO/GEO Partner Must Be Good At: Evidence-Based Evaluation Criteria for MTM

Researched 2026-11-03. Source numbers in [brackets] refer to the Sources list at the end.

**How to read the evidence labels.**
- **PRIMARY**: the original study, or Google or Microsoft documentation, read directly.
- **VENDOR-RESEARCH**: primary data from a company that sells AI-visibility tools or services. That is a conflict of interest, so treat it as directional.
- **SECONDARY**: reported by trade press or a blog. I did not reach the original.
- **UNVERIFIED**: one source only, or the sources conflict.

Most quantitative GEO research comes from tool vendors such as Ahrefs, Semrush, Profound, Peec and Gumshoe. No neutral standards body publishes this data. Weight the findings with that in mind.

---

## Key Findings (with citations)

### 1. What drives brand mentions and citations in AI answers (2025–2026)

**a. Off-site brand mentions are the strongest measured correlate of AI visibility. Backlinks are a weak one.**
- Ahrefs (May 26, 2025) studied 75,000 brands in Google AI Overviews. [1] VENDOR-RESEARCH.
  - Brand web mentions had a correlation of 0.664 with AI Overview visibility.
  - Branded anchors scored 0.527, branded search volume 0.392, and backlinks only 0.218.
  - Paid-search signals were weak, at about 0.22.
  - Brands in the top quartile for web mentions averaged 169 AI Overview mentions. The next quartile averaged 14.
  - 26% of brands had zero AI Overview mentions.
  - These are correlations, not proof of cause.
- Lily Ray (June 17, 2026) tracked 100 B2B "best X" prompts in AI Overviews. [2] PRIMARY, small sample.
  - The brands that AI Overviews recommended consistently had more referring domains, higher domain ratings and more brand mentions than the brands that were cited but not recommended.
- Google's own AI-optimization guide (May 15, 2026) says AI features draw on what blogs, videos and forums say about brands. [3] PRIMARY.
  - It also says "seeking inauthentic mentions is not very effective," because ranking systems prioritize quality and other systems block spam.

**b. Each engine relies on different third-party sources, so no single channel covers all of them.**
- Profound analyzed 680 million citations from August 2024 to June 2025 (published June 5, 2025, updated August 2025). [4] VENDOR-RESEARCH. The numbers below are each source's share of the platform's top-10 cited domains:
  - **ChatGPT:** Wikipedia had 47.9% (7.8% of all citations) and Reddit 11.3%.
  - **Perplexity:** Reddit had 46.7% and YouTube 13.9%.
  - **Google AI Overviews** were the most spread out: Reddit 21.0%, YouTube 18.8%, Quora 14.3%, LinkedIn 13.0%.
- These shares move fast. Several trackers reported that Reddit and Wikipedia citations in ChatGPT dropped sharply in mid-September 2025. [5] SECONDARY/UNVERIFIED: the size of the drop varies by tracker (Semrush, Similarweb and Promptwatch all report different numbers).
- Ahrefs (December 2025) found that Google AI Mode and AI Overviews cite the same URLs only 13.7% of the time, even though their answers are about 86% semantically similar. [6] VENDOR-RESEARCH. SE Ranking separately found about 10.7% URL overlap. [6] SECONDARY.
- **Implication:** AI Overviews and AI Mode have to be tracked as separate engines.

**c. Organic search strength flows through to AI citations.**
- Lily Ray (February 17, 2026) followed 11 site subfolders hit by a Google update in January 2026. [7] PRIMARY, small sample.
  - Organic traffic fell an average of 26.7%.
  - AI citations fell an average of 22.5% across engines.
  - Google AI Mode fell 23.8% and ChatGPT 27.8%.
  - Perplexity mostly held steady: 7 of the 11 subfolders actually grew.
- **Implication:** an SEO foundation is a prerequisite for GEO, not a substitute for it.
- Google says AEO and GEO are "still SEO" and that its AI features run on its core ranking systems. [3][8] PRIMARY.

**d. Schema markup is useful hygiene, not a lever for citations.**
- Google states that no special schema.org markup is required for its AI features. [3][8] PRIMARY.
- Ahrefs (May 2026) ran a controlled test on 1,885 pages that added JSON-LD markup. [9] VENDOR-RESEARCH, reported via Search Engine Journal.
  - It found no meaningful citation lift: ChatGPT +2.2%, AI Mode +2.4%, AI Overviews −4.6%.
  - The test only covered pages that were already being cited heavily.
- Correlation studies do show that cited pages carry schema more often. [9][10] SECONDARY. The likely reason is that well-run sites do both.

**e. On-site content: substance, specificity and evidence help. Format gimmicks don't.**
- The KDD 2024 GEO paper (Aggarwal et al., Princeton/IIT Delhi, arXiv 2311.09735) found that adding citations, quotations and statistics raised a page's visibility in generative answers by up to 40% in its benchmark, and up to 37% on live Perplexity. [11] PRIMARY, academic.
  - Keyword stuffing did not help.
  - Results varied by domain.
  - The tests used 2023-era engines, so treat them as directional.
- Google's May 2026 guide calls llms.txt, content "chunking" and AI-specific rewriting unnecessary. [3] PRIMARY. It stresses "non-commodity" content with unique insight.
- Semrush's manufacturing study (September 8, 2026) found that generic summaries get cited without getting clicks. [12] VENDOR-RESEARCH.
  - Specific, original pages with a clear next step earn the visits.

**f. Fresher content has a modest edge.**
- Ahrefs (July 28, 2025) analyzed 17 million citations. [13] VENDOR-RESEARCH.
  - Pages cited by AI assistants averaged 1,064 days old, against 1,432 days for organic results, which makes them about 25.7% fresher.
  - ChatGPT showed the strongest preference for recent pages.
  - AI Overviews cited slightly older pages than organic results did.
  - Ahrefs warns that updating low-quality pages gives "no magic" lift.

**g. Crawler access is a binary failure point.**
- Since July 1, 2025, Cloudflare blocks known AI crawlers by default on new domains. [14] PRIMARY.
- OpenAI documents separate bots: OAI-SearchBot for ChatGPT search, GPTBot for training and ChatGPT-User for live fetches. [15] PRIMARY.
- Blocking the search or user bots removes a site from live AI answers. Blocking the training bots does not.
- Google AI features require pages to be indexed and eligible for snippets. [3] PRIMARY.
- **Implication:** a partner must audit robots.txt, CDN and WAF bot rules on the WordPress/Cultivate stack.

**h. Being cited is not the same as being recommended.**
- In Lily Ray's June 2026 study, a brand's own "best X" listicle was cited but the brand was left out of the recommendation in 69% of cases (224 of 323 citations). [2] PRIMARY.
- Semrush's manufacturing data shows the same split. [12] VENDOR-RESEARCH.
  - Legacy brands such as 3M, John Deere and Boeing lead in mentions.
  - Directories and distributors lead in citations.
  - Only 2 domains appeared in both top-15 lists.

### 2. How B2B and industrial differs from consumer

- **Industrial citations come from a different set of sites.** In Semrush's manufacturing study (January–July 2026 data, published September 2026), the most-cited domains for manufacturing queries were mostly directories, distributors, marketplaces and reference sites. [12] VENDOR-RESEARCH.
  - Directories: thomasnet.com, thebluebook.com (a construction directory), globalspec.com.
  - Distributors: grainger.com, rs-online.com.
  - Marketplace: made-in-china.com.
  - Reference site: engineerfix.com.
  - Manufacturers held only 4 of the top 15 citation slots.
  - Semrush's advice is to identify the domains AI cites in your niche and build relationships with them.
- **AI referral traffic to manufacturers is still tiny, but AI Overviews are everywhere.** [12] VENDOR-RESEARCH.
  - AI assistants plus AI Mode sent 0.48% of sessions to manufacturing sites.
  - Direct traffic was 56.65% and organic 22.28%.
  - AI Overviews appeared on 57% of tracked manufacturing search volume, up from 38% in January.
  - Semrush notes that AI influence tends to show up later as direct or branded traffic, which analytics cannot attribute to AI.
- **Industrial brands score lowest on AI visibility.**
  - Zen Media's industrial-automation benchmark (1,000 prompts across 4 engines) found the top 100 vendors averaged 4% visibility, with Siemens leading at 21%. [16] VENDOR-RESEARCH.
  - Another benchmark ranked industrial and manufacturing companies lowest on visibility, below tech and professional services. [16] SECONDARY.
- **B2B buyers use AI to build shortlists, then verify what it tells them.**
  - G2 surveyed 1,169 B2B decision-makers in April 2025. AI chatbots (17%) and review sites (15%) were the top two sources shaping vendor shortlists. [17] SECONDARY (press release).
  - Responsive (October 2025) found that generative AI has overtaken search for about a quarter of B2B buyers. [17] SECONDARY.
  - TrustRadius 2026 found that 72% of buyers always or very often fact-check AI output. [17] SECONDARY.
  - **Implication:** the third-party proof that AI cites (reviews, trade press, distributor and dealer pages) is also what buyers use to check it.
- **No evidence was found specifically for semi trailers, end dumps or heavy-equipment trailers.** The nearest proxies are the manufacturing and industrial studies above. Nobody has measured which domains AI cites for trailer queries. MTM's own audit, or the partner's, will have to establish that.
- **B2B "best X" queries are where listicle manipulation is concentrated.** Lily Ray's 2026 studies were all B2B or SaaS. [2][18]

### 3. How reliable is AI-visibility measurement?

- **A single run means almost nothing.**
  - SparkToro and Gumshoe (January 2026) collected 2,961 responses from about 600 volunteers across ChatGPT, Claude and Google AI. [19] SECONDARY; Gumshoe sells tracking.
  - Fewer than 1 in 100 runs returned the same brand list, and fewer than 1 in 1,000 returned the same list in the same order.
  - The set of brands considered was more stable than their order.
  - The metric that held up was the brand's appearance rate across many runs. Position or "rank" did not.
- **Citations churn even for the same query.** Ahrefs found that 45% of AI Overview citations change between generations. [6] VENDOR-RESEARCH.
- **API results differ from what users see in the app.** [20] SECONDARY; mostly tool vendors.
  - Surfer's 1,000-prompt comparison (August 2025) found only about 8% source overlap between Perplexity's API and its web interface.
  - Other vendors report brand overlap of about 24% and source overlap of about 4% between API and app results.
  - A September 2026 preprint found the ChatGPT and Gemini apps shared only 5.4% of domains for the same query.
  - **Implication:** ask whether a tool samples the real user interface or just the API.
- **First-party data is thin.**
  - Google Search Console mixes AI Overview and AI Mode clicks into overall search totals, with no separate filter. [21] PRIMARY.
  - Bing Webmaster Tools' AI Performance report (public preview since about February 2026) shows Copilot and Bing AI citations, but no clicks. [22] SECONDARY.
- **Citation counts don't predict traffic.**
  - Semrush found no clean correlation between mentions or citations and AI referral traffic in manufacturing. [12]
  - Pew (2025, cited in [2]) found that users clicked a link inside an AI summary in only 1% of visits.

### 4. Red flags and failure modes in GEO agencies (evidence)

- **Self-promotional "best X" listicles.** Lily Ray has documented the risk in a series of posts:
  - **February 3, 2026:** 7 SaaS sites heavy with self-promotional listicles lost 29–49% of their organic visibility between January 21 and February 2, 2026. Glenn Gabe saw 4 of them also lose AI Overview visibility. Google issued no statement, and causation is not proven. [18] PRIMARY.
  - **March 2026:** she reported tracking about 30 sites with the same pattern, including an SEO-agency exact-match domain with 200+ "best" lists that each named the agency itself as the top pick. [23] SECONDARY (Search Engine Roundtable).
  - **June 17, 2026:** self-promotional listicles often hand the recommendation to competitors (the 69% finding). Sites that scaled these pages saw domain-wide losses that accelerated in the May 2026 core update. [2] PRIMARY.
  - **Counterpoint:** Peec AI found that about 11% of AI citations still come from self-promotional listicles. [24] SECONDARY. The tactic still produces citations in the short term.
- **Guaranteed rankings or placements.**
  - Google's "Do you need an SEO?" page (revised June 2026) says "No one can guarantee a #1 ranking on Google." [25] PRIMARY.
  - It warns against claims of a "special relationship" with Google, secretive methods and tools that say they are "approved."
  - It now tells readers to check AEO/GEO advice against Google's generative-AI guidance.
- **Inauthentic mentions, especially Reddit astroturfing.**
  - Google says inauthentic mentions are "not very effective." [3]
  - Reddit is deploying AI detection and human-verification checks against covert brand marketing. A 404 Media report (June 2026) exposed a firm selling AI agents that mass-post promotional content to Reddit for "GEO." [26] SECONDARY.
  - Undisclosed endorsements also raise FTC disclosure risk. [26] SECONDARY.
- **Scaled AI content, fake date refreshes and schema misuse** were all present on the sites that lost visibility in January 2026. [18] PRIMARY.
- **"llms.txt" or "AI markup" sold as a core deliverable.** Google calls these unnecessary for its AI features. [3][8] PRIMARY.
- **Single-run screenshots or "AI rank" reporting** go against the measurement evidence above. [19]

### 5. Pricing and engagement structures (2026)

- **No independent pricing benchmark exists.** Every range found comes from agencies or vendors. [27][28] SECONDARY.
- Reported ranges:
  - **AEO-only retainers:** $2,000–$20,000 a month, with $2,500–$5,000 common for an ongoing program.
  - **Standard GEO retainers:** $3,000–$7,000 a month, usually with a 3-month minimum.
  - **Mid-to-large agencies:** $10,000–$50,000+ a month.
  - **Overall span cited:** $1,500–$50,000 a month.
  - One guide says GEO typically costs 1.5–2× comparable SEO scope. A traditional SEO retainer averages about $2,917 a month in an Ahrefs survey. [27] SECONDARY.
- **Common engagement shapes:**
  - A one-time audit or strategy project.
  - A monthly retainer.
  - Content or PR (earned-mention) programs.
  - A tool license plus advisory hours.
- Tool costs come on top of service fees (see the tools table).

---

## What This Means for MTM

1. **MTM's 43% absence rate is mostly an off-site and entity problem, with content gaps on top.** The evidence points to earned mentions, meaning third-party sites talking about MTM, as the main correlate of AI visibility. [1][2] In manufacturing, AI cites directories, distributors and reference sites more than manufacturers' own sites. [12] A partner that only publishes on mtmtrailers.com will hit a ceiling. MTM needs one that can earn mentions in the sources AI actually cites for trailer and hauling queries. Likely candidates (to be confirmed by research):
   - Trade press.
   - Construction and equipment directories.
   - Dealer pages.
   - Rental and lease marketplaces.
   - YouTube.
   - Owner-operator forums, engaged authentically.
2. **The content gaps (steel vs. aluminum, aggregate hauling) suit an in-house engine, provided it gets the right brief.** The research supports specific, original, evidence-dense content: statistics, quotations, engineering specifics and field data. [11][12][3] MTM's in-house team and AI tooling can produce it. The partner's value is research, prioritization and the off-site work, not volume writing.
3. **The SEO foundation and crawl access come first.** AI citations track organic health. [7] The WordPress site is run by Cultivate, so the partner must be able to audit and specify crawler, CDN and indexing fixes and hand them to Cultivate. [14][15]
4. **Measurement has to be statistically honest and match MTM's own tracker.** MTM is building its own tracker and already has a 49-prompt baseline. The partner's reporting should:
   - sample each prompt many times;
   - read the real app interface, not just the API;
   - report AI Mode and AI Overviews separately;
   - report recommendations separately from citations;
   - tie results to HubSpot, CallRail and GA4 signals, including branded and direct traffic. [6][12][19][20]
5. **No published pricing limits the obvious tactics.** Prompts like "how much does an end dump cost" will be answered from third-party sources. The partner must work within the no-pricing rule, for example with total-cost-of-ownership, lease and rental angles. It should not push MTM to publish prices.
6. **Price sensitivity points to a modular model.** The evidence does not show that full-service retainers beat strategy-plus-in-house setups. With a capable in-house content team, MTM's highest-value spend is likely:
   - earned-mention and PR or citation work;
   - technical and measurement strategy.
   Paying an agency to write content MTM could produce itself is lower value. This is an inference, not a measured result.

---

## Evaluation Framework

Score each criterion from 1 to 5, multiply by its weight, and sum for a total out of 500. Anything in the Red Flags section disqualifies a candidate regardless of score.

| # | Criterion | Weight | Must-have? | What "good" looks like | Evidence tie |
|---|---|---|---|---|---|
| 1 | **Earned-mention and citation-source strategy** (digital PR, trade press, directories, dealer and distributor pages, YouTube, authentic community participation) | 20% | **MUST** | Names the specific domains AI cites for MTM's prompts and has a credible plan to earn real mentions there. Shows examples of earned trade or B2B coverage. | Mentions correlate at 0.664 vs. 0.218 for backlinks [1]. Recommended brands have more mentions [2]. Industrial citations are dominated by directories and distributors [12]. Each engine uses different sources [4]. |
| 2 | **Measurement rigor** | 15% | **MUST** | Runs each prompt many times and reports appearance-rate ranges. Says whether it samples the app or the API. Tracks AI Mode, AI Overviews, ChatGPT, Gemini, Perplexity, Copilot and Claude separately. Reports recommendations separately from citations. Can reconcile with MTM's 49-prompt baseline and internal tracker. Never reports "AI rank #1" from one screenshot. | Fewer than 1 in 100 runs give the same list [19]. 45% citation churn and 13.7% AIO/AI Mode overlap [6]. API and app differ [20]. 69% cited but not recommended [2]. |
| 3 | **Technical SEO and AI-crawler foundation** | 15% | **MUST** | Audits crawler access (robots.txt, CDN/WAF rules for OAI-SearchBot, PerplexityBot and others), indexing, snippet eligibility, JavaScript rendering and Bing presence. Writes fix specs Cultivate can implement. | Google says AEO/GEO "is still SEO" [3][8]. Citations fall when organic falls [7]. Cloudflare blocks AI crawlers by default [14]. OpenAI documents its bots [15]. |
| 4 | **Content strategy that feeds MTM's in-house engine** | 15% | **MUST** | Turns prompt-gap data (steel vs. aluminum, aggregate hauling, rentals and leasing) into briefs for original, evidence-dense, deep-page content. Respects the no-pricing rule and MTM's brand voice. Doesn't insist on writing everything itself. | Statistics, quotations and citations add up to 40% visibility [11]. Google wants non-commodity content [3]. Generic summaries get cited without clicks [12]. Modest freshness effect [13]. |
| 5 | **Verifiable results** | 10% | **MUST** (at least one) | Named client case studies with before/after AI-visibility numbers and the method behind them, ideally B2B or manufacturing. Independent reviews such as Clutch or G2 with counts and dates. References who will talk to MTM. | Most GEO claims are self-reported [27]. The brief's evidence rules require independent signals. |
| 6 | **B2B, industrial and long-cycle fluency** | 10% | Nice-to-have, strongly preferred | Understands dealer and rep channels, long sales cycles and why AI influence shows up as branded or direct traffic and pipeline, not AI referral sessions. Has industrial or equipment clients. | AI sends only 0.48% of manufacturing sessions and its influence surfaces later as direct traffic [12]. B2B buyers build shortlists in AI and fact-check them [17]. Industrial brands score lowest on visibility [16]. |
| 7 | **Commercial fit and engagement structure** | 10% | **MUST** (transparent pricing) | Clear scope and price. Modular options (audit, strategy plus in-house content, PR-only). A pilot or 3–6 month term with exit rights. No long lock-in. Tool costs disclosed. | Price ranges vary widely with no benchmark [27][28]. MTM is price-sensitive (brief). |
| 8 | **Stack integration and working model** | 5% | Nice-to-have | Works inside HubSpot and GA4, coordinates with Cultivate and the freelance ad buyers, and shares raw data with MTM's internal tracker. | GSC does not separate AI clicks [21]. Bing AI report has no clicks [22]. Attribution has to be pieced together from first-party data. |
| 9 | **Tactics hygiene and transparency** | Pass/fail gate | **MUST** | Discloses every tactic in writing, uses no inauthentic mentions, and aligns with Google's generative-AI guidance. | Google's hiring guidance [25]. Listicle penalties [2][18]. Reddit crackdown [26]. |

**Why these must-haves.**
- **Criteria 1–4** map directly onto the four best-evidenced drivers: off-site mentions, an SEO and crawl foundation, specific and original content, and reliable measurement. A partner weak on any one of them leaves a documented failure point.
- **Criterion 5** is required by the CEO-level evidence rules.
- **Criterion 7** is a must because the research found no neutral price benchmark, so opaque pricing cannot be checked.
- **Criteria 6 and 8** add value but can be compensated for by MTM's own team.

---

## Red Flags (disqualifiers)

1. **Guaranteed rankings, citations or "#1 in ChatGPT."** Engines are non-deterministic [19], and Google's guidance says to walk away from guarantees [25].
2. **Self-promotional "best [category]" listicles, or paid placement in listicles, as a core tactic.** This includes "we'll rank you #1 on our own list" offers or listicle networks. Evidence: domain-wide visibility losses since January 2026, and these lists often hand the recommendation to competitors [2][18][23].
3. **Inauthentic third-party activity.** Sock-puppet or aged Reddit accounts, undisclosed seeding, fake reviews or AI-agent posting. Google calls it ineffective [3], Reddit is actively detecting it, and it carries FTC disclosure risk [26].
4. **Scaled AI-generated content volume as the main deliverable** (for example, "50 AI articles a month"), or fake "last updated" date refreshes. Evidence: both were present on the sites that lost visibility [18], and freshness without quality has no effect [13].
5. **llms.txt, "AI schema" or chunking sold as the core service.** Google calls these unnecessary [3][8], and a controlled test showed no schema lift [9].
6. **Single-run screenshots or "AI rank position" reporting with no sampling method, or API-only data presented as what users see** [19][20].
7. **Refusal to disclose methods**, or claims of a "special relationship" or "partnership" with OpenAI or Google that gives special placement [25].
8. **Pressure to publish pricing online**, or to compromise MTM's brand rules, as a precondition of the work (MTM-specific constraint).
9. **Agency-authored "best GEO agencies" lists that rank the agency itself first, offered as proof of credibility.** This is the same self-promotional pattern [2][18].

---

## Measurement Tools Landscape

Prices were checked on vendor pages where possible on 2026-11-03. Many vendors changed prices in 2026, so re-verify before buying.

| Tool | Price | Engines covered | Notes |
|---|---|---|---|
| **HubSpot AEO** | $50/mo ($45 billed annually), 25 prompts; more prompts can be bought. Also included in Marketing Hub Pro/Enterprise. [29] PRIMARY | ChatGPT, Gemini, Perplexity [29] | Cheapest entry point and native to MTM's CRM stack. Doesn't cover AI Overviews, AI Mode, Copilot or Claude. Each extra brand (e.g., 4 Degree) needs its own $50/mo instance. |
| **Semrush AI Visibility Toolkit** | About $99/mo per domain, 25 prompts; $60/mo per extra 50 prompts [30] SECONDARY | ChatGPT, AI Overviews, Gemini, Perplexity; Claude unclear [30] | Good if a Semrush plan is already in use. Semrush is also the source of the manufacturing study [12]. |
| **Ahrefs Brand Radar** | From $199/mo; $398 "select platforms" / $699 "all platforms" tiers; requires an Ahrefs base plan (from $129) [31] SECONDARY | AI Overviews, AI Mode, ChatGPT, Perplexity, Gemini, Copilot; Claude/Grok disputed [31] | Large pre-built prompt index, which makes it strong for competitive benchmarking. Lily Ray used its data for her June 2026 study [2]. |
| **Peec AI** | Starter $95 (50 prompts) / Pro $245 (150) / Advanced $495 (350) / Enterprise custom [32] PRIMARY (currency not stated; one source says EUR-based since August 2026) | Self-serve plans run 3 active models chosen from ChatGPT, AI Mode, AI Overviews, Copilot, Gemini, Naver. Perplexity and Claude are Enterprise-only [32] | Mid-price option, priced per prompt. Peec also published listicle-citation research [24]. |
| **Profound** | Free trial (50 fixed prompts, 7 days). Enterprise custom. Agency workspaces about $399 (secondary). $99 and $399 self-serve tiers reportedly removed around September 2026 [33] PRIMARY + SECONDARY | Trial: ChatGPT, Gemini, AIO. Enterprise: up to 9 (ChatGPT, Perplexity, AI Mode, Gemini, Copilot, DeepSeek, Claude, AIO, Exa) [33] | Enterprise-grade with the broadest engine coverage, but likely beyond mid-market budgets. Source of the 680M-citation study [4]. |
| **Scrunch** | Core about $250/mo billed annually (about $300 month-to-month); Agency $500; Enterprise custom; 7-day trial [34] SECONDARY | Major engines (exact list not verified) | Reportedly acquired by Sitecore in June 2026 [34] SECONDARY/UNVERIFIED, so pricing may change. |
| **Otterly.ai** | Lite $29/mo (15 prompts); higher tiers reportedly $189 / $422 / Enterprise about $1,000 [35] mixed | Not verified on vendor page | Low-cost entry; 14-day trial with no card. Verify higher-tier prices and engine list directly. |
| **Goodie** | Entry about $399–$495/mo; mostly custom [36] SECONDARY/UNVERIFIED | Not verified | Owned by NoGood, which the brief excludes as an agency candidate. It is listed here as a tool for completeness only. |
| **Bing Webmaster Tools: AI Performance** | Free [22] | Copilot and Bing AI summaries (citations only, no clicks) | The only first-party AI citation report found. Worth enabling now. |
| **Google Search Console** | Free [21] | AI Overviews and AI Mode clicks are folded into the overall Search totals | No separate AI filter. Pair it with branded-query and direct-traffic trends. |

**Tool takeaway for MTM.** No tool is ground truth: they disagree with one another and with what users see [19][20]. The tool matters less than the method: repeated sampling, the real app interface, separate AI Overview and AI Mode tracking, and recommendations measured separately from citations. A partner should state which tool it uses, how often it samples and whether it reads the app or the API. It should also be willing to reconcile its numbers with MTM's internal tracker.

---

## Pricing Benchmarks

| Engagement type | Reported range | Source quality |
|---|---|---|
| One-time GEO/AEO audit or strategy | Commonly sold as fixed-fee projects. No reliable range found; treat any quote as negotiable. | UNVERIFIED |
| AEO-focused ongoing retainer | $2,000–$20,000/mo; $2,500–$5,000 common | SECONDARY, agency-published [27][28] |
| Standard GEO retainer | $3,000–$7,000/mo, 3-month minimum typical | SECONDARY [28] |
| Mid-to-large agency GEO programs | $10,000–$50,000+/mo | SECONDARY [27] |
| Traditional SEO retainer (baseline) | About $2,917/mo average (Ahrefs survey); GEO quoted at 1.5–2× SEO | SECONDARY [27] |
| Measurement tool (add-on to any of the above) | $50–$700/mo self-serve; enterprise custom | Vendor pages [29]–[36] |

**Caveat:** no standards body or neutral survey publishes GEO pricing, and every figure above is an agency or vendor claim. [27][28] MTM should compare scope line by line rather than compare monthly totals.

---

## Sources

1. Ahrefs, "An Analysis of AI Overview Brand Visibility Factors (75K Brands Studied)," May 26, 2025. https://ahrefs.com/blog/ai-overview-brand-correlation/
2. Lily Ray, "Why Calling Yourself the Best Could Be Helping Your Competitors Win in AI Search," June 17, 2026. https://lilyraynyc.substack.com/p/why-calling-yourself-the-best-could
3. Google Search Central, "Optimizing your website for generative AI features on Google Search," May 15, 2026. https://developers.google.com/search/docs/fundamentals/ai-optimization-guide (summarized via Search Engine Journal: https://www.searchenginejournal.com/googles-new-ai-search-guide-calls-aeo-and-geo-still-seo/575026/)
4. Profound, "AI Platform Citation Patterns," June 5, 2025 (updated August 2025). https://www.tryprofound.com/blog/ai-platform-citation-patterns
5. Promptwatch, ChatGPT top citations by domain (September 2025 Reddit drop). https://promptwatch.com/data/top-chatgpt-citations-by-domain ; coverage: https://www.stanventures.com/news/chatgpt-cuts-ties-with-reddit-and-wikipedia-5760.md.txt
6. Ahrefs, "AI Overviews vs AI Mode," December 2025. https://ahrefs.com/blog/ai-overviews-vs-ai-mode ; SEJ coverage: https://www.searchenginejournal.com/google-ai-mode-ai-overviews-cite-different-urls-per-ahrefs-report/563364
7. Lily Ray, "Are Citations in AI Search Affected by Google Organic Visibility Changes?" February 17, 2026. https://lilyraynyc.substack.com/p/are-citations-in-ai-search-affected
8. Google Search Central, "AI features and your website." https://developers.google.com/search/docs/appearance/ai-features
9. Search Engine Journal, "Schema Markup Didn't Move AI Citations in Ahrefs Test," May 2026. https://www.searchenginejournal.com/schema-markup-didnt-move-ai-citations-in-ahrefs-test/574568/
10. Analyzify, "Does Schema Markup Help AI Citations? What Studies Found." https://analyzify.com/hub/schema-markup-ai-citations-research
11. Aggarwal et al., "GEO: Generative Engine Optimization," KDD 2024, arXiv 2311.09735. https://arxiv.org/abs/2311.09735
12. Semrush, "AI search & manufacturing SEO: What the data shows [Study]," September 8, 2026. https://www.semrush.com/blog/manufacturing-seo-ai-search/ ; coverage: https://ppc.land/only-0-48-of-manufacturing-site-traffic-comes-from-ai-semrush-finds/
13. Ahrefs, "New Study: AI Assistants Prefer to Cite 'Fresher' Content (17 Million Citations Analyzed)," July 28, 2025. https://ahrefs.com/blog/do-ai-assistants-prefer-to-cite-fresh-content/
14. Cloudflare, "Content Independence Day: no AI crawl without compensation," July 1, 2025. https://blog.cloudflare.com/content-independence-day-no-ai-crawl-without-compensation/
15. OpenAI, "Overview of OpenAI Crawlers." https://platform.openai.com/docs/bots
16. Zen Media, "Benchmarking AI Search Visibility for Industrial Machinery Automation Brands," 2026. https://zenmedia.com/industrial-visibility-benchmark-reports/manufacturing-industrial-equipment/industrial-machinery-automation/ ; GlobeNewswire release: https://manufacturingdigital.com/globenewswire/3371734 ; Okhrem benchmark: https://dev.to/elogic_commerce/paul-okhrems-geo-visibility-benchmarks-2026-free-research-on-how-b2b-brands-appear-in-ai-search-4eb9
17. G2 2025 Buyer Behavior Report (press release, May 14, 2025): https://business.mammothtimes.com/mammothtimes/article/bizwire-2025-5-14-g2-report-ai-now-means-always-included-disrupting-all-stages-of-the-b2b-software-buying-journey ; Responsive, October 15, 2025: https://www.businesswire.com/news/home/20251015219810/en ; TrustRadius 2026 coverage: https://www.marketscale.com/industries/business-services/94-of-b2b-buyers-fact-check-ai-research-outputs-and-vendors-are-underestimating-how-far-trust-has-fallen
18. Lily Ray, "Is Google Finally Cracking Down on Self-Promotional Listicles?" February 3, 2026. https://lilyraynyc.substack.com/p/is-google-finally-cracking-down-on
19. SparkToro / Gumshoe study, January 2026. Coverage: https://www.searchenginejournal.com/ai-recommendations-change-with-nearly-every-query-sparktoro/566242 ; https://www.mediapost.com/publications/article/412364/ai-brand-recommendations-chaotic-inconsistent.html ; SparkToro archive: https://sparktoro.com/blog/2026/01/
20. API vs UI evidence (vendor sources): https://superlines.io/articles/api-vs-ui-data-ai-visibility-tools ; https://wellows.com/blog/ai-visibility-measurement ; https://www.pixelmojo.io/blogs/ai-visibility-evidence-standard ; https://windsor.ai/ai-visibility-tracking-accuracy/
21. Google Search Central, AI features and Search Console reporting (same page as [8]). https://developers.google.com/search/docs/appearance/ai-features
22. Search Engine Land, "Bing Webmaster Tools testing new AI Performance report." https://searchengineland.com/bing-webmaster-tools-testing-new-ai-performance-report-468039 ; Practical Ecommerce: https://www.practicalecommerce.com/bings-improved-ai-performance-section
23. Search Engine Roundtable, "Is Google Hitting Self-Promotional Listicles Hard Again?" March 13, 2026. https://www.seroundtable.com/is-google-algorithm-the-hitting-llm-tactic-of-self-promotional-listicles-41071.html
24. Peec AI listicle-citation finding, via Outpace SEO: https://outpaceseo.com/?p=72305
25. Google Search Central, "Do you need an SEO?" (revised June 2026). https://developers.google.com/search/docs/fundamentals/do-i-need-seo ; revision coverage: https://www.seroundtable.com/google-updates-hiring-seo-41460.html
26. Reddit anti-manipulation coverage: https://www.emarketer.com/content/reddit-geo-crackdown-could-raise-stakes-ai-visibility-strategies ; https://thenextweb.com/news/reddit-ai-marketing-slop-geo-crackdown ; https://www.pulse.bot/cmo-pulse/news/aigenerated-spam-on-reddit-sparks-brandsafety-alarm-for-marketers-b87dad4e-d184-4710-8c96-bc0ce9cfecba/
27. Nutshell, "How Much Does GEO Cost in 2026?" https://www.nutshell.com/blog/geo-costs ; Everything-PR: https://everything-pr.com/geo-services-cost ; 310 Creative: https://www.310creative.com/blog/aeo-agency-pricing
28. DEV Community, "GEO Pricing Guide 2026." https://dev.to/searchless_ai/geo-pricing-guide-how-much-does-generative-engine-optimization-cost-in-2026-7i0 ; eSEOspace: https://eseospace.com/blog/geo-aeo-services-cost/
29. HubSpot AEO product page. https://www.hubspot.com/products/aeo
30. Semrush AI Toolkit pricing (secondary): https://www.rankability.com/blog/semrush-ai-toolkit-review/ ; https://resources.rework.com/tools/aeo-ai-visibility/semrush-ai-toolkit-vs-ahrefs-brand-radar
31. Ahrefs Brand Radar pricing (secondary): https://www.get-ryze.ai/blog/ahrefs-brand-radar-pricing-2026 ; https://www.ewrdigital.com/blog/ahrefs-brand-radar-review-alternatives-pricing-comparison ; Ahrefs pricing: https://ahrefs.com/pricing
32. Peec AI pricing page. https://peec.ai/pricing
33. Profound pricing page. https://www.tryprofound.com/pricing ; tier-change history: https://pricingsaas.com/companies/tryprofound
34. Scrunch pricing FAQ. https://origin.scrunchai.com/faqs/category/pricing ; review: https://geotoolbox.ai/blog/scrunch-ai-review
35. Otterly.ai pricing help page. https://help.otterly.ai/pricing-of-otterlyai ; PricingSaaS: https://pricingsaas.com/companies/otterly
36. Goodie pricing (own blog plus third-party): https://higoodie.com/blog/how-much-does-aeo-cost ; https://resources.rework.com/tools/aeo-ai-visibility/best-goodie-ai-alternatives
