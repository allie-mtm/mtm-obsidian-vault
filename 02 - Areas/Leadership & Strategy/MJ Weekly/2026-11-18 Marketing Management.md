---
type: meeting
status: raw
created: 2026-11-12
attendees:
project:
area:
tags: [truckpaper, phone-routing, listings, paid-media, sql, geo, aeo, partner, google-ads, ga4, gtm, warranty, social, hubspot, 4d, section-179, proposals]
---

## December Promo
- Christmas Comes Early landing page built on mtmtrailers.com (WordPress) instead of HubSpot: Christmas countdown, Free Tarp or 3.99% APR offer, Section 179 push, customer reviews, quote form
	- Tested on desktop, tablet and phone; holiday graphics made in Adobe Firefly
	- Saved as a private draft; sent to Cultivate for review 11/18, publish target 11/24, live Dec 1
	- Page will come down automatically after the promo ends
## TruckPaper Contact Number
- TruckPaper listings currently show Bryan's number
- Proposal: switch to the main line (708.831.2090) so inquiries route centrally instead of to one rep
	- Had some issues with passing leads and complaints of not returning calls
- Pause on TruckPaper
- 

## Paid Media Tracker — SQL Projection + Other Updates
- **SQL Projection card live**u: current quarter shows SQLs so far → projected range, last year's final, and projected YoY vs the +30% target (🟢/🟡/🔴)
	- Method: maturation curve by lead age, trained on every finished month since Jan 2025; cleanup-flipped contacts re-dated to their real activity date; full 1-year tail (leads can take months to become SQLs)
	- Back-test: runs ~8% low, worst early in a quarter; card carries a "still learning / conservative" note; per-quarter only
- **Engaged Visits & Calls** section live (v70, 11/12): GA4 engaged sessions (all sources + organic) and CallRail inbound calls / first-time callers, with YoY chips
- Delayed SQLs updates on  a scheduled daily trigger to go back and count

## AEO/GEO Partner Search
- **Stratabeat (11/11, Alexis Trammell):** technical, GSC, GA4 and form-tracking audits first; win/loss analysis from HubSpot; competitor focus Mac + East. $8K/mo strategy, $15K/mo with content + authority.
	- **Proposal in (11/16):** [HERE](https://drive.google.com/file/d/1wZlXY4VWFJPclnq_nwVqrZFF75H9irQg/view?usp=sharing). Three tiers; recommends **Scale $15K/mo** (~4+ content pieces/mo + SEO, GEO, CRO, authority building) or **Dominate $22K/mo** (~2x content, more optimization/promotion). ROI projection off our SQL + deal-size data (assumes 20% conversion). Wants to walk Allie + MJ through it
- **Fractl (11/12, Joe Mercurio):**  Digital PR / authority building: data journalism, reactive PR, always-on expert quotes; no account managers. $30K/mo minimum, $60K/mo recommended.
	- **Proposal in (11/12):** [Proposal deck](https://docs.google.com/presentation/d/1p-bfhjiV-lt4numnHNFuk0iqfnd9Wgy3DpMTxrUSzeU/edit): digital PR strategy, onsite content strategy, spec ideation, full-service options (flexible on spend + content mix). On standby while proposals are reviewed
- **Straight North (11/12, Matthew Lane):** off-site authority (PR, Reddit, forums) + schema/structured data; BrightEdge AI Catalyst for prompt tracking; trailer experience with Big Tex and PJ. Has GA4 access; findings deck + roadmap call Mon 11/23 10:30am.
- **Seer Interactive (11/12, Brady Ralph):** measurement-first; SEO tied to SQLs through HubSpot, GEO tracked as awareness (mentions, citations, sentiment, competitor share) via their Peak platform. ~$15K/mo, ~$18K/mo+ with content.
	- Site scan: Cloudflare robots.txt settings are blocking ChatGPT, Claude and Perplexity from crawling mtmtrailers.com (likely a default, quick fix with Cultivate); also schema + warranty-messaging callouts
	- Has GSC Queries/Pages export. Proposal call Tue 11/24 10am (audit, GEO/SEO approach, scope options, Q&A); asked if MJ can join
- **iPullRank (11/12, Jaden Galfano):** relevance-engineering framework, 42 people, AI search is their own top discovery channel. 3-month pilot ~$50–60K, annual ~$250K. [Discovery deck](https://pages.ipullrank.com/e3t/Ctc/T5+23284/c4Jmq04/Jks2-6qcW69sMD-6lZ3p8W6Pb9fR1vL5ZjW63n4lS6ws33MW5C83NW1td4DhW4x-02-92WQ8CN8cm-VD28NGXN2Wx0WJY0BsfW7CWKp-47gqQ3W2sS3vT96lfx-W6VsKGS4lt0N0W84nK3W7wTcwvW7v19dZ2FdyYkW2VmN8Z5v_0psW4vqw6y83x2VHMJ-2jfm0MQMW3vc9l87xFyyMW7x73rp9csLwZW1pnKkP5vcwSpV8HcHX4PBZlmN2SR_RSRwtVdW1sRnvJ1LhT9Jf6tgkWx04) (sample engagements + case studies). Proposal call Thu 11/19 1:30pm (tiered: conservative / mid / full-send).
- **Walker Sands (11/17, Logan Kramer, Chicago HQ):** 25 yrs, B2B only; manufacturing / supply chain clients (Echo Global Logistics, Hub Group, John Deere, Brady Corp, AMT); AI clients since 2016. PR is 40% of the business; SEO/GEO first, PR added later with the same team. No website work, used to working alongside a web agency like Cultivate.
	- Options: 1-month AI/GEO audit + "facelift"; 3-month SEO/GEO foundation (audits, keyword + prompt research, optimize existing content); retainer $15–20K/mo with content
	- Confirming fit on the owner-operator (B2C-leaning) side; may want a follow-up call, then capabilities deck + budget ranges. No date given
- **Momentic (Tony Van Hart):** intro Thu 11/19 10:30am, last discovery call
- **Timeline:** all proposals in by end of Nov; review with MJ first week of Dec; partner locked by end of Dec, onboarding late Dec / early Jan

## Google Ads Touchbase (Merve, 11/12)
- GA4 audit ~95% complete, no alarming issues; Singapore traffic flagged as bots, will be filtered
- PMax win: cutting low-performing states drove 5–6 leads, most already SQL → campaigns now being split by rep territory / geo clusters
- Microsoft Clarity: Allie setup - done
- **GA4 & GTM audit progress (following the Session Interactive audit):**
	- Three primary form-submission events verified as Key Events and collecting data
	- New `configurator_completion` event built, tested, published in GTM + GA4
	- Inactive `generate_lead` Key Event removed
	- Four GA4 conversion actions set up for Google Ads (final check of GA4 source + Secondary status still recommended)
	- Form submissions confirmed attributed to acquisition channels; exact UTM validation pending
	- MTM office IPs added, GA4 Internal Traffic filter on
	- Suspicious traffic identified (Singapore, Brazil, Vietnam, Argentina); further filtering pending
	- Gravity Forms: four thank-you pages checked; CallRail number shown is from the website pool routing to the main line 708-831-2090
	- GTM: GA4 + Google Ads base tags confirmed separate and needed; Microsoft Ads signup tag that fired on every page view paused and correction published

## Majka Transport — Warranty Claim + Collab Posts
- R218 (2024 23' steel flat-floor end dump) came in with a cracked draft arm; MTM found 100+ impact dents and expects to deny as loading damage, not a defect
- Majka reportedly asking other MTM owners whether it's a manufacturing problem, so it may surface on social
- Two Meta collab posts with Marek still running; any claim or social mention routes to Nick, posts stay up unless the relationship deteriorates
- 
	![[Pasted image 20261118082712.png]]
## Completed This Week
- "Dealer Customer" property live in HubSpot; dealer-bought customers excluded from promo emails (sales checks the box off the warranty card to Drake) — replaces the dealer heads-up comms item
- Section 179 article updated for the current year
- Organic engagement + CallRail metrics added to the Paid Media Tracker
	- monitoring first iteration


## 4D
- Missing larger 4D customers added to HubSpot ahead of the 4D send
	- email blast went out on Monday
		- produced at least 6 inquiries I've been able to track
	- 

## Reps Giving Out Personal Numbers (CallRail Calls, Apr 2025–Oct 2026)
- Bryan Byers: 100 of 717 calls (63 gave personal cell, 37 offered to text from it)
- Bob Nason: 12 of 334 calls (8 gave personal cell, 4 offered to text from it)

