---
type: project
status: active
created: 2026-12-14
project: 2027 Strategic Planning
area: "[[02 - Areas/Leadership & Strategy]]"
tags: [geo, aeo, partner, comparison, proposals, 2027-planning]
related:
  - "[[2026-11-06 AEO-GEO Partner Review — Cutting-Edge Re-search]]"
  - "[[2026-11-12 GEO Partner Calls — Answer Cheat Sheet]]"
  - "[[2026-11-06 GEO Partner Speed-Dating Question Bank]]"
---

# AEO/GEO Partner Comparison — Full Report (Dec 2026)

- First pass covering all seven firms. For the four finalists, use [[2026-12-14 AEO-GEO Finalists — Deep-Dive Comparison]] and [[2026-12-15 AEO-GEO Finalists — What the Monthly Fee Buys]]

Full report (Claude Doc, shareable / exports to PDF, Word, Google Docs): https://claude.ai/artifact/RobNErmZpTikmyWobaiCFT

## At a glance

| Firm | Role | What we have | Monthly | Year one | Biggest concern |
| --- | --- | --- | --- | --- | --- |
| Seer Interactive | Technical + measurement lead | Full proposal (12/8) | $14,896–$16,851 (+$2.3K content) | $178.8K–$229.6K | No PR; doesn't implement |
| iPullRank | Technical lead | Full proposal (11/19, unread) | ~$30K–$36.7K | $110K (3 mo) – $360K (12 mo) | Highest price of all seven |
| Straight North | Full-service SEO + content | Analysis only (11/23) | $6,000 or $12,000 | $72K–$144K | Pitched paid listicles; no real proposal |
| Stratabeat | All-in-one benchmark | Full proposal (11/16) | $8K / $15K / $22K | $96K–$264K | Less advanced technical work; writing is ~45% of the $15K tier |
| Fractl | PR partner | Full proposal (11/12) | $7,500–$10,667 | $60K (6 mo) – $128K | Thin technical; success = links |
| Momentic | Low-cost entry | SOW (12/4, accept by ~1/3/27) | $4,500 once, then $2,500–$4,000 (est.) | ~$34.5K–$52.5K | Red flag on its own AI instruction files |
| Walker Sands | PR + SEO backup | Verbal only (11/17) | $15K–$20K (verbal) | ~$180K–$240K | No follow-through; may decline fit |

## Bottom line

- Seer fits MJ's "best technical partner" steer at a mid-range price, with the easiest exit (rolling 30-day out); its gap is PR (Fractl could fill later)
- Straight North = value play if MJ wants one firm that also writes content — needs a formal proposal + listicle policy first
- iPullRank only makes sense if the pilot is scaled down toward the $50–60K first quoted
- Decisions above the firm choice: MJ's 2027 budget band; one firm vs. technical lead + separate PR partner
- Cloudflare AI-crawler block (flagged by Seer and Straight North; Stratabeat's crawler hit 403s; iPullRank didn't test): Cultivate changed settings 12-10. 12-14 check: robots.txt clean, firewall half likely still open (see below)

## Cloudflare AI-crawler change (Cultivate, 12-10)

What Cultivate reported doing (record only — not confirmed as the correct or complete fix):

| Date | Change | Source |
| --- | --- | --- |
| 12-01 | Loosened a Cloudflare security filter that was turning away some Google Ads checks (set up to keep out scrapers) | Mark Wierda, "Google Ads error with landing page" thread |
| 12-09 | Allie asked Mark to re-check the bot filter: GEO partners + AI tools flag it; keep spam protection, let legit AI/search crawlers through | Allie, "Caching issue on the Christmas promo page form" thread |
| 12-10 | Cloudflare → AI Crawler and Agent access policies: **Search, Training, Agents all = "Allow (do not block)"**; spam + attack protections left on | Mark, same thread (settings screenshot) |
| 12-10 | Google sitemap fetch checked (URL Inspection 12-09 8:07am: crawl allowed, fetch successful) | Mark, screenshot |

- Open: Bing revisit of the inventory page still pending
- Mark asked: if any tool or GEO partner still flags a block, send him the URL + the error

### Live check (12-14)

| Check | Result |
| --- | --- |
| robots.txt | No AI-bot disallows left. Only inventory-filter rules, Yandex, Yoast sitemap line |
| Requests posing as OAI-SearchBot, GPTBot, PerplexityBot, ClaudeBot, bingbot | 403 (blocked) |
| Requests posing as AhrefsBot, Screaming Frog, plain curl | 403 |
| Normal browser; request posing as Googlebot | 200 |

- Not proof the real bots are blocked: Cloudflare verifies real crawlers by IP, and these tests didn't come from the bots' networks
- Matches Stratabeat's 403s; the robots.txt half is fixed, the firewall/challenge half is likely still open
- Next: ask Cultivate to check Cloudflare Security Events / AI Crawl Control for blocked verified bots

## Corrections to earlier MJ notes

- Fractl: 11/18 "$30K/mo min, $60K/mo recommended" is wrong — deck runs $7,500–$10,667/mo ($60K is the smallest total)
- iPullRank: 11/18 "~$50–60K pilot, ~$250K annual" was the verbal ballpark — written prices are $110K / $200K / $360K

## Replies owed

- [ ] Seer — reply to 12/8 recap + 12/9 follow-up; check-in offered 12/21–12/22
- [ ] Stratabeat — promised contact week of 12/14
- [ ] Straight North — promised follow-up 2nd week of Dec; decide on requesting a formal proposal
- [ ] Momentic — SOW acceptance window closes ~Jan 3, 2027
- [ ] Fractl — reply to 12/8 check-in
- [ ] iPullRank — proposal unread; Zach planned a mid-Dec check-in
- [ ] Walker Sands — decide whether to answer the 12/2 check-in
- [ ] Remove Search Console / GA4 access for firms not chosen (Stratabeat, Straight North, Momentic)
