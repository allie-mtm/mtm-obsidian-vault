---
type: meeting
status: raw
created: 2026-12-10
attendees:
project:
area:
tags: [mtm-spec-check, engineering, sales, app, claude-api, budget, mtm-capital, hubspot, xait, financing, training, employee-gifts, traild]
---

## MTM Spec Check: Sales Spec Lookup App

- App where sales types a spec question and gets the answer from engineering's top-level prints, with that section of the print shown
- Requested by engineering to cut the spec questions going to Joel
- Version 1 is built, not live; 28 prints loaded in testing
- Internal only: one team login, every question logged by rep name

### Cost

- Billed per question through the Claude API, about 33 cents each (estimate, not yet measured)
- Separate from the Claude Team plan; no monthly fee or seats

| Questions per workday | Per month |
| --- | --- |
| 5 | about $35 |
| 20 | about $140 |
| 50 | about $350 |

- Spend is prepaid, so the credit loaded is the ceiling
- Planned limits: per-rep daily cap, monthly budget ceiling, repeat questions answered free
### Needs approval
- Claude API 
- Suggested pilot: $50 prepaid, about 150 questions, to measure real cost, speed and accuracy

### Claude API setup

| Step | Link |
| --- | --- |
| Create the account | https://platform.claude.com |
| Add prepaid credit (auto-reload off) | https://platform.claude.com/settings/billing |
| Set a monthly spend limit | https://platform.claude.com/settings/limits |
| Create the API key | https://platform.claude.com/settings/keys |
| Published pricing | https://www.anthropic.com/pricing |

## Quote Activity: Bryan, Bob, Eduardo, Carl

- Deals created by the 4 new-trailer reps, counted through 12/15 at 1:50 PM
- Today is a partial day for 2026; Dec 15, 2025 is a full day

| Window | 2025 | ==2026== | Change |
| --- | --- | --- | --- |
| Last week, Mon–Fri (Dec 8–12, 2025 vs Dec 7–11, 2026) | 34 | ==59== | +74% |
| Dec 1–6 | 65 | ==54== | −17% |
| Today, so far (Dec 15) | 13 | ==4== | Partial day |
| December to date (1st–15th) | 112 | ==131== | +17% |
| November | 219 | ==192== | −12% |

### By rep

| Rep | Dec 8–12, 2025 | ==Dec 7–11, 2026== | Dec 1–15, 2025 | ==Dec 1–15, 2026== | Nov 2025 | ==Nov 2026== |
| --------------- | --------- | --------- | ------------ | ------------ | -------- | -------- |
| Bryan Byers | 17 | ==17== | 49 | ==42== | 73 | ==63== |
| Bob Nason | 5 | ==18== | 21 | ==35== | 58 | ==61== |
| Eduardo Benitez | 7 | ==11== | 24 | ==24== | 54 | ==42== |
| Carl Puetz | 5 | ==13== | 18 | ==30== | 34 | ==26== |

- Bob (+14) and Carl (+12) drive the December gain; Eduardo is even with last year
- Bob is the only rep ahead of last year in November
- Bryan is behind last year in December so far (42 vs 49); about even through yesterday (41 vs 42)

## AEO/GEO Partner: Top 4

| Partner        | Per month      | Year one  | Best at                                                        |
| -------------- | -------------- | --------- | -------------------------------------------------------------- |
| Seer           | $14,896–19,130 | $179–230K | AI search strategy, testing and tracking                       |
| Straight North | $6,000–12,000  | $72–144K  | Writing, publishing and site fixes                             |
| iPullRank      | $30,000–36,667 | $360K     | Most advanced technical methods                                |
| Stratabeat     | $8,000–22,000  | $96–264K  | Strategy built around HubSpot sales data; writing from $15K/mo |

- Full comparison: https://claude.ai/artifact/6v7uwaNGV6VfF3dbTzZvvZ
- What each monthly fee buys: [[2026-12-15 AEO-GEO Finalists — What the Monthly Fee Buys]]

### Recommendation: 
**The real choice:** 
- Seer for technical leadership at a fair price, with Allie and Cultivate doing the work;  
- Straight North for the most hands-on output per dollar, with less technical depth and a tactics question to settle. 
- iPullRank becomes the clear technical pick only if it re-prices.

### Seer: Pricing

| | Foundation | Growth |
| --- | --- | --- |
| AI search (GEO) | $82,630 | $94,030 |
| SEO | $83,300 | $91,380 |
| Technical SEO | $12,820 | $16,800 |
| **Total, 12 months** | **$178,750** | **$202,210** |
| **Per month** | **$14,896** | **$16,851** |
| With 10 articles added (+$27,350) | $206,100 ($17,175/mo) | $229,560 ($19,130/mo) |

- Growth adds 2 more AI search tests (6 vs 4), 40 more flexible hours a year (100 vs 60) and expanded reporting
- Their 3x return leaves out the AI search cost; on the full Foundation fee it's about 1.6x, in revenue, not profit
- 12-month price with a rolling 30-day out; notice at the end of month 5 would mean about 6 months paid (~$89K on Foundation)

### Straight North: Pricing

- Monthly fee builds a pool of credits; their strategist spends them on content, audits and fixes
- Unused credits roll over; 18- and 24-month terms add bonus credits
- They suggested paying for spots on some "best of" lists, with our approval

![[Straight North Credit Model - 6K.png]]
![[Straight North Credit Model - 12K.png]]
![[Straight North Credit Model - Menu.png]]

### If we only partner 3–6 months

| Partner | 6-month cost | Short-term fit |
| --- | --- | --- |
| Seer | ~$89–101K | Best fit: they plan, we do the work |
| Straight North | ~$36–72K | Lowest cost, but less skill transfer; 6-month term only offered verbally |
| iPullRank | $200K | Built for short terms; 3-month pilot is $110K with no tracking |
| Stratabeat | ~$48–132K | 6-month minimum, per their website |


## 4D Spec Sheets: Updated in HubSpot
https://app.hubspot.com/templates/44009009/?page=1&folder=31447664

- Digital versions of all 18 Lift-a-Load and Lo Riser spec sheets updated in HubSpot Documents for the team
- Existing links and view history kept; anything already sent now opens the updated sheet
### Message templates

- 18 new 4D quote templates in HubSpot's "4 Degree" folder, one per model, shared with the whole team
- Each includes the updated spec sheet and the Lift-a-Load or Lo Riser demo video
- Carl's existing 4D quote templates updated to show the new spec sheets

## Lead Gen Welcome Flow: Optimization

- All 20 welcome emails (5 steps, unassigned + each rep) rebuilt in the new email design
- Warranty and Financing emails rewritten to be more engaging; Warranty leads with the 5-year warranty, with 7 years noted as exclusive to 2027 models
- Financing email now links straight to the MTM Capital application (Apply Now), alongside Learn More (to the MTM Capital page)
- New design went live 12-15 in all 20 emails. Old versions were kept so they can be compared at 6 and 12 months (June and Dec 2027)

### Spanish MTM Capital Application

- No Spanish version of the MTM Capital application exists; the Spanish Apply button goes to the English form for now
	- Should we make a Spanish version?

## MTM Capital: HubSpot Onboarding

- Christine, Patricia and Lexie now have HubSpot access; intro walkthrough held 12/9
- One-page HubSpot quick guide made for the team
- Sales team told 12/14 to expect notes and tasks from MTM Capital in HubSpot

### Financing deals

- Financing marked on a Xait quote now syncs to the deal in HubSpot
- Those deals get a "Financing" tag automatically, so MTM Capital can filter their views to financing deals only
- New Trailer pipeline only; Xait doesn't feed 4D, Used or Rentals
![[Pasted image 20261215081035.png]]
### Next: Lexie

- In-depth, one-on-one HubSpot training in January as part of the move into rentals
- Rental lead assignment and email automations to be switched from Ken to Lexie

## Post-Purchase Email Flow

- Automated emails to new and used trailer buyers, built in HubSpot
- Triggered by the Acumatica Trailers Shipped reports; starts about 3 weeks after a customer's last trailer ships, so multi-unit buyers get it once
- IT request submitted to email the New and Used Trailers Shipped reports every other week (Angel CC'd); manual export until then
- New, shorter post-purchase survey built in Jotform (about 2 minutes, 2 pages); replaces the current CSAT form at launch
	- New survey: https://form.jotform.com/263484813908164
	- Current CSAT form: https://form.jotform.com/240234377696161

### Emails

| #   | When                              | Email                                                                   |
| --- | --------------------------------- | ----------------------------------------------------------------------- |
| 1   | ~3 weeks after last trailer ships | Simple thank-you from their rep + post-purchase survey (free gift kept) |
| 2   | ~1 week later                     | Parts & service intro + how-to videos                                   |
| 3   | ~4 weeks later                    | Customer photo/video request                                            |

- More people will likely answer the survey. The customer knows their rep, so a link from the rep feels like a favor to someone they know. Coming from the owner, it can read like a form letter.
- Keeping MJ for specific moments makes his emails count more. If his name only shows up on things that matter, people open them.
## Employee Christmas Gifts: Marketing Expense?

- Should employee Christmas gifts be billed under as a marketing expense?
	- Not approved in Traild yet


## Christmas Deal: Sales Rep Follow-Up Emails

- One-email HubSpot sequence set up for Carl, Bob & Bryan; it sends from his own inbox and reads like a personal note
- Pushes the FREE tarp or 3.99% APR before the deal ends, with the goal of getting people on the phone for a quote
- Goes to people he quoted who didn't buy, plus leads he hasn't been able to reach
- Leaves out dealers, detractors, 4D contacts and anyone he personally emailed in the last 4 weeks


| Rep   | Enrolled as of 12/15                              |
| ----- | ------------------------------------------------- |
| Carl  | 349                                               |
| Bob   | 919                                               |
| Bryan | 450 of 958 (rest on Thursday; 500/day send limit) |

## Texas Asphalt Spec: New Landing Page
https://www.mtmtrailers.com/?page_id=5153&preview=true

- New page for the Texas Asphalt Spec ads, which currently go to the sold T119 inventory listing
- Covers why to run a trailer over a super dump, with specs, FAQs, a quote form and a testimonial from Jesus at 915 Haulers
- Draft, not live; edits still open (preview opens only when logged in to WordPress)

## Granola Recap
**Granola ID:** not_mwnom80qn0c6yz  
**Recorded:** 2026-12-15  
**Attendees:** MJ Leman  
**Transcript:** [[_Granola Inbox/Transcripts/2026-12-15 Marketing Management-transcript.md]]  
**Granola link:** https://notes.granola.ai/d/c5d9a359-72a4-43c5-8b4d-f0bc86ef2884

### Sales Activity and December Push

- Personalized outreach sequences set up for Bob, Carl, and Brian
  - Targeting contacts marked “attempting to contact” over the past 12-15 months
  - Also targeting anyone who received a quote, excluding the last 6 weeks of active contacts
  - Emails sent directly from reps’ inboxes, not marketing-branded
  - Price objection line added: inviting prospects to name their number
- Brian has a large deal in progress (another ~20-trailer order from a previous customer)
  - Keeping it quiet from the rest of the team intentionally
  - Confident to close ~22 trailers by end of week, including 2 sold today
- Ad spend being scaled down toward month-end to avoid overspending

### SEO/GEO Partner Shortlist

- Four vendors evaluated; effectively down to two: Straight North and Seer
  - iPullRank ruled out: $30K-$36K/month, most technically advanced but unaffordable
  - Stratabeat and others: solid but more “tell us what to do” models, content costs extra
- Straight North (Chicago-based)
  - $6K or $12K/month, full-year retainer
  - Credit-based pricing: flexible, credits roll over (client-side delays accounted for)
  - Will actually produce content (infographics, listicles, landing pages) without an extra tier
  - Has in-house developers; contact has family in Peoria, offered to visit
  - 2 calls/month: one biweekly check-in, one monthly review
- Seer
  - $15K-$20K/month, 30-day exit clause
  - Strongest on technical strategy and AI search; proactively flagged the blocked AI crawlers issue
  - Base model is advisory only: content production requires a higher tier
  - Would rely on Allie and Cultivate for implementation
- Budget confirmed at $9K-$10K/month
- Lean toward Straight North: affordable, local, produces content, can be a long-term partner
  - Seer considered as a short-term technical sprint option (3-6 months then exit), but less compelling
  - Round 1 needs are not rocket science; save the expensive technical firepower for later

### HubSpot, MTM Capital, and Internal Tools

- 4 Degree print materials: design done, digital versions uploaded to HubSpot (18 of 19 models)
  - WingJack excluded: waiting on updated logo from Cultivate
  - Jill onboarded to message templates and quote templates; shown updated spec sheets and demo videos
- Lead gen welcome flow updated: refreshed design, improved financing and warranty messaging (5-year and 7-year)
- MTM Capital HubSpot setup underway
  - Preliminary training done with Lexie; deeper dives planned after the new year
  - Quote/financing data from Excite now syncing to HubSpot (Daniel’s project, completed)
  - Custom deal tag property created so financing team can filter their deals easily
  - Sales Pro seat provisioned for Lexie; Christine and Patty will need the additional features
- Joel requested a Claude API-powered spec sheet Q\&A tool to reduce sales team calls
  - Estimated ~$0.33/query; low priority, not being pursued now
  - Suggestion: Nick should route sales-to-engineering calls; Joel could use Claude directly without a custom app
- Post-purchase email flow and CSAT survey: back in progress with Angel; condensed survey proposal ready, not high priority this week
- Christmas gifts (employee apparel/hoodies): to be approved under marketing expense

### Next Steps

- **Send Straight North proposal deck**

  Requested for review before reaching back out to the vendor.
- **Reach out to Straight North and Seer for deeper technical due diligence**

  Focus on developer backgrounds, team size, and whether they have a physical Chicago office to visit.
- **Schedule visit to Straight North's Chicago office**

  Confirm they have a physical location; meet the technical team and owner before committing.
- **Comment in Wrike on the billboard approval**

  Tag Lynn to let her know the decision is on hold intentionally.
- **Schedule deeper HubSpot training with Lexie after the new year**

  Focus on Sales Pro features for Lexie, Christine, and Patty.

---

Chat with meeting transcript: [https://notes.granola.ai/t/f2050692-815f-4964-bceb-380b7b9d8f03](https://notes.granola.ai/t/f2050692-815f-4964-bceb-380b7b9d8f03)
