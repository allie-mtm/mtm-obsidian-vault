---
type: project
status: active
created: 2026-10-20
updated: 2026-10-21 (rev 3)
owner: Allie Mikenas
tags: [website, ga4, gtm, cro, seo, geo, callrail, hubspot, project-plan, 2027-planning]
related:
  - "[[2026-10-07 GA4 Key Events & Website Optimization — Compiled Notes]]"
  - "[[2026-10-01 Marketing Presentation — Slides & Talk Track]]"
  - "[[2026-09-28 Demand Gen & Lead Source Research (MJ Homework)]]"
  - "[[2026-09-24 Marketing Planning]]"
  - "[[2026-05-14 MTM Trailers × Session Interactive _ Strategic Review]]"
---

# GA4, CRO & GEO: Master Project Plan

**Goal:** Make mtmtrailers.com measurable (every lead path counted as a GA4 Key Event and fed to Google Ads), fix the conversion path on the site, and run the GEO content program, with the AI department doing everything that doesn't require a human login or a judgment call.

**Allie's role:** review, access, decisions, questions. Nothing else lands on her unless this plan says so.

**Where this sits in the 2027 plan (Oct 1 deck, slide 20 + 22):**
- *Develop Marketing Channels* → GEO/AI partner (pilot ourselves Q4, partner 2027), FAQ + consideration content = **Workstream A (GEO)** here.
- *Optimize Collateral* → "fix GA4 key events" = **Workstream B (Measurement)** here; audit ad campaigns + email flows depend on it.
- *Content Is Everything* → the marketing-assistant hire takes over publishing/video in Phase 5 when they land.
- Slide 22 calendar: **Q4 2026 set the stage → H1 2027 activate → H2 2027 scale.** This plan uses the same three buckets.

**Source material:** Session Interactive deck + Nate Tower report (May 2026), Perrill AI Visibility report (Apr 2026), the compiled notes above, the 10/20 GEO roadmap discussion, the 10/20 gap review, Allie's event context (10/21).

---

## 0. Operating rules (apply to every owner, every task)

1. **No live change without Allie's written OK.** "Live change" = publishing a GTM container version, marking or unmarking a Key Event, changing a Google Ads conversion action, editing a WordPress page or Gravity Form, changing a CallRail or HubSpot setting, or sending an email to an outside party. Prepare it, show it, wait.
2. **The AI department is draft-and-research only.** It reads HubSpot, the vault, the public site, and (once keys exist) the AI engines. It writes only to this project folder in the vault and to Gmail *drafts*. It never publishes, sends, deletes, or edits a live system.
3. **No assumptions. Unsure = ask Allie before acting.** If a task needs a fact the AI dept doesn't have (which form, which page, what a field means, whether something is in scope), it writes the question into §11 Open Questions, marks the task `blocked: Qn`, and moves to the next task. It does not fill the gap with a guess, a "probably," or a best-practice default. An unanswered question is a stop, not a license. This includes anything about MTM's products, pricing, inventory, sales process, or people.
4. **Every tracking change gets three things:** a DebugView test before it goes live, a dated note in the GA4 annotations / GTM version description, and a line in the Change Log at the bottom of this file.
5. **Test submissions are labeled.** Any test form submit uses first name `TEST`, last name `DELETE`, and Allie's email, so it can be purged from HubSpot afterwards.
6. **Measure before you change.** No CRO changes ship until Key Events have produced ~30 clean days of baseline (Phase 3 is gated on Phase 1).
7. **Secondary before primary.** Key Events go into Google Ads as *secondary* conversions first. Switching any to primary is an explicit Allie + Merve (+ MJ) decision because it changes bidding.
8. **Drafts carry sources.** Any factual claim in GEO content points to a transcript line, spec sheet, or vault doc, or it is marked `[NEEDS SME]`. Nothing about MTM trailers gets written from general knowledge.

---

## 0a. Business context for events (from Allie, 10/21)

These facts shape every event definition below. Don't design against an e-commerce model.

- **Nothing is purchased online.** There is no checkout, cart, or online payment. Every sale closes through a sales rep. So: **no `purchase`, `add_to_cart`, or e-commerce events.** The website conversion is a *conversation started*: a trailer inquiry, quote request, configurator completion, phone call, or HubSpot LP form.
- **Revenue source of truth = the Sales Performance sheet and Acumatica (ERP). Not HubSpot.** HubSpot deal stages are only as accurate as the reps' upkeep, so nothing in this plan treats a HubSpot closed-won as revenue. Any "did this lead become a sale" step works from a **staged copy of the Sales Performance sheet** (never the live company-wide sheet) and, if access is ever granted, Acumatica exports. HubSpot's job in the loop is narrower: it holds the contact and the click ID that lets a confirmed sale be matched back to the ad click. Acumatica access for the AI dept is unconfirmed (Q15); the plan works without it.
- **Stock inventory exists on the site for New, Used, and Rental trailers**, but it is browse-only. Inventory and product pages are *consideration* pages. We track them as engagement (which inventory got looked at, which led to inquiries), never as Key Events.
- **Gravity Forms are dynamic.** The inquiry form on each trailer page pulls that specific trailer's details into the submission. That means one form, many contexts. The GA4 event must carry **the trailer context as event parameters** (which trailer, inventory type New/Used/Rental, material, frame type, stock number if present) so Key Events can be split by what people asked about. It also means **Rental/Used routing can likely be derived from the page's trailer data instead of a new form field** (T-2.2 is re-scoped accordingly; AI confirms the available fields in T-1.5 before anyone touches the form).
- **Product schema:** no price online, so `Product` schema is written without `offers.price`. Whether to include `offers.availability` (InStock for inventory units) is Q11 for Allie.
- **The funnel we measure:** *landing page → category/product/inventory view → inquiry or call → (HubSpot) lead → connected → quote → (Sales Performance / Acumatica) sale.* GA4 owns the first three steps, HubSpot the lead and quote stages, the Sales Performance sheet and ERP the sale. None of the three pretends to own another's stage.

---

## 1. Owners

| Code | Who | Does |
|---|---|---|
| **ALLIE** | Allie | Access grants, decisions, reviews, outside-party sends |
| **AI** | AI department (Claude Code, this project) | Research, audits it can do from the outside, specs, drafts, reconciliations, GEO content, the quarterly AI-visibility check |
| **MERVE** | Merve (Google media buyer) | GA4 admin, GTM, Google Ads, CallRail↔Google links, Gravity Forms items she accepts |
| **CULT** | Cultivate (web agency, retainer) | WordPress template/CSS/nav changes, redirects, schema, new category pages, Spanish |
| **SOCIAL** | Social media buyer | Meta / TikTok pixel events to match the Google event map |
| **MJ** | MJ | Confirm CallRail stays on; approve anything touching budget, bidding strategy, or the GEO agency partner |
| **ASSIST** | Marketing assistant (hire pending, 2027 plan) | Takes over Phase 5 publishing, video, and social posting when onboarded |

---

## 2. Roadmap aligned to the 2027 plan

| Bucket | Window | This project delivers | 2027-deck item it serves |
|---|---|---|---|
| **Q4 2026: Set the stage** | Oct 21 – Dec 31 | GA4 Key Events live + annotated baseline · CallRail in GA4/Ads · measurement plan + event map · Merve & Cultivate handoffs sent · Cultivate foundation tickets (301, schema, category pages) · **GEO Pillar 1 published (~Dec 1) + its first third-party pitches sent** · product-page title/meta brand fix · GEO/AI partner brief + shortlist · AI-visibility baseline run (early Jan) | "GA4 fixed" · "GEO/AI partner" (pilot ourselves) · "FAQ + consideration content" |
| **H1 2027: Activate** | Jan – Jun | GEO Pillars 2–4 live + LinkedIn per pillar · CRO template changes shipped (after 30-day baseline) · sale matchback (Sales Performance → HubSpot click ID → Ads offline upload) · social pixel parity · bidding decision (primary conversions) · GEO/AI partner signed (if chosen) · third-party placements live (trade media, dealer roundups, forums) · Q1 + Q2 visibility re-checks · tracker app shows conversions | "GEO live" · "ads on clean data" prep · "email flows rebuilt" gets UTM + key-event data |
| **H2 2027: Scale** | Jul – Dec | Pillars 5–6 + first refreshes (May shoot footage) · Q3 + Q4 re-checks · cost-per-SQL by channel reported from clean data · GEO measured against SQLs for the 2028 plan | "new channels producing SQLs" · "cost per SQL held" · "2028 plan on measured results" |

**GEO is the lead workstream.** It's the only piece that produces visible traction before year end without waiting on access or agencies, so Workstream A starts the day this plan is approved.

**Cross-initiative hooks (so other 2027 items can plug in later, not built here):**
- Direct mail / physical remarketing (slide 21): reserve a dedicated CallRail number + a `utm_source=mail` landing path in the measurement plan (T-1.16) so mail is attributable when it starts in H1.
- Spec sheets (Optimize Collateral): pillar spec tables are written once and reused in the spec-sheet refresh.
- TikTok series (Content Is Everything): each pillar packet includes the phone-video script; the assistant turns it into the series.
- Email flows rebuild: uses the UTM convention (T-4.3) and the Key Events for flow triggers.
- Paid media tracker app already reconciles against staged Sales Performance quarter copies; T-4.1 reuses that staging path rather than inventing a second one.

---

## 3. Allie's queue (everything that needs you, in order)

**This week**
- [ ] A-1 Confirm who *owns* the GA4 property, GTM container `GTM-WV4SJ6R`, Search Console, and the Google Ads account (MTM Workspace vs. Cultivate vs. MJ's old agency). *GA4 → Admin → Account access management; GTM → Admin → User management; GSC → Settings → Users; Ads → Tools → Access. Screenshot each to the AI dept.*
- [ ] A-2 Grant Merve **Editor** on GA4 and **Publish** on GTM (or confirm she has it). The AI dept gets nothing in Google; it works from the outside.
- [ ] A-3 Answer (or forward to Merve): what is Google Ads optimizing to today: its own conversion tag, a GA4 import, or nothing?
- [ ] A-4 Decide the Gravity Forms owner for WordPress-side edits: you, Merve, or a WP contractor.
- [ ] A-5 Review and send the updated Merve email (T-0.6) and the Cultivate email (T-0.7). Attach the 4-page Session excerpt from your Desktop to Merve's.
- [ ] A-6 Decide primary conversion events. **Recommendation:** `trailer_inquiry`, `get_a_quote_inquiry`, `configurator_complete`, first-time call = primary candidates; `contact_form_submission`, `newsletter_signup` = secondary.
- [ ] A-7 LinkedIn cadence for GEO. **Recommendation:** one article per pillar (every 6 weeks) plus lighter posts from the same packet.
- [ ] A-8 OK the AI dept to run **one labeled test submission per form** (needed for T-1.5). Creates 3–4 TEST/DELETE contacts in HubSpot that you delete afterward.
- [ ] A-9 OK ~$50/quarter in API credits for the AI-visibility check. Keys live in a local `.env`, never the vault.
- [ ] A-10 Book the Pillar 1 SME session (20–30 min with MJ, James, or engineering on steel vs. aluminum) for the week of Nov 3. Granola records it.

**Ongoing**
- [ ] Review each AI-dept packet in `Website GA4 & CRO/Review Queue/` (status field `awaiting-allie` → `approved` / `revise`).
- [ ] Answer new §11 questions as they appear; the AI dept stops on them, it doesn't guess.
- [ ] 30-day Clarity review with Merve (T-6.1). Quarterly: visibility re-check + refresh recommendation (T-6.3).

---

## Workstream A: GEO content program (starts now; Phase 5 tasks)

Work order = `GEO Content Roadmap.md` (T-0.3). The AI department runs the loop; Allie reviews each packet; the assistant takes over publishing when hired.

**Topics are chosen by research, not from a list.** The audit gaps (Perrill's 21 zero-visibility prompts, Session's keyword gaps) are *inputs*, not the decided topics. Each pillar slot is filled by T-5.0 below, with a written case for why that topic, for MTM, now.

**T-5.0 Topic research + proposal (AI, before every pillar; first run Oct 27–31):**
Produce `Pillars/Topic Proposal P{n}.md`: 3–5 candidate topics, each scored and argued on all five of these, with sources:
1. **Timing / seasonality:** where the buyer is in the year when the page would publish *and* 6–12 weeks later when it ranks: construction season start/stop, year-end equipment purchases (Section 179 / tax timing), spring fleet prep, aggregate and paving season, winter downtime when owners research. Pulled from Google Trends / Search Console month-by-month for the candidate terms, not assumed.
2. **Industry context right now:** what's actually moving in the end-dump / heavy-haul market this quarter: regulation or spec changes, steel vs. aluminum pricing, data-center and infrastructure earthwork demand, competitor launches, trade-show calendar. Found by current web research with dates, not general knowledge.
3. **MTM fit:** which MTM product, program, or strength the topic lets us lead with (steel and aluminum end dumps; FF / QF / frameless; 4D Lo Riser® and Lift-a-Load®; rentals and used inventory; leasing; Uptime Protection; factory-direct; Midwest-built) and what real sales questions it answers: pulled from Granola sales/leadership transcripts, HubSpot conversation threads, and the CSAT responses in the vault. If the AI dept can't find MTM-specific evidence for a topic, it says so.
4. **Demand + AI-citation gap + placement targets:** monthly search volume and current MTM position (Session / GSC), which AI prompts return zero MTM citations (Perrill), who gets cited instead today (live check), and **which third-party outlets the AI engines are citing for this cluster** (trade publications, dealer sites, forums, YouTube channels). Those outlets become the pillar's placement targets in T-5.7.
5. **Reuse value:** what the topic yields for the other 2027 initiatives (spec sheets, TikTok series, direct-mail insert, email flow, 4D push) so one SME session feeds several deliverables.
Each candidate ends with a one-paragraph "why this, why now, why MTM" and a recommended pick. **Allie picks** (or sends it back). No pillar starts without a picked proposal.

**Pillar slots (6-week cadence):**

| Slot | Topic | Target publish | Bucket |
|---|---|---|---|
| 0 | Category-page copy for Cultivate's steel + aluminum pages (T-3.3) + product-page title/H1/meta brand fix (Perrill quick win). *Foundation, not a topic choice.* | Nov 14 | Q4 set the stage |
| 1 | **From T-5.0 proposal #1: delivered 2026-10-21** → `Review Queue/P1 Topic Proposal/` (Allie picks; 3 blocking questions in §9 of the proposal). The audit's strongest candidate is the steel-vs-aluminum comparison (14 zero-citation prompts, the AI Overview answers from a dealer today), but it goes through the same research and case as the others. | ~Dec 1 | Q4 set the stage |
| 2 | From proposal #2 | ~Jan 12 | H1 activate |
| 3 | From proposal #3 | ~Feb 23 | H1 activate |
| 4 | From proposal #4 | ~Apr 6 | H1 activate |
| 5 | From proposal #5 (May shoot footage) | ~May 18 | H1 → H2 |
| 6 | From proposal #6 | ~Jun 29 | H2 scale |
| 7+ | Informed by the Q2 visibility re-check | H2 | H2 scale |

**Revised 2026-10-22 (Allie):** no per-pillar SME session. Facts come from the department's fact base (`~/mtm-ai-dept/knowledge/`, built from sales-meeting transcripts + engineering documents, refreshed as new transcripts land); gaps become `[NEEDS SME: …]` placeholders in the draft that Allie answers inline, and the 2–3 highest-value ones go on the existing weekly sales-meeting agenda (Granola records it). Topic selection is a quarterly slate (3 pillars), not a per-pillar proposal; the department drafts the slate topic directly and delivers a ≤ 400-word cover + the packet + a short review record. Only business decisions reach Allie (max 3–5). T-5.1/T-5.2 fold into the packet run; A-10 (SME booking) is retired. Engineering docs request drafted in Gmail (Allie adds the recipient).

**Per pillar (v1.1):**
- **T-5.1 Gap research (AI, wk 1):** for the pillar's prompt cluster, record who is cited today across ChatGPT / Perplexity / AI Overviews, pull their pages, extract structure, specs, FAQ phrasing, headings. Output: `Pillars/P{n} Competitor Brief.md`.
- **T-5.2 Sales-meeting agenda questions (AI, with the packet):** the 2–3 placeholders worth a human answer, phrased for the weekly sales meeting; answers arrive via the Granola transcript and the fact-base refresh.
- **T-5.3 Draft the packet (AI, wk 2–4):** owned page (answer-first H2s, spec table, FAQ, Product/FAQPage JSON-LD), LinkedIn article, **a contributed-article version for third-party placement (T-5.7)**, one phone-video script + shot list, 1 forum answer, an email blurb, **and a full social set for every channel MTM posts on**. Every spec claim carries a source tag; unsourced = `[NEEDS SME]` (rule 8).
  **Social set per pillar (all channels, scheduled across the 6 weeks):**
  - Channels (per Allie, 10/21): LinkedIn article; Meta posts + Reels on the main MTM Trailers page and on the whitelisted rep pages, routed by territory/line (4D → Carl; used/rental → Ken; parts → Drake; regional → territory rep) in the rep's own voice; TikTok video; YouTube landscape + Shorts; Reddit only when the topic has a real thread to answer; anything else proposed with a reason, never assumed.
  - Per channel: 3–5 posts in that channel's native shape (hook-first captions, length and hashtag approach per platform, video aspect ratio and length for Reels/TikTok/Shorts, carousel or single-image notes, CTA to the pillar page or the quote form with the right UTM from T-4.3). Each post names its asset (which clip from the shot list, which photo, or a graphic brief) and a suggested post date.
  - Social copy is written into the **Social Copy tab of the copy approval sheet** (existing approval flow), with the pillar name in the campaign column, so it's reviewed where social copy already gets reviewed. The packet in the vault links to those rows.
  - Voice: the social voice rules apply the same as the page (rule 8 + T-5.4), plus the Uptime Club and leasing guardrails, and the "Sales Person voice" rule when a post is written as a rep.
- **T-5.4 Two review passes (AI, wk 4, separate context):** *fact reviewer* (every source tag resolves; fail on unsourced spec/price/warranty/competitor claims) and *voice reviewer* (Copy Voice & Standards; Lo Riser® / Lift-a-Load® spelling; "if" not "when"; no dealer disparagement; never name the leasing partner; no "one more way" leads; Uptime positioning = confidence not defect; 7-yr warranty = 3 yrs at 100% then prorates). One revise cycle, then escalate to Allie.
- **T-5.5 Allie review (wk 5):** packet lands in `Review Queue/` with `status: awaiting-allie`.
- **T-5.6 Publish (ALLIE / ASSIST / CULT, wk 5–6):** LinkedIn + social by Allie/assistant; the page by Cultivate (or Allie in WP) with schema; AI verifies tags + schema after; Merve annotates GA4.
- **T-5.7 Third-party placement (AI drafts every pillar from Pillar 1; Allie sends):** AI models cite third parties more than brand sites, so every pillar is also pushed *off* mtmtrailers.com. Per pillar:
  1. **Target list** from T-5.0 item 4: the outlets actually cited for this cluster today, ranked. Standing candidates: Allie's named outlets (**trailer-bodybuilders.com**, **constructionequipment.com**, **rermag.com** for rentals + heavy-equipment lines), plus trade media from the audits (forconstructionpros, truckinginfo, overdriveonline), dealer/roundup sites (kenfeagin, haulit, wallworktrucks, midcosales, constructiontrailerspecialists), communities (thetruckersreport, Reddit, newagtalk), and YouTube channels. For each: what they publish (contributed articles, expert quotes, product news, listings), the editor/contact if public, and submission rules.
  2. **Three placement assets** in the packet: a contributed-article version of the pillar (different angle and title from the owned page so it isn't a duplicate, byline MJ or Allie, links back to the pillar page), a 150–250-word expert-quote / Q&A block for roundups and "best of" lists, and a product-news item when the pillar touches a product (e.g., aluminum line, 4D).
  3. **Pitch drafts** per target (first pitches go through Dan Elm; the unplaced plate-roller article is the first candidate to revive), in Gmail drafts, with the asset attached in the outlet's format. Allie sends; replies tracked in `Placements Tracker.md` (outlet · pillar · asset · sent · status · live URL).
  4. **Measure:** each live placement is logged and checked in the quarterly re-check (T-6.3) for whether AI engines now cite it; the AI-referral channel group (T-1.14) and GSC "links" report show the traffic/link side.
  Nothing is pitched to an outlet without Allie's OK on both the target and the asset (rule 1).

**T-5.8 Pillar 0 specifics (AI, now):** (a) draft the two category pages per T-3.3 spec; (b) crawl every product page, draft new `<title>` / H1 / meta description with explicit "MTM" brand language and the buyer question, deliver as a sheet (URL · current · proposed) for Allie's review and Cultivate/Yoast entry. No page gets touched without the sheet approved.

**T-5.9 GEO/AI partner brief (AI, Nov):** one-page brief + scorecard for the "partner in 2027" decision: what we'll have done ourselves by Dec 31 (so the partner scales, not restarts), what we'd buy (quarterly audits, outreach, schema engineering, content volume), candidates already named in the vault (Session Interactive, Perrill; Brooke Weller and Marketspire were removed 2026-11-03 and stay off the list), questions to ask each, and a recommended structure (pilot-based, no ad-budget capture). Allie + MJ decide in Q1.

**Quarterly:** T-6.3 visibility re-check (first run early Jan = the baseline for 2027).

---

## Workstream B: Measurement + site (Phases 0–4, 6)

### Phase 0: Access, ownership, loose ends (Oct 21–24)

**T-0.1 Ownership audit of Google properties** · ALLIE (A-1) → AI compiles
Allie screenshots access pages; AI writes `Access & Ownership Roster.md` (property IDs, admins, owning login, 2FA if visible). If anything is owned outside MTM Workspace, AI drafts the transfer request; Allie sends. *Done when every property has an MTM-owned Administrator.*

**T-0.2 File the source decks** · AI · **done 2026-10-21**
Copy the Session deck, Nate's report, the Perrill deck, and the 4-page excerpt into `Website GA4 & CRO/Sources/`; replace the "Original files are in ~/Downloads" line in the compiled note with vault links.

**T-0.3 File the GEO roadmap** · AI
Write `GEO Content Roadmap.md` from the Workstream A table with a status field per pillar and the A-7 decision marked pending. This is the AI dept's work order.

**T-0.4 Scoped WordPress access for Merve** (only if A-4 = Merve) · ALLIE creates, AI writes the instruction
WordPress → Users → Add New → role **Editor**, plus only the Gravity Forms capabilities (`gravityforms_edit_forms`, `gravityforms_view_entries`, via the Members plugin or GF role settings). Not Administrator. Date it in the roster for offboarding.

**T-0.5 CallRail settings snapshot** · ALLIE (5 min) → AI documents
Routing is ON (it was off only a few days around 9/16). Allie screenshots CallRail → Settings → Integrations (GA4? Google Ads? HubSpot?) and the tracking-number list (which number swaps for which source). AI records it in the roster. *Needed before T-1.9.*

**T-0.6 Update and send the Merve handoff email** · AI redrafts → ALLIE sends
Rewrite the Gmail draft "GA4 / GTM + Gravity Forms cleanup: what can you take on?" to add: data retention, referral exclusions, CallRail→GA4, HubSpot-LP tagging, event parameters for the dynamic form, DebugView/annotation rule, secondary-first rule, AI-referral channel group, and the A-3 question. Keep it a self-select list. Allie attaches the excerpt and sends. AI updates owner codes from her reply.

**T-0.7 Cultivate foundation request** · AI drafts → ALLIE sends · **not drafted yet (2026-10-22): Allie wants scope confirmed and the content Cultivate needs (FAQs, category-page copy, schema spec) written first, so the brief is complete when it goes**
Covers the non-gated Phase 3 items (T-3.1 301/canonical, T-3.2 schema, T-3.3 category pages), staging-first policy, the retainer/billing question (Q8), and "hold T-3.4–3.8 until our go date." *Done when Cultivate replies with scope + ETA.*

### Phase 1: Measurement foundation (Oct 21–Nov 7)

Order: T-1.1 and T-1.2 first (retroactive-loss items), then audits (1.3–1.7), then configuration (1.8–1.16).

**T-1.1 GA4 data retention → 14 months** · MERVE
GA4 → Admin → Data collection and modification → Data retention → **14 months**; "Reset user data on new activity" on. *Do first; not retroactive.*

**T-1.2 Baseline snapshot + annotation habit** · MERVE pulls → AI formats
Export last 90 days + last 12 months by month: sessions, users, the 5 event counts, by default channel group and landing page. AI writes `Baseline 2026-10.md`. Merve adds a GA4 annotation dated today: "Tracking cleanup begins, MTM plan 2026-10-20." Every later change gets its own.

**T-1.3 Tag inventory / double-tagging check** · AI (read-only, public site)
Homepage, a product page, an inventory listing + detail page, /get-a-quote, a HubSpot LP: record every `G-`/`GTM-`/gtag reference, Site Kit or plugin-injected GA4, Meta pixel ID, TikTok pixel, LinkedIn Insight, CallRail swap script, HubSpot tracking script, Clarity. `Tag Inventory.md` flags any GA4 measurement ID loading twice → CULT ticket.

**T-1.4 Spam reconciliation: GA4 events vs. HubSpot submissions** · AI (HubSpot) + MERVE (GA4)
Merve pulls the 4 form events for May 2025–May 2026 and last 90 days. AI counts HubSpot contacts by conversion event/form for the same windows and estimates junk (gibberish names, disposable domains, no company). `Form Volume Reconciliation.md`: GA4 vs. HubSpot vs. junk, per form. *Tells us real lead volume and whether T-2.4 is urgent.*

**T-1.5 Form confirmation + dynamic-field map** · AI (needs A-8)
For each form (dynamic trailer-page form, /get-a-quote, contact, newsletter, inventory-detail inquiry if separate): submit one TEST/DELETE; record (a) URL change and to what, (b) inline confirmation vs. redirect, (c) what hits `dataLayer`, (d) the phone number shown and whether it's 708.831.2090 or CallRail-swapped, (e) **which hidden/dynamic fields the form carries** (trailer name, model, stock #, type New/Used/Rental, material, frame type, page URL) and how they're populated. Output `Form Confirmation Map.md`. **Decides T-1.8's trigger type and the event parameter list (T-1.17).** If a field's meaning is unclear → Q12, stop.

**T-1.6 Configurator embed check** · AI
Is the configurator on mtmtrailers.com or a Xait/other domain; iframe or native; does completion change the top-level URL; thank-you URL; does GTM load inside it. If separate domain → cross-domain (T-1.11) and completion may need a postMessage or the configurator's own tag slot. Filed into `Form Confirmation Map.md`.

**T-1.7 Document existing GTM triggers (why `generate_lead` is dead)** · MERVE
For each of the 5 events: tag, trigger, condition (URL / form ID / Custom Event). Find the `generate_lead` tag's trigger and note fix-or-delete. **Do not delete the "Trailer Inventory Pages" trigger yet:** first confirm it's unused by any live tag (it may have served the removed SimpleTexting popup, or it may be useful for inventory engagement events in T-1.17). Note findings in a `GTM Trigger Map` section here.

**T-1.8 Mark Key Events** · MERVE (after T-1.5, T-1.7) → ALLIE approves the publish
1. New GTM workspace `2026-10 key events`. Fix triggers per T-1.7 (thank-you URL Page View, or `gform_confirmation_loaded` listener if inline per T-1.5). Add `configurator_complete` per T-1.6. Add the event parameters from T-1.17 to `trailer_inquiry` (and to the others where the field exists).
2. Preview → TEST/DELETE each form → each event exactly once in DebugView, parameters populated.
3. GA4 → Admin → Events → **Mark as key event**: `trailer_inquiry`, `get_a_quote_inquiry`, `contact_form_submission`, `configurator_complete`. `newsletter_signup` stays unmarked. Remove `generate_lead` if deleted.
4. Show Allie the workspace diff; on OK, publish with version note "Key events + configurator + trailer params, T-1.8"; annotate GA4.

**T-1.9 CallRail → GA4 and Google Ads** · MERVE (Allie grants CallRail login if needed)
CallRail → Settings → Integrations → **Google Analytics 4**: connect the property, send call events. GA4 → mark the **first-time call** event as a Key Event (repeat calls unmarked). CallRail → **Google Ads** integration: calls from Ads traffic become call conversions, imported as **secondary**. Verify: load the site from a Google search, confirm the displayed number ≠ 708.831.2090, 10-second test call, see it in CallRail and in GA4 Realtime within a day. If T-0.5 shows GA4 already connected, verify instead of reconnecting.

**T-1.10 HubSpot-hosted landing pages get the container** · AI specs → ALLIE pastes → MERVE verifies
AI lists every live HubSpot LP (4D request-a-quote, 0% APR, others) and whether `GTM-WV4SJ6R` loads (from T-1.3). If not: HubSpot → Settings → Website → Pages → domain → **Site header HTML** → paste the GTM snippet (AI supplies it exactly from GTM → Admin → Install). Allie pastes (show first, rule 1). Merve adds a trigger for HubSpot form submits on those pages (thank-you redirect if set, else HubSpot's form-submit callback), names it `hubspot_lp_inquiry`, marks Key Event after DebugView.

**T-1.11 Cross-domain + referral exclusions + internal traffic** · MERVE
GA4 → Admin → Data streams → web stream → Configure tag settings → **Configure your domains**: mtmtrailers.com, the HubSpot LP domain, the configurator domain if separate. **List unwanted referrals**: hubspot.com, hsforms.com, docusign.com/net, the leasing partner's domain, any payment processor, paypal.com. **Define internal traffic**: MTM office IP(s) (Q10) → Admin → Data filters → Internal Traffic → **Active**. Enhanced measurement → confirm **Form interactions is off** (its `form_submit` noise gets confused with the real events).

**T-1.12 Google Ads link + import** · MERVE (after A-3, T-1.8)
GA4 → Admin → Product links → Google Ads → link. Ads → Goals → Conversions → Import → GA4 key events: the four form/configurator events + first-time call → each **Secondary**. Log what Ads optimized to before (A-3) in the Change Log. Primary switch = T-6.2.

**T-1.13 Microsoft Clarity via GTM** · MERVE
clarity.microsoft.com → new project under MTM Workspace → GTM tag template "Microsoft Clarity Official" → All Pages → preview → publish (own version note). Masking "Balanced." Share with Allie. Review at T-6.1.

**T-1.14 AI-referral custom channel group** · MERVE (spec by AI)
GA4 → Admin → Data display → Channel groups → create "MTM channels" from default → add **AI Referral** above Referral: Source matches regex `chatgpt|openai|perplexity|gemini\.google|bard|copilot|claude\.ai|anthropic|you\.com|bing.*chat`. Gives Workstream A a traffic number.

**T-1.15 Search Console link** · MERVE
GA4 → Admin → Product links → Search Console → link; publish the GSC reports in the Library. GSC owner must be MTM (T-0.1).

**T-1.16 Measurement plan (the single event map)** · AI
`Measurement Plan.md`: every lead path (dynamic trailer form, /get-a-quote, contact, newsletter, inventory inquiry, configurator, HubSpot LPs, phone) → GA4 event name → trigger definition → parameters → Key Event y/n → Google Ads conversion name → Meta/TikTok event name → HubSpot property it lands in. Plus the UTM convention (T-4.3), a reserved `utm_source=mail` + dedicated CallRail number for direct mail (2027 hook), and the explicit note "no e-commerce events; revenue = Sales Performance sheet / Acumatica, matched back through HubSpot." Allie approves; Merve and SOCIAL work from it.

**T-1.17 Event parameters + custom dimensions for the dynamic form** · AI specs (from T-1.5) → MERVE builds
Parameters on `trailer_inquiry` (and others where available): `trailer_model`, `inventory_type` (new/used/rental), `material` (steel/aluminum), `frame_type` (frame/quarter-frame/frameless), `stock_number`, `page_path`. GTM: dataLayer or DOM variables reading the form's dynamic fields. GA4 → Admin → Custom definitions → event-scoped dimensions for the first four (50-dimension limit; don't register `stock_number` unless Allie wants it). **Engagement events (not Key Events):** `view_inventory_item` on inventory detail pages with the same parameters, so "which inventory gets looked at vs. asked about" is answerable. Exact field names come from T-1.5; if a field's meaning is unclear → Q12.

### Phase 2: Gravity Forms + HubSpot (Oct 28–Nov 14)

**T-2.1 Fix the HubSpot ↔ Gravity Forms state-field sync** · GF owner (A-4); AI diagnoses first
AI pulls 10 recent HubSpot contacts with blank/wrong `state` whose form entry had one, names the forms. In WordPress → Forms → form → Settings → HubSpot feed → field mapping: usually State is mapped to the wrong property (`state` vs `state_region`) or the GF dropdown sends the label where HubSpot expects the 2-letter code. Fix, TEST/DELETE, confirm the contact shows State.

**T-2.2 Rental / Used routing (re-scoped)** · GF owner + ALLIE (HubSpot workflow); AI specs
Because the trailer-page form already carries the trailer's inventory type, **derive the routing from that field, not a new question.** Map `inventory_type` in the HubSpot feed to a HubSpot property (`inquiry_type`; create if absent). HubSpot workflow: Used/Rental → Ken Mecum's queue. Pass the same value as the GA4 parameter (T-1.17). Only the *static* forms (/get-a-quote, contact) might need an "I'm interested in" field; **AI asks Allie (Q12) before proposing any field change.**

**T-2.3 Thank-you pages: content and phone** · AI audits (T-1.5) → CULT or GF owner fixes
Each confirmation: 708.831.2090 displayed with `tel:+17088312090` (CallRail DNI swaps it when appropriate); response-time line ("a sales rep will reach out within one business day"); a named contact or team photo; for the quote form, links to the configurator/inventory. Closes Session's "no confirmation UX" finding. Allie reviews each once.

**T-2.4 Spam protection** · GF owner (only if T-1.4 shows meaningful junk)
Gravity Forms → Settings → **honeypot** on; **reCAPTCHA v3** (keys from the MTM Google account) threshold ~0.5; optionally the Zero Spam add-on. No visible captcha on the trailer inquiry form (costs real leads). Re-run T-1.4 after 2 weeks.

**T-2.5 Capture click IDs for the revenue loop** · GF owner + MERVE; AI writes the exact setup
1. Hidden fields on each lead form: `gclid`, `fbclid`, `ttclid`, `ga_client_id`, `utm_source`, `utm_medium`, `utm_campaign` → Advanced → "Allow field to be populated dynamically," parameter name = same.
2. GTM Custom HTML tag (AI supplies) reads those URL parameters on landing, stores a 90-day first-party cookie, writes them into any matching form field on every page. Google Ads auto-tagging must be on (Merve confirms).
3. HubSpot feed: `gclid` → **Google ad click ID** (`hs_google_click_id`); `fbclid` → **Facebook click ID**; UTMs → the `hs_analytics_*` or custom props.
4. Test: open the site with `?gclid=TEST123`, navigate to a product page, submit TEST/DELETE, see `TEST123` on the contact. Unlocks T-4.1.

**T-2.6 Purge TEST/DELETE contacts** · ALLIE (destructive; AI only lists them)

### Phase 3: Website CRO + technical (Cultivate)

**Gate:** T-3.1–3.3 start now (Cultivate email T-0.7). T-3.4–3.8 start only after Allie gives the go date ≈ 30 days after T-1.8 publishes (target week of Dec 8 → ships in H1 2027). Staging first; Allie reviews staging; Cultivate publishes.

- **T-3.1 HTTP→HTTPS canonical fix** · CULT. Site-wide 301 to the single https host; `rel=canonical` on every page; resubmit sitemap. AI verifies with curl + GSC coverage.
- **T-3.2 Schema markup** · CULT; AI audits first. AI runs each page type through the Rich Results Test and records what exists. Spec: **Organization** sitewide (logo, phone, sameAs); **Product** on every trailer page (name, brand MTM, description, image, manufacturer; **no price**; `offers.availability` per Q11); **FAQPage** once T-3.6 adds FAQs; **Article** on pillar pages; **BreadcrumbList**. JSON-LD in the template. AI re-validates after.
- **T-3.3 Steel and aluminum category pages** · CULT builds, AI writes copy (Pillar 0). `/steel-end-dump-trailers/` and `/aluminum-end-dump-trailers/`: answer-first intro, spec table, FAQ + FAQPage schema, one red "Get a Quote" above the fold + persistent, social proof block, links down to FF/QF/frameless pages. AI recommends which existing "end dump trailer" page becomes canonical to end the cannibalization (Allie decides).
- **T-3.4 One CTA system** · CULT. Single red "Get a Quote" style sitewide; retire blue/green/white; green decorative elements become links or visibly non-interactive.
- **T-3.5 Homepage hero + persistent CTA** · CULT. Clickable CTA over the video; sticky/floating "Get a Quote" on scroll (desktop + mobile); social proof above the newsletter; MTM Capital surfaced in the hero area.
- **T-3.6 Product-page template** · CULT (template) + AI (content). Persistent CTA; trailer-specific testimonial/fleet block; FAQ section (AI supplies 5–8 real buyer questions per trailer type, sourced per rule 8); brand language in title/H1/meta (T-5.8); copy the `/trailers-for-sale` pattern.
- **T-3.7 Get-a-Quote page** · CULT. Form above the fold, no jump link; 4–5 fields up front; named contact or team photo; response-time line; fleet references under the form.
- **T-3.8 Mobile nav parity + Spanish** · CULT. Mobile nav mirrors desktop with the quote CTA pinned; Spanish persists across core pages. AI does a 20-page mobile audit first and files it as the ticket.
- **T-3.9 Post-change verification** · AI + MERVE. After each publish: tag inventory + schema re-check (AI); key events still fire + annotation (Merve); conversion rate vs. T-1.2 baseline at +30 days.

### Phase 4: Revenue loop + channel parity (H1 2027, Jan–Mar)

- **T-4.1 Sale matchback → Google Ads offline conversions** · AI prepares, ALLIE supplies the sheet copy, MERVE uploads (needs T-2.5).
  1. **Truth:** Allie drops a staged copy of the relevant Sales Performance quarter tab into the project folder (same path the paid-media tracker reconcile already uses; never the live sheet). If Acumatica access ever exists, its sales export replaces the manual copy.
  2. **Match:** AI matches each sold unit to its HubSpot contact by quote number / email / company, pulls that contact's stored `gclid` / `fbclid` (T-2.5) and the sale date and amount, and writes `Offline Conversions YYYY-QN.csv` in Google Ads' upload format (click ID, conversion name, time, value). Unmatched sales are listed separately, not guessed.
  3. **Upload:** Merve uploads the CSV in Google Ads → Goals → Conversions → Uploads (conversion action "Trailer Sold (offline)"), **secondary** first. Monthly or quarterly, Allie's call.
  4. **HubSpot-stage events** ("Became a Lead," "Lead status = CONNECTED") can *also* be sent via HubSpot → Marketing → Ads → Events as early-funnel signals, clearly labeled as HubSpot-sourced and never as revenue.
  "Trailer Sold (offline)" is the eventual primary candidate (T-6.2). Ads learns from real buyers, not form-fillers.
- **T-4.2 Enhanced conversions** · MERVE. Ads → conversion action → Enhanced conversions via GTM; user-provided data from the form's email field.
- **T-4.3 UTM convention + QA** · AI writes → MERVE + SOCIAL adopt. `utm_source` = platform; `utm_medium` = cpc / paid_social / email / organic_social / sms / mail; `utm_campaign` = `YYYYMM-product-theme`; `utm_content` = creative ID. Builder sheet in the vault. Monthly malformed-UTM check (T-6.4).
- **T-4.4 Social pixel parity** · SOCIAL, spec from T-1.16. Meta pixel + CAPI `Lead`, TikTok `SubmitForm`, LinkedIn conversion, all on the **same GTM triggers** as the GA4 key events. Confirm the on-site pixel ID = the MJ-owned Business Manager pixel (Q9).
- **T-4.5 Paid media tracker app: conversions** · AI builds → ALLIE deploys. Extend the GA4 pull from organic sessions to key events by channel; spec to Allie first.

### Phase 6: Review cadence

- **T-6.1 30-day Clarity + key-event review** (target week of Dec 8) · AI prepares → ALLIE + MERVE 30-min call. `Review 2026-12.md`: key events by channel vs. baseline, Clarity highlights (Allie exports; AI can't log in), bot "direct" share after filters, recommended go-date for Phase 3's CRO changes.
- **T-6.2 Bidding decision** (mid-Jan) · MJ + ALLIE + MERVE. AI inputs 60 days of key events + offline conversions and a recommendation on which conversion goes primary.
- **T-6.3 Quarterly AI-visibility re-check** (first run early Jan, then Apr / Jul / Oct) · AI, needs A-9 **and a prompt set we don't yet have**: Perrill's 49 prompts were never in our files (deck = themes + counts only); NOT requested; a Gmail draft to Nate Tower exists (prompt list + PAVE trial) and Allie decides whether to send it. Fallback = our own ~50-prompt set built from Perrill's theme structure + rep questions, baselined in Jan, compared against itself thereafter (not apples-to-apples with April; say so in every report). Then: prompts × 3 runs on ChatGPT, Perplexity, AI Overviews, Claude; log citation y/n, position, sentiment, competitor pages cited; diff vs. Perrill April baseline and last quarter; recommend the pillar to refresh and Pillar 7+ topics. `Visibility Check YYYY-QN.md`. ≈ $25–35/run.
- **T-6.4 Monthly site health** (first Monday) · AI. Tag inventory, schema validator, HTTP/HTTPS, broken links on the core 30 pages, UTM hygiene. `Health YYYY-MM.md`. Flags only.
- **T-6.5 Year-end readout** (Dec 2027) · AI. GEO traffic + inquiries by pillar, cost per SQL by channel on clean data, sales matched from the Sales Performance copies (not HubSpot), inputs for the 2028 plan.

---

## 9a. AI department v1: decisions (2026-10-21, **approved, built**)

**Scope:** content only (Workstream A) until Allie has faith in it; Phases 0–4 run as ordinary work with Claude against this plan, owner by owner, outside the department. Expansion candidates later: the measurement plan, Cultivate tickets, quarterly visibility reports.

**Purpose:** quality through disagreement, not automation. No coordinator, no schedule; Allie triggers a loop when an input is ready (topic picked, SME session filed).

**The loop per deliverable:** brief agent writes definition-of-done + rubric (pulling Allie's feedback ledger) → two writers draft independently → editor picks/merges → five critics in separate context, each required to return ranked, severity-rated objections (fact · Allie-proxy incl. blandness · buyer · GEO/citability · brand) → writer rebuts or fixes → judge rules on contested points → up to 3 rounds → Allie receives the deliverable + a one-page review record (challenged / changed / defended / still hers to decide). Allie's feedback goes into the ledger so no note comes back twice.

**Deliverable types in v1:** topic proposals (T-5.0), pillar packets (page, LinkedIn article, placement version, video script, social set), placement pitches.

**Where it lives:** `~/mtm-ai-dept/` (agents, rulebook, rubrics, ledger, loop scripts, `.env`; git repo; not in the vault). **Outputs:** this vault folder only (write-fenced). **Social copy:** Social Copy tab of the approval sheet (Status blank, pillar in Campaign, angle in Creative Reference), LinkedIn → LinkedIn Copy tab, emails → Email Copy tab; the vault packet links to the rows; the existing Mon/Thu sync carries approved rows to the Copy Library. Page, placement article, video script, pitches stay in the vault packet.

**Safety v1 (trimmed):** deny list on live-change tools, write-fence hook, git history, one red-team check before first use. Kill switch / shadow mode / budgets only if it's ever scheduled.

**Built 2026-10-21** at `~/mtm-ai-dept/` (see `README.md`, `RED-TEAM.md`); registered in the vault apps hub + command log. **First run:** Pillar 1 topic proposal with its review record, which Allie grades as the test of the critics. Source decks now filed in `Sources/` with text extracts (T-0.2 done). Social volume starts at 2 posts per channel per pillar; visibility check starts with ChatGPT + Perplexity only.

## 10. What the AI department starts on immediately (no login needed)

In this order, each landing in this folder for Allie's review:
1. **Workstream A:** T-0.3 GEO roadmap · **T-5.0 topic proposal #1** (research-backed candidates for Allie to pick from) · T-5.8 Pillar 0 (category-page copy + title/meta sheet) · T-5.1 + T-5.2 start only after Allie picks
2. T-0.2 file decks · T-0.6 Merve email redraft · T-0.7 Cultivate email draft
3. T-1.3 tag inventory · T-1.6 configurator check · T-1.4 HubSpot side of the reconciliation
4. T-1.16 measurement plan · T-1.17 parameter spec (draft, finalized after T-1.5) · T-4.3 UTM convention · T-2.1 diagnosis · T-2.5 field spec + GTM snippet
5. T-5.9 GEO/AI partner brief

Waiting on Allie: T-1.5 (A-8), T-6.3 (A-9), the Pillar 1 SME session (A-10). Anything that hits an unknown stops and files a question (rule 3).

---

## 11. Open questions (AI dept stops on these; no guessing)

| # | Question | Blocks | Owner to answer |
|---|---|---|---|
| Q1 | Who owns GA4 / GTM / GSC / Ads? | T-0.1, A-2 | Allie |
| Q2 | What is Google Ads optimizing to today? | T-1.12 | Merve |
| Q3 | Per-form thank-you URL or inline confirmation? | T-1.8 | AI (T-1.5) |
| Q4 | Who makes Gravity Forms edits? | Phase 2 | Allie (A-4) |
| Q5 | Is the configurator on our domain / in an iframe? | T-1.6, T-1.11 | AI |
| Q6 | Which CallRail integrations are already connected? | T-1.9 | Allie (T-0.5) |
| Q7 | Which HubSpot LPs are live and do they carry GTM? | T-1.10 | AI |
| Q8 | Is Cultivate's Phase 3 work inside the retainer? | Phase 3 | Cultivate |
| Q9 | Which Meta pixel ID is on the site, and is it the BM one? | T-4.4 | AI (T-1.3) + Social buyer |
| Q10 | MTM office IP(s) for the internal-traffic filter | T-1.11 | Allie / IT |
| Q11 | Product schema: include `offers.availability` (InStock) for inventory units, or omit `offers` entirely since nothing sells online? | T-3.2 | Allie |
| Q12 | Exact dynamic fields the trailer-page form carries and what each means (to be listed by AI after T-1.5; Allie confirms meanings before any mapping or form change) | T-1.17, T-2.2 | AI lists → Allie confirms |
| Q13 | Is there a separate inquiry form on inventory detail pages (New/Used/Rental units), or the same dynamic form? | T-1.5, T-1.17 | Allie |
| Q14 | ~~Social channel list~~ **Answered 2026-10-21:** LinkedIn (articles) · Meta posts + Reels on the main MTM Trailers page **and** whitelisted rep pages (Eduardo: Chicago/IN/KS/NM/TX new; Bob: NE new; Carl: MI/WI/OH/ND/SD/MN new + heavy-equipment/4D nationwide; Ken: used & rentals; Drake: parts & service) · TikTok videos · YouTube landscape + Shorts · Reddit if it makes sense · other channels if justified. Posting: all native in each platform, no scheduler (open to one). Packets carry suggested dates; Allie posts. | T-5.3 | Allie |
| Q15 | Will the AI dept get Acumatica access or exports? If not, how often will a staged Sales Performance copy be dropped for T-4.1 (monthly / quarterly)? | T-4.1, T-6.5 | Allie |
| Q16 | ~~Placement outlets~~ **Answered 2026-10-21:** trailer-bodybuilders.com, constructionequipment.com, rermag.com (RER fits rentals + heavy-equipment/4D lines). Contact: **Dan Elm** (Allie's contact for these publications; confirm role/outlet before the first pitch). No MTM article has run yet; the **plate roller article** written for them (vault: COMEQ Plate Roll Press Release) never went anywhere and is a ready asset to revive. | T-5.7 | Allie |

---

## 12. Change Log
| Date | Change | Owner | Verified by |
|---|---|---|---|
| 2026-10-20 | Plan created | AI | Allie (pending) |
| 2026-10-21 | Added business context (no online purchase, browse-only inventory, dynamic forms), rule 3 (no assumptions), re-phased to the 2027 calendar, GEO = lead workstream, T-1.17 + Pillar 0 + T-5.9 added, T-2.2 re-scoped, T-1.7 "don't delete inventory trigger yet," Q11–Q13 | AI | Allie (pending) |
| 2026-10-21 (rev 3) | Revenue source of truth corrected to Sales Performance sheet + Acumatica (not HubSpot); T-4.1 rebuilt as a sale matchback via staged sheet copy → HubSpot click ID → Ads CSV upload; pillar topics now chosen by T-5.0 research proposals (timing, industry, MTM fit, demand/citation gap, reuse) instead of a preset list; full per-channel social set added to every packet via the copy approval sheet; third-party placement (T-5.7) made a standing per-pillar deliverable from Pillar 1 with target research in T-5.0, three placement assets per packet, pitch drafts, and a placements tracker; Q14–Q16 | AI | Allie (pending) |
| 2026-10-21 | Added §9a: AI department v1 = content only, adversarial review loop, home folder, sheet routing, trimmed safety, first run | AI | Allie (pending) |
| 2026-10-21 | Department v1 built + red-teamed (`~/mtm-ai-dept/`); T-0.2 decks filed in Sources/ with text extracts; Pillar 1 topic-proposal loop run started | AI | Allie (pending) |
| 2026-10-21 | Pillar 1 topic proposal delivered to Review Queue (16 agents, 1 round, PASS; 311 source tags; 18 questions for Allie, 3 blocking). Browser tools added to the department deny list after a researcher clicked MTM's own search ad. | AI | Allie (pending) |
| 2026-10-22 | Allie: no per-pillar SME meetings; drafts not proposals; question tiering. Department v1.1 rules committed; fact base build started; pillar-packet loop written; engineering docs request drafted; P1 proceeds steel-first with placeholders | AI | Allie (pending) |
| 2026-10-22 | Pillar 1 packet delivered to Review Queue/P1 Packet (steel-first; 11 agents; round-1 PASS; 172 source tags; 51 placeholders; 5 cover decisions; 3 sales-meeting agenda questions). Fact base v1 built (7 files) and mirrored to Fact Base/. Engineering docs request drafted; configurator export request written for IT. MJ progress rundown filed in MJ Weekly. | AI | Allie (pending) |
| 2026-10-22 | Correction: the plan and the MJ note claimed we could re-run Perrill's "same 49 prompts"; we never had the prompt list. Both fixed; a Gmail draft to Perrill (prompts + PAVE trial) was prepared, not sent; Allie decides. Nate Tower attribution corrected to Perrill. | AI | Allie (pending) |
