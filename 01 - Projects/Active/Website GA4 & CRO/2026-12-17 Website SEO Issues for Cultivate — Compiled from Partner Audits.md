---
type: project
status: active
created: 2026-12-17
project: 2027 Strategic Planning
area: "[[02 - Areas/Leadership & Strategy]]"
tags: [website, seo, cultivate, technical-seo, geo, aeo, audit]
related:
  - "[[2026-12-14 AEO-GEO Finalists — Deep-Dive Comparison]]"
  - "[[2026-12-14 AEO-GEO Partner Comparison — Full Report]]"
  - "[[2026-10-22 Website Optimization — Triage List]]"
  - "[[2026-10-07 GA4 Key Events & Website Optimization — Compiled Notes]]"
---

# Website SEO Issues for Cultivate — Compiled from Partner Audits

- Every site issue raised by the AEO/GEO partners (Nov–Dec 2026) and the spring audits (Apr–May 2026), deduplicated
- Purpose: one list for MJ and Cultivate; how to raise it with Cultivate is still to be decided
- Plain-language explainer (artifact): https://claude.ai/artifact/HF36wFozLh6JSZdDnaR4ib (source: `Website SEO Issues Explainer.html` in this folder)
- Status column = as of the source date. Schema, H1s and hreflang re-checked live 12-17 in a browser (all still open); a plain scripted request got a Cloudflare 403 the same day (200 on 12-14)

## Source key

| Code | Source | Date | Data behind it |
| --- | --- | --- | --- |
| SE | Seer: proposal deck + Site Scan One-Pager + calls | 11/13, 12/8 | Search Console export, homepage + robots.txt scan |
| SN | Straight North: SEO & GEO analysis deck + calls | 11/23 | GA4 + Search Console access, BrightEdge |
| SB | Stratabeat: proposal + call | 11/11, 11/16 | Search Console, Ahrefs (their crawl was blocked) |
| IP | iPullRank: proposal + calls | 11/19 | Semrush, Screaming Frog, one PageSpeed run (no MTM data access) |
| MO | Momentic: SOW + email | 12/4, 12/6 | Search Console |
| SI | Session Interactive (Tyler Lane): recap email + deck | 4/23, 5/2026 | GA4 + Search Console access |
| PE | Perrill (Nate Tower): AI Visibility report | 4/2026 | 49-prompt AI audit |

## Type key

| Type | Meaning |
| --- | --- |
| Launch basic | Standard item for any site build; expected at the late-2024 relaunch |
| Maintenance | Came up after launch (new pages, Cloudflare move, inventory churn); expected under the retainer |
| Enhancement | Fair new request; not a miss |

## Summary

| Area | Items | Launch basic | Maintenance | Enhancement |
| --- | --- | --- | --- | --- |
| Crawler access / firewall | 3 | 0 | 3 | 0 |
| Indexing and crawl hygiene | 9 | 5 | 4 | 0 |
| Schema and entity | 3 | 2 | 0 | 1 |
| On-page template | 5 | 5 | 0 | 0 |
| Speed | 1 | 1 | 0 | 0 |
| Site structure and duplication | 3 | 0 | 2 | 1 |
| **Total** | **24** | **13** | **9** | **2** |

- 23 of the 24 are Cultivate's; B9 (old HubSpot pages) is ours

- Longest open: HTTP/HTTPS duplicate homepage and missing schema, both first flagged April–May 2026, both raised again by 3+ partners in November
- Most-flagged: Cloudflare/bot blocking (every finalist, plus HubSpot AEO on 10/30)

## A. Crawler access and firewall

| # | Issue | Evidence | Flagged by | Fix asked for | Type | Status |
| --- | --- | --- | --- | --- | --- | --- |
| A1 | Cloudflare bot filter blocks search and AI crawlers | Stratabeat's crawler got 403s, audit cut short; Seer: Claude named MTM in 0 of 80 answers, site cited 0 times in Claude; 12-14 requests posing as OAI-SearchBot, GPTBot, PerplexityBot, ClaudeBot, bingbot, Ahrefs, Screaming Frog = 403; 12-17 plain request = Cloudflare 403 | SE, SN, SB, IP, HubSpot AEO (10/30) | Check Cloudflare Security Events / AI Crawl Control for blocked verified bots; review Bot Fight Mode (on since 8/11); allow verified search + AI crawlers, keep spam/attack rules; share logs if asked | Maintenance | Cause was Nexcess host rules, not Cloudflare. Search + AI crawlers load as of 12-23; older Chrome still 403 |
| A2 | Cloudflare-managed robots.txt disallowed AI crawlers | SE: ~50 AI crawlers blocked, "looks like a default, not a decision"; SN screenshot: 11 training bots disallowed | SE, SN | Turn off/edit managed robots.txt | Maintenance | Cleared: 12-14 robots.txt has no AI-bot disallows |
| A3 | Second scraper filter not addressed | Mark 12-01: "both were set up to keep out scrapers… we loosened the Cloudflare one" | Cultivate's own email | Confirm what the second filter is and whether it still blocks crawlers | Maintenance | Open |

- Background: Bot Fight Mode came on with the 8/16 Cloudflare move (Mark's 8/11 plan); the link to the crawler blocking is our inference, not Cultivate's
- 8/27 link-preview Cloudflare error was never answered (MJ, 11/3)

## B. Indexing and crawl hygiene

| # | Issue | Evidence | Flagged by | Fix asked for | Type | Status |
| --- | --- | --- | --- | --- | --- | --- |
| B1 | HTTP and HTTPS homepages both indexed | SI: HTTP 15.12% CTR vs HTTPS 2.11%; SN: ~6,200 vs ~5,200 clicks; SE appendix: "duplicate homepage" | SI (May), SN, SB, SE | Sitewide 301 to one https host + canonical | Launch basic | Open since May |
| B2 | Sitemap never submitted to Google or Bing | SN: 0 sitemaps in Search Console, none in Bing; Yoast sitemap exists and is declared in robots.txt (SE) | SN | Submit to both; structure it to favor in-stock + core pages | Launch basic | Open (MTM can also submit in GSC) |
| B3 | Very few pages indexed | SN: 281 indexed vs 66,155 not (18,633 redirects, 16,193 alternate canonicals, 3,362 crawled not indexed, 2,544 blocked by robots); SI: 148 indexed, 14,181 crawled not indexed, 13,366 redirects | SN, SI | Direct crawl to selling pages; clean up redirects and canonicals | Launch basic | Open; Allie has flagged GSC "not indexed" alerts before |
| B4 | Inventory filter / parameter URLs | SN: every filter combo creates a URL; SB: 118 parameter URLs in Search Console | SN, SB | One noindex/canonical rule for filter URLs; consistent robots rules | Launch basic | Open. SE's homepage scan said filter URLs are kept out; Cultivate to confirm |
| B5 | Sold units handled badly | SN: 67 soft 404s; SE: no redirect plan for sold units | SN, SE | Rule for sold units (redirect to line page or in-stock list) so they don't compete with live units | Maintenance | Open |
| B6 | Server errors, broken URLs, redirect chains | SN: 37 server errors, 21 broken URLs; IP: ~37% of 45K crawled URLs redirect or 4xx (unverified, no URL list) | SN, IP | Fix errors; update internal links that point to redirected URLs | Maintenance | Open |
| B7 | Terms pages soak up search visibility | /terms-and-conditions/ + /supplier-terms/: 98K impressions, 7 clicks in 12 months | SE | Noindex both | Launch basic | Open |
| B8 | Expired promo page still indexed | URL not named in the deck | SE | Noindex/redirect; set a rule for expiring promo pages | Maintenance | Open; ask Seer for the URL |
| B9 | Old HubSpot landing pages return 404 | Several old HubSpot campaign pages logged as 404 in Google | SB | Redirect or remove | Maintenance | **MTM-owned (HubSpot)**, not Cultivate |

## C. Schema and entity

| # | Issue | Evidence | Flagged by | Fix asked for | Type | Status |
| --- | --- | --- | --- | --- | --- | --- |
| C1 | No Organization or Product schema; only default Yoast | SN: 0 Organization, 0 Product; SE: "only default Yoast tags today"; SI: no FAQPage, HowTo, Article or Organization; 12-17 live check confirms (see Schema history) | SI (May), SE, SN | Organization sitewide; Product on each trailer line (no price); FAQ + Breadcrumb | Launch basic | Open. Raised by Mark as a future option 12/4/2025; never scoped or built |
| C2 | Company name and contact details not consistent | SE: 5 variants (MTM Trailers, MTM Trailer MFG, Midwest Trailer Manufacturing, mtmbuilt.com, @midwesttrailermfg); SN: standardize name, address, phone; link Advance Metalworking → Four Degree → MTM | SE, SN | Schema that ties the names together (sameAs, alternateName) | Launch basic | Open; MTM picks the official name first |
| C3 | No hreflang between English and /espanol/ | SE one-pager; SI: Spanish only works on the homepage, reverts elsewhere | SE, SI | Add hreflang pairs; Spanish should persist across core pages | Enhancement | Open |

## D. On-page template

| # | Issue | Evidence | Flagged by | Fix asked for | Type | Status |
| --- | --- | --- | --- | --- | --- | --- |
| D1 | Every steel page has the same H1 | H1 = "Steel Trailers" on all steel pages | SN | Unique H1 per line | Launch basic | Open |
| D2 | Homepage heading order | H4 before the H2s; every inventory card is an H2 | SE | Fix heading hierarchy in the template | Launch basic | Open |
| D3 | Alt text | Menu drawings all "trailer image"; TikTok icon labeled Instagram | SE | Descriptive alt text; correct icon labels | Launch basic | Open |
| D4 | Mobile menu links go to "#" | Mobile items point to "#"; each line linked ~4 times in nav; SI: mobile nav differs from desktop (mobile = 65% of clicks) | SE, SI | Real links; match mobile nav to desktop | Launch basic | Open |
| D5 | Titles and meta descriptions not built for clicks | "end dump trailer": ~21K impressions, position ~9, 0.29% CTR (SN); product pages ~0% brand language vs 53% on homepage (PE) | SE, SN, PE, SI | Rewrite titles/metas on page-one pages; brand in title/H1/meta | Launch basic | Shared: MTM can edit in Yoast; template defaults are Cultivate's |

## E. Speed

| # | Issue | Evidence | Flagged by | Fix asked for | Type | Status |
| --- | --- | --- | --- | --- | --- | --- |
| E1 | Heavy homepage | SE: 1080p video autoplays, logo lazy-loads, ~6 third-party scripts; IP lab test: mobile score 40, LCP 19.0s, blocking time 820ms | SE, IP | Find and fix the slow load on mobile | Launch basic | Conflicting: SI (May) said Core Web Vitals clean on real-user data; ask Cultivate for a current check |

## F. Site structure and duplication

| # | Issue | Evidence | Flagged by | Fix asked for | Type | Status |
| --- | --- | --- | --- | --- | --- | --- |
| F1 | 4D product pages duplicated on two domains | Lo Riser, Lift-a-Load, Wing Jack on fourdegreetrailer.com and mtmtrailers.com, no canonicals; legacy /equipment-trailer-lines/ + /equip-trailer-model/ URLs still in search | SN | Cross-domain canonicals now; URL-by-URL 301 plan when the 4D domain retires (6–12 mo) | Maintenance | Open |
| F2 | Pages compete for the same searches | Aluminum/frameless: 3 overlapping frameless pages, 0 aluminum terms in top 10, 70 URLs = 159 clicks (SE); "frameless end dump trailer" fell #2 → #12 (MO); "end dump trailer" split across 2 pages at #4 and #16 (SI) | SE, MO, SI, SN | MTM picks the page to keep; Cultivate consolidates + 301s | Maintenance | Open |
| F3 | No steel-only or aluminum-only hub pages | Homepage carries most dump-trailer rankings; "view all" mixes everything | SI, SN, SE | Steel hub → FF/QF/frameless; aluminum hub | Enhancement | Open; MTM writes copy |

## Schema history with Cultivate

### What was said

| Date | Source | What happened |
| --- | --- | --- |
| 11/26/2025 | Email "Four Degree Integration + AEO Strategy" | Allie asked Cultivate how the site should evolve for AI search and how they assess a site's readiness |
| 12/4/2025 | Call with Mark (Fireflies transcript) | Mark raised structured data as something worth adopting in future; did not say it was in place (details below) |
| 1/7/2026 | Website review call with Mark | No recording or notes found |
| 4/21 + 5/14/2026 | Session Interactive calls | Tyler Lane: schema missing |
| 5/5/2026 | Marketing Management (Allie to MJ) | Allie recalled Mark saying "we've got it in place" in the first AI conversation |
| 10/29/2026 | Marketing Management (Allie to MJ) | Allie: Cultivate "told us that we had it," but Claude and the audits found it not set up; plan to have Cultivate confirm Organization, Product, Article |
| Nov–Dec 2026 | Seer, Straight North, Session | All flag missing Organization/Product schema |

- No email from Cultivate mentions schema at all; nothing in writing either way
- "We've got it in place" is not in the 12/4/2025 call; it may have come from the unrecorded 1/7/2026 call or another conversation

### 12/4/2025 call — what Mark actually said (Fireflies transcript)

| Time | Speaker | Point |
| --- | --- | --- |
| 23:49–24:37 | Mark | SEO best practices carry over; use more FAQ-style question-and-answer content |
| 26:06 | Allie | Asked whether robots.txt allows AI crawlers and what backend changes AI search needs |
| 27:01–27:38 | Mark | Ran a robots tester on the call: a couple of Chinese bots blocked; ChatGPT, Anthropic, Perplexity, Claude not blocked |
| 28:11–29:53 | Mark | Introduced structured data as a concept (recipe, book review examples); said it "might be worth" staying on top of new structured data types as they fit MTM's products, e.g. a product page |
| 29:53–30:41 | Allie | Said she wasn't sure what schema means for MTM; asked if it would cover trailer info |
| 30:56–31:47 | Mark | Shared Google's structured data list; suggested a future FAQ section under Resources using FAQ structured data, once MTM builds FAQ content |
| 33:13–33:52 | Allie | AEO "very much secondary" to 4D; didn't want it to become a whole new project or a site redo |

- Mark never said schema was already in place; he presented it as a future option, which means it wasn't built
- No commitment, scope or date from Mark on schema; the Fireflies "action items" were written by its AI, not agreed on the call
- Our side: Allie framed AEO as secondary and not a new project, which gave Cultivate room not to follow up
- Robots.txt was fine on 12/4/2025; the AI-crawler blocking came later with the Aug 2026 Cloudflare move

### Live check (12-17, real browser)

| Page | Schema found |
| --- | --- |
| Homepage | WebPage, WebSite, BreadcrumbList, ImageObject |
| Full-frame + frameless line pages | WebPage, WebSite, BreadcrumbList |
| /trailers-for-sale/ | WebPage, WebSite, BreadcrumbList |
| /warranty/ | WebPage, WebSite, BreadcrumbList |
| Capacity article | Article, WebPage, WebSite, BreadcrumbList, Person |

- All of it is Yoast's automatic output. No Organization, no Product, no FAQPage anywhere checked
- Yoast's own "site represents an Organization" setting isn't filled in: the WebSite block has no publisher. That is a settings field, not custom code
- Article author shows as the WordPress username "a9bfecc1_admin", not a named person
- No hreflang tags on any page; both steel line pages have H1 "Steel Trailers" (matches SN)

## Other times Cultivate cleared an issue partners now flag

| Date | MTM asked | Cultivate answer | What partners found later |
| --- | --- | --- | --- |
| 1/22/2026 | GSC soft 404 alert | Mark: "everything looks good"; empty filtered list pages, won't hurt other pages | SN: crawl spread across 66K filter/redirect URLs, 281 indexed; 67 soft 404s |
| 5/29/2026 | GSC server error (5xx) alert | Jenny: filter URLs, "this email can be safely ignored" | SN: 37 server errors, filter-URL rule needed; SB: 118 parameter URLs |
| 12/4/2025 | AI crawler access | Mark ran a robots tester on the call: AI crawlers allowed (true at the time) | Aug 2026 Cloudflare move + Bot Fight Mode; every partner flagged blocking |

- Fair point for Cultivate: not indexing every filter combo is correct. The miss is that nothing stops Google from crawling them (no noindex/canonical/robots rule), and the sitemap was never submitted

## Other site issues found along the way (not SEO)

- Page cache wrote one visitor's UTMs and click ID into the Christmas promo and Get a Quote forms; Cultivate fixed both 12-08. Not confirmed whether other cached pages with forms were checked
- DMARC is "none" on mtmtrailers.com and mtmbuilt.com; Mark proposed reporting first (12-16), waiting on go-ahead

## Not for Cultivate (kept out of this list)

| Item | Owner |
| --- | --- |
| Content gaps: steel vs aluminum guide, hybrid page, for-sale/used/pricing pages, parts pages, "what is an end dump", author bio pages, FAQs | MTM content program / GEO partner |
| Warranty wording differs across pages (7-yr on 2027 models vs "every trailer" vs 5-yr on listings) | MTM content |
| Backlinks, PR, third-party listings | GEO/PR partner |
| GA4 key events, bot filtering, AI referral channel group, leads vs newsletter split | In-house (Merve) |
| Gravity Forms, Get a Quote layout, thank-you pages | In-house |
| CRO items (hero CTA, CTA styles, persistent CTA, MTM Capital placement) | Separate CRO list: [[2026-10-22 Website Optimization — Triage List]] |
| Paid-UTM leads labeled organic in HubSpot | In-house (HubSpot) |
| No prices online (keeps MTM out of Google Shopping) | Policy, not a defect |
| Promo LPs on HubSpot subdomains | Resolved: WordPress Campaign Kit since 12-03 |

## Caveats on the sources

- iPullRank figures are third-party tools only; −14% ranking drop is −18% by its own counts; it never tested crawler access
- Seer deck p.52 ("hundreds of broken pages", "31,745 links") is sample output from another client — not MTM
- Seer's appendix cites a "slide 17" (indexation, duplicate homepage, blocked crawlers) that isn't in the deck; ask Seer for it
- SN's "40+ AI crawlers blocked" isn't supported by its own robots.txt screenshot (11 training bots)
- Hosting is Nexcess behind Cloudflare (Aug outage thread); the "Squarespace" mention on the 11/11 Stratabeat call was a guess

## What Cultivate has said or done so far

| Date | What | Source |
| --- | --- | --- |
| 8/5 | Office locked out by a firewall rule; office IP whitelisted, rules "loosened slightly" | "WordPress Access" thread |
| 8/11–8/16 | Moved site behind Cloudflare; Bot Fight Mode on; planned to restrict Nexcess to Cloudflare-only traffic | "Mtmtrailers.com outage" thread |
| 8/27 | Link previews show a Cloudflare error; no reply | "Link Previews Show Cloudflare Error" thread |
| 10/29 | Said schema was already in place (secondhand, per Marketing Management meeting) | Granola 10/29 |
| 12/1 | Loosened the Cloudflare filter turning away Google Ads checks | "Google Ads error with landing page" thread |
| 12/8 | Excluded promo + Get a Quote pages from cache | "Caching issue on the Christmas promo page form" thread |
| 12/10 | Cloudflare AI crawler policies set to Allow; sitemap fetch OK in Google; Bing pending | Same thread |
| 12/16 | DMARC status + reporting proposal | "DMARC settings for mtmtrailers.com" thread |

## Claude's own check (12-17, after Mark's 12-10 Cloudflare change)

### Access test (one request each, no retries)
| Request | Result |
|---|---|
| Homepage (https) | 403, Cloudflare |
| robots.txt | 403, Cloudflare |
| sitemap_index.xml | 403, Cloudflare |
| http://mtmtrailers.com | 403, Cloudflare |
| Claude's web-fetch tool, homepage | 403 |

- No challenge-page header on the 403s, so it looks like an outright block rule, not a "prove you're human" check. This is a likely read, not confirmed.
- Mark's Google test passing is consistent with this: Cloudflare trusts Google's own verified crawlers. AI assistants fetching a page for a user are the traffic being refused.

### AI search visibility (web search tool)
- "MTM Trailers end dump trailer Kewanee": 0 mtmtrailers.com results; all TruckPaper / Machinery Trader listings
- "mtmtrailers.com": site not returned; the AI summarized MTM from the TruckPaper-hosted About page and a contact-data site with conflicting leadership info
- "MTM Trailers Uptime Protection 7 year warranty": no MTM results at all; dealer listings found say "5-year warranty"
- "best end dump trailer manufacturers" and "frameless aluminum end dump for sale": MTM absent; MAC, East, Travis, Trailstar named

### Takeaways
- Access comes before everything else on the list. Schema, headings and titles do nothing for AI tools that can't load the page.
- Right now, third-party listings are MTM's AI profile. Keep TruckPaper / Machinery Trader listings accurate (warranty, model year). That part is in-house.
- On-page items weren't re-audited today because of the block; they rest on the 12-17 browser check and the partner audits.

## Email to Mark (12-17)
- SENT 12-17 by Allie as a reply in the Dec 10 Cloudflare thread ("Caching issue on the Christmas promo page form"); waiting on Mark's plan + timing
- Trimmed to core technical SEO in 3 groups (crawler access; indexing: http/https, sitemap, filter + sold-listing rules; site setup: schema, hreflang, 4D canonicals, steel H1s), Claude's 403 test with Ray IDs, a plan + timing ask, and an ask to watch Search Console on retainer
- Final version added: mobile speed (site setup) and a "Coming up in Q1" section (titles/descriptions check + overlapping pages, to work through with the GEO partner); Cloudflare asked for before the holidays
- Left out on purpose: company name, hub pages → MTM / GEO partner; alt text, heading order, icon label, mobile # links, terms pages, expired promo, blog author → too minor for this email
- Screenshots with partner names cropped out: `~/Desktop/Guides & Reference/Cultivate Email Screenshots/` (3 PNGs, embedded inline)

## Crawler block: what Cultivate found (12-17 to 12-18)

| Date | Update |
|---|---|
| 12-17 | Mark traced the 403s to the hosting server (Nexcess), not Cloudflare. Removed 2 July `.htaccess` bot rules; opened a Nexcess case for remaining host-level blocks |
| 12-17 night | Nexcess turned off a July rule that blocked ChatGPT's crawlers |
| 12-18 AM | Allie's retest: ChatGPT-User, Bingbot, GPTBot, PerplexityBot, ClaudeBot now load. Still 403: OAI-SearchBot, and an older-browser rule. Sent to Mark for the Nexcess case |
| 12-18 ~10:30 CT | Site slowdown, about 1 minute page loads. Mark: PHP workers spiking; likely bot traffic now that the July host rules are gone. Plans to use Cloudflare to balance it |
| 12-21 | Nexcess cleared OAI-SearchBot (ChatGPT search); Cloudflare logged it visiting that night |
| 12-22 evening | Nexcess turned off the July rule blocking Meta's crawler and added a rule allowing Bingbot (it was caught because it identifies as Chrome 116). Asked Mark to retest, case 58348281 |
| 12-23 7:25 AM | Homepage test, one request each: Bingbot, Meta-ExternalAgent, OAI-SearchBot, Chrome 148 = 200. Chrome 116 (Ray ID a6e7b0aa3d240056-ORD) and Chrome 131 (Ray ID a6e7b0b7ba04e245-ORD) = 403 |

- Still open: older Chrome browsers blocked at Nexcess; a real Bing visit not yet confirmed in the Cloudflare logs
- Status on all 24 issues: [Website search fixes explained](https://claude.ai/artifact/7CKWUJ3yaYg5cWinR2uteu)

- Risk: the fix for the slowdown must not bring back broad host blocks that shut out search and AI crawlers again
- Likely load source to check: bots crawling uncached inventory filter URLs (same issue as B4)
