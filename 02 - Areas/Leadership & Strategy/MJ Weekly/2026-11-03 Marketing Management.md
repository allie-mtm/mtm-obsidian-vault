---
type: meeting
status: raw
created: 2026-10-29
attendees:
project:
area:
tags: [hubspot, lead-status, sql, social, ugc]
---

## November & December Promotions
- Expensive time of year to advertise, retailers also targeting our audiences are competing for ad space = elevated CPMs
- Ideally Launch before 11/19 to get time for campaigns to get out of learning before ad costs peak (social platforms - google not affected in the same way)
-  Don't launch or make big edits Nov 20 – Dec 1.
- Last year - Christmas Comes Early | Choose Your Gift
	- Free Tarp or 3.99% APR
- 2026 - DOES NOT APPLY TO STOCK
	- **Holiday Promotion** (Christmas Comes Early)
	- Sales team can begin offering Nov 23rd
		- online on 12/1
	- No discount greater than 2% 
	- Ends December 25th (potential extension thru 12/31)
> 
> PICK ONE
- FREE TARP** (Value up to $3K )
	- Valid with cash deals or outside lien holders
	
- **MTM CAPITAL HOLIDAY FINANCE PROMOTION
	- [See Promotional Rates]((https://docs.google.com/spreadsheets/d/1fR_ThuyV3-47JtISKeqm78n0-N-7StFSQ7kocqNO7Y0/edit?gid=802265039#gid=802265039))
> - **Rates as low as 3.99% APR**
	- Monthly payments as low as $700/mo**
Reduced Deposit Requirement**
> - 10% for credit score 700+
> - 15% for credit score [650-699](tel:650699)
> - 20% for credit score [600-649](tel:600649)

Additional Messaging
- Price freeze through EOY (INTERNAL ONLY)
- Taking final Section 179 orders now 
	- Production slots are limited


## Majka Transport
- Collab posts with KB Bacz (Husband) we have 2 live
- Issue with abuse on trailer thats in Service 
- Plan to keep them live unless I hear the relationship has deteriorated 

## HubSpot Lead Status Cleanup
- **Problem:** reps make contact but forget to move Lead Status to Connected — makes our lead/SQL numbers look worse than reality
- **New workflow (live 10/29):** "Auto Lead Status - Won Deal -> Connected | Qualified"
	- Any rep-owned contact with a Closed Won / Signed Order deal (any pipeline, incl. parts) → auto set to Connected | Qualified
- **Backlog sweep:** Claude checked blank / New / Attempting / Unable contacts for proof of contact
	- Evidence used: rep notes (visits, conversations), email replies, logged/Dialpad calls, 2+ quotes close together (blind quotes alone don't count)
	- [Review sheet](https://docs.google.com/spreadsheets/d/1BXBPIzwYLSASNRDk8SsAbYGeUDuGvUawWy2FhzZKcsI)
	- I review + approve → Claude applies only approved rows and logs every change
	- Lenders, vendors, shippers, staff excluded
- **Ongoing:** monthly check on the 1st, report to me only (reps not emailed)

## Next: SQL Projection (make QTD actually work)
- **Why:** QTD/MTD SQLs always read worse than reality — SQLs lag, and HubSpot back-dates each one to the lead's *original* date, so a live quarter keeps growing later. MJ wants a **projected** SQL number so we can compare quarters apples-to-apples in-flight (target **+30% YoY**).
- **The fix — a maturation (aging) curve:** from history, learn what % of a month's eventual SQLs have shown up by +1 / +2 / +3 months, then project the live quarter → show **Actual → Projected (±range)**. Data-derived version of MJ's "+10–15%" instinct.
- **Order of operations (data quality FIRST — can't build a curve on bad data):**
	1. **Clean up lead statuses** — run the missed-Connected sweep (above) and flip the genuine misses, so the SQL base is actually complete
	2. **Capture the true "became-SQL" date, two buckets:**
		- Normally-flipped → use HubSpot's real status-change timestamp
		- Cleanup-flipped → flip date is artificial (= the day I fix it), so anchor to the **closest qualifying activity** (first email reply / connected call / rep note)
		- *Design point:* the cleanup "apply" step tags each corrected contact, so the timing step knows which bucket it's in and doesn't trust the fake flip date
	3. **Then** build the curve + projection on cleaned, correctly-timed cohorts — and back-test it against a known finished quarter before trusting it
- **Related dashboard asks from MJ (10/29), separate builds:** organic-traffic *engagement* metric (visits over an engagement threshold, any source) + CallRail calls as a signal on the tracker

---

## Pick-Up Folder Card: Tag Us / Get Featured
- **Idea:** add a card to the pick-up folders asking customers to tag MTM on social or send us photos and videos of their trailer for a chance to be featured
- **Why:** more real customer content for organic social, plus customers feel proud showing off their new trailer
- **On the card:**
	- Our handles + hashtag to tag
	- QR code to a simple upload form for photos/videos
	- "Chance to be featured" hook

## Call Transcripts — check Dialpad first, CallRail is the backup
**The goal:** get the questions buyers actually ask on the phone into searchable text. That feeds:
- the website FAQ + content work (real buyer questions, in their words)
- the AI-visibility / GEO measurement (what buyers ask → what we test the AI engines on)
- sales coaching (what's getting asked, where calls stall)

**What we already have (Dialpad → HubSpot):**
- ~4,490 Dialpad calls in HubSpot since Apr 2025 (~2,500 inbound) carry a Dialpad **AI recap** in the call notes. The recap includes a short summary, a call-purpose tag and action items.
- These are **summaries, not transcripts.** The full transcript stays in Dialpad, and HubSpot only has a link to it.
- Many of the recaps are order-status and pickup calls, not buyer questions, so they'd need sorting.

**To research (no cost):**
- Does our Dialpad plan keep **full transcripts**, and how far back do they go?
- Can we export them, in bulk or through the API? Who's the Dialpad admin to grant access?
- If full transcripts are there, we may already have 18 months of real buyer conversations with no new spend.

**CallRail: backup, not the first move.** CallRail tracks marketing-driven inbound calls and their source (Google Organic, Paid Search, Bing, Direct). We keep recordings only, no transcripts, and the keyword field is blank industry-wide. Its Conversation Intelligence is free for 14 days, then $110/mo. It only transcribes calls made **while the plan is active**, so there's no back-catalog and nothing after you cancel. Revisit only if Dialpad can't give us full transcripts. The no-subscription alternative is transcribing CallRail recordings ourselves through the API plus low-cost speech-to-text.

## AI search crawlers — are we blocking them? (Cultivate conversation)
- HubSpot's AEO tool flagged this **high priority**: make sure our robots.txt isn't blocking the AI search crawlers — GPTBot, OAI-SearchBot, PerplexityBot, ClaudeBot, Google-Extended.
- **Why it matters:** AI engines can't cite pages they can't crawl. If those bots are blocked, the entire GEO/AI-visibility push is working against a locked door.
- **The catch:** Cultivate added bot protection over the summer — that may be blocking these exact crawlers. We need them to confirm and allowlist the AI bots, without reopening the door to the bad bots the protection was meant to stop.
- **Action:** have Cultivate verify robots.txt + their bot-protection rules let the AI crawlers through. Logged in the website triage list too.

---

## HubSpot GEO/AEO Tool — what it is + how we use it with our initiatives
**What it is:** HubSpot's new AEO (Answer Engine Optimization) tool — **free in our Marketing Hub Pro beta, now live.** It tracks whether MTM shows up / gets cited when people ask AI engines (ChatGPT, Perplexity, Google AI Overviews, etc.) the questions our buyers ask. You feed it a set of prompts (**capped at 25** on the beta), and it reports our visibility and surfaces recommendations. First real **baseline reads ~Nov 6.**

**Why it matters now:** it makes "are we visible in AI search?" measurable for **$0** — exactly the kind of measurement/foundation work we can run **this quarter, in parallel with finding a GEO partner.** None of it waits on the partner.

**How it plugs into the 2027 plan:**
- **Our free AI-visibility scoreboard (Workstream D).** Baseline now, then quarterly re-checks — the cheapest version of "are we getting cited, by whom, how described," at no spend.
- **It already caught a blocker.** The tool flagged our robots.txt / AI-crawler issue as high priority (see the crawler section above). If the AI bots can't crawl us, none of this works — that's a now-fix, already on the triage list.
- **Recommendations → website foundation.** The AEO fixes it surfaces (schema, content gaps, entity clarity) feed straight into the Cultivate / website foundation work we're already doing.
- **The 25 prompts mirror real demand.** We fill those slots with the actual questions buyers ask — from CallRail call transcription + our prompt-harvest research — so we measure what matters, not guesses. Since it's capped at 25, we rotate prompts as we learn.
- **It arms the partner conversation.** We walk into partner calls with our own baseline and a read on where we're invisible — so we can judge their tool (e.g., Perrill's PAVE) against something real, not a sales deck.

**Caveats (so we don't over-lean on it):**
- It's **beta** — 25-prompt cap, and HubSpot could sunset it or move it behind a paywall. The lean own-run API check (~$30–60/qtr) is our hedge.
- **Can't export via the API** — we capture each quarter's readings manually (screenshot/log).
- A GEO partner may bring their own measurement tool that replaces this — fine; it folds into the scoreboard decision (big bet #3 in the roadmap).

→ Full context: [[2026-11-02 2027 GA4, CRO & GEO — Implementation Roadmap & Owners]] (Workstream D — AI-visibility scoreboard).

## Watch 2904 (V261)
- Michigan Series 28' mech quad / pintle on the line now
- Goal is to sell within 30 days
- Plan marketing post when it comes off the line

## SourceWell Lookalike (LAL)
- Use the SourceWell member list from Curtis Homan to build a lookalike audience once received
	- For end dumps and 4D

## 4D Email Blast
- Confirm the larger customers are in HubSpot before the send
	- Go through the file cabinets and add any missing customers to HubSpot first
- Do a switch to see if we can buy an email list for fork truck rentals (rental companies that rent fork trucks)

## Section 179 Article
- Update the article for the current year

## T473 Post
- Isolated Facebook post for the south rental market
- Confirm tarp/liner status first
- Status: Complete
- 

## Used
- Recreate/boost Ken's posts 
	- status: complete
- Used email blast for November

## Northeast Aluminum (11/3 meeting)
- **Spec intake → sales reference system (w/ Joel)** for new specs we haven't built yet
	- Joel emails engineering drawings + build sheets → intake → Claude turns them into an on-brand sales reference sheet
	- Mostly internal, but branded so sales can forward to a prospect (strip part numbers/internal detail)
	- Estimated weights until the first unit is built + weighed
	- First round: 30' full-frame + 39' frameless (email: "First Round MTM Aluminum Stock Trailers")
- Plan stock-trailer marketing with Bob: 30' builds from 2nd week of Jan, first 39' last week of Jan

## Granola Recap
**Granola ID:** not_4rm980stsx3361  
**Recorded:** 2026-11-03  
**Attendees:** MJ Leman  
**Transcript:** [[_Granola Inbox/Transcripts/2026-11-03 Marketing Management-transcript.md]]  
**Granola link:** https://notes.granola.ai/d/8c390587-293c-40e4-a0fe-da06e11eb989

# Frankie Graham Situation

- Keeping the wife listed as agent; communicating only with the husband
- Leaving the listing live as a show of good faith until told otherwise
- Brian and Steve asked to flag if things deteriorate
- Already excluded Frankie from ads and geo-targeted his West Virginia town
  - Unclear if exclusions are working or if he’s just losing steam
- Last hidden comment spotted around the previous Monday

# Q4 Holiday Promotion

- Reprising the “Christmas Comes Early” free tarp promo from Q4 2025
  - Free tarp valued up to $3,000 (down from $3,500 last year)
  - Max discount 2% (down from 3%)
  - No custom tarps, no stock trailers
  - Valid with cash deals or outside lienholders; not valid with MTM Capital promotional rates
- MTM Capital alternative: 3.99% rate, reduced deposit
- Tarp cost clarified with Liberty: lowest-end precision tarp costs \~$1,600, so actual giveaway cost closer to $50K vs. the $78K face value
- Timeline:
  - Sales team can start offering November 16th
  - Promotion goes live online November 23rd; officially December 1st
  - Runs through December 31st

# GEO/AEO Partners and Internal Measurement Tool

- Researched a list of potential GEO/AEO partners; Claude used for initial breakdown of each
  - Two higher-end options (Godfrey, Stratabeat) kept in the mix for PR/credibility capabilities
  - Priority: cutting-edge GEO technical expertise over industry-specific experience
- Next step: condense the list, book half-hour speed-dating intro calls, ideally batched on one day
- Cloudflare bot-crawling restrictions (flagged by Cultivate over the summer) may block AI crawlers
  - No confirmed fix; use this as a qualifying question when vetting partner firms
- HubSpot GEO/AEO tool running in parallel
  - Capped at 25 prompts per week; custom prompts built from Facebook comments and search queries
  - Only one week of data so far; monitoring for movement before swapping prompts

# Sales Data and Call Transcription

- Dialpad transcribes calls but only sends summaries to HubSpot, not full transcripts
  - Claude needs full transcripts to scrape sales call data effectively
- Forklift rental company list: quick search to see if a list can be purchased (rental companies, not end users)
  - Step 1: procure list; Step 2: send email blast

# Next Steps

- **Ask Dan about Dialpad full transcript export**

  Need full call transcripts in HubSpot for Claude to analyze; summaries alone are insufficient.
- **Research and book GEO/AEO partner speed-dating calls** (Allie)

  Condense partner list to cutting-edge technical players; batch half-hour intro calls on one day.
- **Confirm tarp cost and options with Liberty** (Allie)

  Get a spreadsheet of labor and material cost for the lowest-end tarp to finalize promo value.
- **Search for purchasable forklift rental company list** (Allie)

  Brian wants to target Midwest rental companies; step 1 is procuring a list for outreach.

---

Chat with meeting transcript: [https://notes.granola.ai/t/cb878b0c-d229-457e-9db2-14e954caaa74](https://notes.granola.ai/t/cb878b0c-d229-457e-9db2-14e954caaa74)
