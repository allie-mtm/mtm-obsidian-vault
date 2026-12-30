---
type: reference
created: 2026-07-24
tags: [meta, apps, tools, claude, index]
---

# Vibecoded Apps & Tools

The single front door to everything **Claude has built for Allie** — custom apps, scheduled automations, and helper scripts. This is an **index**: each thing has its own detailed note, linked below. Update the detail notes when something changes; keep this page to one-liners + links.

> [!tip] Where "latest updates" live
> Each app/tool records its own changelog in its detail note (the Uptime Club app keeps a dated **Timeline** in its Build Debrief; automations note changes in their `_Meta/Automations/` docs). This page just shows the current headline for each.

## Latest at a glance

| Date | What changed | Where it's logged |
|---|---|---|
| 2026-12-10 | **MTM Spec Check v1** (NEW, BUILT, not deployed): sales asks a spec question, the app answers from engineering's Top Level Drawings and shows the print section with the value outlined. 28 prints loaded in local preview. | [[MTM Spec Check — Build Debrief]] |
| 2026-12-10 | **Social Inbox digest** (NEW, LIVE): every morning at 7:00, unanswered Facebook/Instagram comments + Messenger DMs across all 8 Pages post to the private Google Chat space **Social Inbox** with an @mention; possible leads on top; auto-replies don't count as answered; silent on empty days. | [[social-inbox-digest]] |
| 2026-12-02 | **4D Quote Builder v16** (LIVE 12-02): Admin → Activity now shows **every** catalog edit (part #, description, price, adds/removes) with old → new and who, plus a "Catalog edits only" filter. Built because **Jim Streitmatter** (engineering) got Admin access to check option part numbers against Acumatica. | [[4D Quote Builder — Build Debrief]] |
| 2026-12-30 | **Paid Media Tracker v86 + cron 2026-12-30c** (missed-call, website count + SQL card fixes; v86 pending deploy): new admin-only **☀ Today** tab with live calls by rep, missed callers, new leads, new SQLs and website visits for today or yesterday. | [[Paid Media Tracker — Build Debrief]] |
| 2026-12-29 | **Paid Media Tracker v82 + cron 2026-12-29a** (LIVE, first alert run confirmed 12-30): from January, a channel that passes its budget always pings its buyer, even after a check-in; budget check-ins mute 5 days instead of the month; no shared total-budget alert; buyers see the budget numbers only, no alert timing or how-to-fix advice. | [[Paid Media Tracker — Build Debrief]] |
| 2026-12-23 | **Paid Media Tracker cron 2026-12-23a** (LIVE): TikTok sync re-pulls December during January so Dec 31 spend is counted. App stays v81. | [[Paid Media Tracker — Build Debrief]] |
| 2026-12-08 | **Paid Media Tracker v81 + cron 2026-12-08a** (LIVE): code-review fixes — cron test links now need a key, Central-time "today", no false early-month pace pings, Last 30/custom budget pacing fixed, failed Chat posts retry, no stuck Loading…. | [[Paid Media Tracker — Build Debrief]] |
| 2026-12-07 | **Paid Media Tracker v80** (LIVE): buyers can **edit their check-in notes** (✏️ Edit); quiet period unchanged; Allie gets a Chat FYI with the updated note. | [[Paid Media Tracker — Build Debrief]] |
| 2026-12-07 | **Paid Media Tracker v79** (LIVE): fixed MTD/current-month numbers being shrunk to the share of the month elapsed (Dec Google leads showed 0 instead of 2; MTD spend was understated too). | [[Paid Media Tracker — Build Debrief]] |
| 2026-12-03 | **Paid Media Tracker v78** (LIVE via v79): Google Chat alerts now **name the channel** (Meta, Google, Bing, TikTok, LinkedIn), tag its owner, and include the Worth a Look fix. **Budget pings only for overspend risk** (>5% 🟡 / >10% 🔴 projected over). **Paused channels never ping**, whether paused in the app or just on the platform. | [[Paid Media Tracker — Build Debrief]] |
| 2026-11-30 | **Paid Media Tracker v76** (BUILT, pending deploy): **fewer Google Chat pings for Merve & Yeddah.** Buyers log what they changed on an alert (My Week) → it goes quiet 14 days unless it gets worse; no more Monday + Thursday re-pings on last month's data; Monday reminder only until someone checks in; Allie gets a short FYI in her Chat per check-in. Also removed the Unassigned / Unknown card from the location map. | [[Paid Media Tracker — Build Debrief]] |
| 2026-11-20 | **Paid Media Tracker v75** (LIVE) — admin-only **⏸ Pause / ▶ Resume** per channel on the Budgets tab: a paused channel gets no alerts in the app or Google Chat until resumed (Microsoft, LinkedIn, TruckPaper paused 11-20). Also live: **⟳ Refresh from HubSpot** on the SQL Projection card (v74) and CallRail calls now **MTM Trailers only** (Cherry Tree and the other companies in the shared account excluded). | [[Paid Media Tracker — Build Debrief]] |
| 2026-11-18 | **Paid Media Tracker** — new address **`https://mtmpaidmedia.com/app`** (custom domain in Allie's personal Cloudflare account). Merve couldn't reach the app from Turkey, where `*.pages.dev` is blocked. The old link still works. | [[Paid Media Tracker — Build Debrief]] |
| 2026-11-11 | **Claude Stations for MTM Warranty Center + 4D Quote Builder** (NEW): Desktop → Claude Stations → each opens a chat in the app's source folder with its full context (live URLs, current build, HubSpot pipeline IDs, build/test/deploy rules, open items) pre-loaded. Shield and "4D" quote-sheet icons. Every app now has a station except the Uptime Club (on hold). | [[Claude Stations]] |
| 2026-11-13 | **MTM Marketing Request Desk v9** (LIVE, confirmed in the app 2026-12-18): drag a card between Board columns to change its status, on a computer. A popup asks who you are waiting on, or the revisit month, when you drop on those columns. | [[MTM Marketing Request Desk — Build Debrief]] |
| 2026-11-10 | **MTM Marketing Request Desk v8** (LIVE): **Send to Trello** button on a request. Pick Merve, Yeddah or both; create the card instantly or have Claude write the brief from the vault. The card lands in the right list, assigned, and the request moves to Waiting on someone. | [[MTM Marketing Request Desk — Build Debrief]] |
| 2026-11-10 | **MTM Marketing Request Desk v5 + v6** (LIVE): speak a request on the phone. **Tap to talk** on quick-add and a **Siri shortcut** save it as spoken; a small job on the Mac then fills Requested by, Type, Due date and Discuss with from the words. | [[MTM Marketing Request Desk — Build Debrief]] |
| 2026-11-10 | **MTM Marketing Request Desk Claude Station** (NEW): Desktop → Claude Stations → *MTM Marketing Request Desk* opens a chat in the app's source folder with the full app context (live v4, build/deploy rules, `/desk`, both morning jobs) pre-loaded. Kanban-board icon. | [[Claude Stations]] |
| 2026-11-06 | **4D Quote Builder v15** — revisions and duplicates now always use today's prices and list what changed; the stale-price warning checks every equipment/option line, not just the base price (fixes the −$73 pintle on Q4D0301.4). | [[4D Quote Builder — Build Debrief]] |
| 2026-11-13 | **Paid Media Tracker v71 + cron 2026-11-12b** (LIVE) — **📈 SQL Projection** card (dashboard + public share): where the current quarter's SQLs will land once late conversions come in, vs last year, with the +30% target. **v73 built** (pending deploy): counts SQLs that arrive 4–12 months late (v71 stopped at 120 days) and corrects the back-test (~12% avg miss, reads low early in a quarter) + a visible "still learning, conservative" note. | [[Paid Media Tracker — Build Debrief]] |
| 2026-11-12 | **Paid Media Tracker v70 + cron 2026-11-12a** (LIVE, verified) — new **Engaged Visits & Calls** section (dashboard + public share): GA4 engaged visits (all sources + organic) and CallRail inbound calls, first-time callers and calls by source, synced weekday 6am. MJ's 10/29 ask. | [[Paid Media Tracker — Build Debrief]] |
| 2026-11-10 | **Paid Media Tracker v69 + cron 2026-11-10b** (LIVE, verified) — retired the weekly Tuesday "Overdue Monday updates" email (it was blaming Merve for LinkedIn's expired 60-day token). Now: a Google Chat heads-up tagging Allie whenever a platform sync breaks (with fix steps, ✅ when fixed) + a reminder 7/3/1 days before LinkedIn's token expires. | [[Paid Media Tracker — Build Debrief]] |
| 2026-11-05 | **Paid Media Tracker v68** (LIVE 2026-11-05) — **Activity tab** (admin): how often each buyer/viewer opens the app + which tabs they use (timeline per person), and every visit to the public share link (anonymous: time, approx. location, device, returning-visitor marker; link previews filtered out). 12-month history. | [[Paid Media Tracker — Build Debrief]] |
| 2026-11-05 | **Paid Media Tracker v67** (LIVE via v68 zip) — **Goal Calculator** in the Goals tab: enter a YoY SQL growth %, hit Calculate, it pulls live from HubSpot (excl. 4D imports) and proposes one Leads + SQLs goal for the month, accounting for delayed conversions; flags a red **CATCH-UP** goal when the quarter is behind (tag carries to the dashboard goal bars) + stretch warning over +50% YoY. | [[Paid Media Tracker — Build Debrief]] |
| 2026-11-04 | **Spec Sheet engine** (NEW) — drop an engineering drawing in `~/mtm-spec-sheets/intake/`, get a branded 1-page sales spec sheet. Auto-extracts every value from the drawing (regex + coordinate proximity), merges per-family copy from `families.json`, renders the locked design, and writes a **provenance report** sourcing each value + flagging anything to confirm; **nothing guessed**. New **"Spec Sheets" Claude Station** + **`/specsheet`** skill. Validated against 39'FL / 30'FF / 30'QF / 34'FF drawings. Requested sheets track on the Desk under "Print / Spec Sheet / Flyer". | [[Claude Stations]] · [[spec-sheet-intake-system]] |
| 2026-11-05 | **MTM Marketing Request Desk v4** (LIVE): **On radar** + **Parked ideas** (revisit month → back as New), waiting-on (who), **Needed vs nice-to-know** checklist items (flags only on active items), **Claude-filled details with sources** (scan + `/desk fill`), bulk Move-to on List. Deployed 2026-11-05. | [[MTM Marketing Request Desk — Build Debrief]] |
| 2026-11-04 | **MTM Marketing Request Desk v3** (LIVE) + **[[desk-scan]]** job: "did I miss anything?" Every morning at 8:45 Claude reads meeting notes + Gmail and puts possible requests in a new **Suggestions** tab (Add = prefilled request, Dismiss = never again). First run looks back 2 weeks. Deployed 2026-11-04; scan switched on. | [[MTM Marketing Request Desk — Build Debrief]] |
| 2026-11-04 | **MTM Marketing Request Desk v2** (LIVE) + **[[desk-agenda]]** job. **Discuss in a meeting with** (pick a person, default MJ) on every request, phone quick-add and `/desk`; new **Discussion** type; every morning at 7:00, open "Discuss with MJ" items go into the upcoming Marketing Management note as their own sections and show **"In M/D note"** on the desk. v1 is **live** at mtm-marketing-request-desk.pages.dev. Deployed 2026-11-04; job switched on. | [[MTM Marketing Request Desk — Build Debrief]] |
| 2026-11-04 | **MTM Marketing Request Desk v1** (NEW, built, awaiting deploy). Personal board + calendar + list for marketing requests; per-type checklists flag missing details; Settings for types/checklists and logins; phone quick-add (`/quick`); **`/desk`** command in Claude Code adds and updates requests ("log this" still means the vault). Deploy: `DEPLOY.md` (zip + `d1-setup.sql` + `SESSION_SECRET`). | [[MTM Marketing Request Desk — Build Debrief]] |
| 2026-10-28 | **Paid Media Tracker v65** — **"Leads & SQLs by Location" is now a real geographic US map** (choropleth of actual state shapes w/ AK/HI inset, volume heat fill, sales-territory border color, Northeast callout chips) + the **5 sales-territory cards** (Eduardo / Carl / Bob / Bryan / Unknown) + collapsible state table + **Leads ⇄ SQLs toggle**. Replaced the v64 tile-grid version (Allie wanted the actual map, not icons in the shape of the US). Illinois relabeled → *IL – Chicago Area* / *IL – Downstate*. Deploy: cron paste+Deploy → `?run=geo&write=1` (relabel data) → **app zip v65** → Pages (no migration). | [[Paid Media Tracker — Build Debrief]] |
| 2026-10-27 | **Paid Media Tracker v63** — **Leads & SQLs by Location** on the Dashboard tab (company-wide counts, every state its own line, **Illinois split North/South of I-80** = Eduardo's vs Bryan's territory, classified by city since owner/zip are too sparse); plus a **month-over-month pace alert** (this month's Leads/SQLs vs the same day-span last month, pings both buyers, folded into the goal-pace Chat message). New `leads_geo` table. Deploy order: **migration-v63.sql first**, then cron paste+Deploy, then app→Pages, then `?run=geo&write=1`. | [[Paid Media Tracker — Build Debrief]] |
| 2026-10-22 | **Paid Media Tracker v62** — Monthly Summary **year toggle (2026/2025) + compare-vs-prior-year**; **Last Month / Last Quarter** date presets + a **public date-range picker**; and **buyer dip alerts to the Marketing–Paid Media Google Chat space** (cron worker watches Leads/SQLs/CPL/CTR/Spend per buyer; Monday sweep + 3-day re-nag + escalation). Deploy: app→Pages, cron worker paste+Deploy, migration-v62.sql, `GCHAT_WEBHOOK_URL` secret. | [[Paid Media Tracker — Build Debrief]] |
| 2026-10-19 | **4D Quote Builder v14** — quote PDFs now upload to HubSpot as **Public-noindex** (were Private → only Super Admins could see the deal's Attachments card; reps like Jill saw nothing); **price override** on any quote (type an exact sale price + required internal reason, never on the customer PDF); **drag-to-reorder** the options list in Admin. | [[4D Quote Builder — Build Debrief]] |
| 2026-10-16 | **County Road Sign Finder** (NEW) — map + 540 county-road sign spots across 110 zones in 22 states near quarries, asphalt/ready-mix plants, data centers and big earthwork jobs; landowner names where free statewide parcel data exists. Private Claude artifact; code in `~/billboard-finder/`. | [[County Road Sign Finder]] |
| 2026-10-15 | **Paid Media Tracker v60** — **Reconcile removal-scoping fix** (v59's was wrong): quarter tabs bleed into the prior month (orders that close into Q4 keep their Sep order date), so v59 wrongly flagged Q3 orders for deletion. Now removals are scoped to the **declared quarter** via a period chip (Q1–Q4 / Full year, defaulted from the filename) — bled-in rows still add/update by quote but can't be deleted. | [[Paid Media Tracker — Build Debrief]] |
| 2026-10-15 | **Paid Media Tracker v59** — Monthly-report **photos now click-to-enlarge** (lightbox); **Reconcile rebuild** (editable year chip + removals scoped to the exact New/Used × month slices you upload → uploading one quarter can't flag other quarters/Used/other years); **6 code-health fixes** (metrics-DELETE authz gap, L30/L90 spend/MER straddled-month undercount, feedback stored-XSS, Marketing-Cost% shown 100× too small, asset-upload role gate, public-share escaping). | [[Paid Media Tracker — Build Debrief]] |
| 2026-10-09 | **LP Performance Auto-Reporter** (NEW) — daily (weekdays 7:30 AM, through Oct 30) auto-updates a vault note with lifetime views + submissions for the *0% APR Friends & Family* landing page. Runs through Claude's HubSpot connection (CMS-analytics API is paywalled, so no standalone key). LaunchAgent `com.mtm.lpreporter`. | [[_Landing Page Performance (Auto-Updated)]] |
| 2026-10-07 | **4D Quote Builder v10 LIVE** — HubSpot sync (deals, contacts/companies, PDF on the deal, 15-min stage refresh), simplified flow: Draft → Finish → Done; no approvals; promo text box; custom paint. Still in TEST numbering until go-live. | [[4D Quote Builder — Build Debrief]] |
| 2026-10-06 | **4D Quote Builder v2** — Jill's requests (option notes, IL-only registration, delivery estimate, print buttons, 20%-of-sale down payment, product-line filters), **Gov Bids** grouping with partner/outside pricing, and **HubSpot deal sync** (built, waiting on the private app key). v1 is live in test mode. | [[4D Quote Builder — Build Debrief]] |
| 2026-10-06 | **4D Quote Builder** (v1, NEW) — step-by-step quoting for Lift-a-Load®/Lo Riser®/Wing Jack replacing the Excel templates; MTM-branded PDF like the end-dump quote; Jill's admin (prices/options/promos/guardrails), approvals, phone/tablet-friendly for Carl. Built + tested locally, **not online yet**; HubSpot = phase 2. | [[4D Quote Builder — Build Debrief]] |
| 2026-09-23 | **Paid Media Tracker** (v58) — added a pure-logic **"Worth a Look" insights engine** (funnel-diagnosed optimization prompts, replaces buyer nags) + admin **"View as"**, **GA4 organic website traffic** for MJ (dashboard + public share, range-aware w/ trend+YoY), and a **reconcile new-customer flag** (reads column W of the sales sheets → New-Customer MER). | [[Paid Media Tracker — Build Debrief]] |
| 2026-09-21 | **Paid Media Tracker** — **ad-platform spend APIs: ALL 6 LIVE** (TikTok landed). Meta, Google, Microsoft/Bing, LinkedIn, TikTok + HubSpot leads/SQLs all auto-sync weekday 6am in the cron Worker — no manual channel entry left. (LinkedIn token re-mints ~every 55 days; buyer-nag logic to be revisited now everything's API-fed.) | [[Paid Media Tracker — Build Debrief]] |
| 2026-09-09 | **Paid Media Tracker** — **ad-platform spend APIs: 5 of 6 LIVE.** Meta, Google Ads, Microsoft/Bing, LinkedIn all auto-pull spend + full scorecard monthly (weekday 6am, cron Worker); **TikTok** pending review. Plus app **v51** (buyers can edit month-end reports; incomplete submits blocked). LinkedIn token re-mints ~every 55 days. | [[Paid Media Tracker — Build Debrief]] |
| 2026-09-04 | **Paid Media Tracker** — **HubSpot integration LIVE** (**v50**): Leads/SQLs auto-sync Mon–Fri 6am CT (cron Worker) + manual "Pull from HubSpot" button; **daily** per creation-day + **paid attribution by source** from the `marketing_lead_source` property. Validated Mar 2026 = 422/164. Also finally wired the cron Worker's triggers (the Tuesday digest had never been firing). | [[Paid Media Tracker — Build Debrief]] |
| 2026-09-01 | **Paid Media Tracker** — LIVE **v46**: Month-End Close flow (finalize numbers + report + ad-asset uploads via R2) + persistent close-the-month nag + Monthly Reports archive. (v47 reconcile quote-revision fix built but **held** — fold in on a future update.) | [[Paid Media Tracker — Build Debrief]] |
| 2026-08-19 | **Paid Media Tracker** at **v45** — dual compare chips (vs-prior + YoY); Reconcile Ignore button + year-scoped matching; locale-proof entry; fail-loud/lossless saves. Open: Yeddah save bug (root cause unconfirmed), Merve Turkey pages.dev block (uses VPN) | [[Paid Media Tracker — Build Debrief]] |
| 2026-08-13 | **Paid Media Tracker** at **v38** — 2025 backfill = true YoY chips + sparklines; source-level lead/SQL attribution; Reconcile tab (quote-matched sales-sheet sync); public share link + viewer/buyer/admin roles; CSV backups; Northland customer guard; mobile pass | [[Paid Media Tracker — Build Debrief]] |
| 2026-07-24 | Uptime Club app **v8 → v9** — Claims became a full **warranty workspace** (all claims, not just club): member flag, Service/Part type, stage board, date-range filter; fixed unlinked-claim save bug | [[Uptime Club App — Build Debrief]] |
| 2026-07-01 | Uptime Club app live on custom domain **mtmuptimeclub.com/admin** (moved to MTM Cloudflare account) | [[Uptime Club App — Build Debrief]] |
| 2026-07-10 | Automations hardened — single-instance lock, Sunday backstop, health-check watchdog | [[_Meta/Automations/README\|Automations Reference]] |

---

## Apps

### Uptime Club tracker — **LIVE**
Custom web app running the [[Uptime Club Overview|Uptime Club]] program (members, trailers, loaner fleet, warranty claims, rewards/points, vendors, tasks). Now also Drake's tool for **all** warranty work.
- **Live:** `https://mtmuptimeclub.com/admin` · current build **v9** · one shared staff password (12-hr session)
- **Stack:** Cloudflare Pages (`_worker.js`) + D1 (database) + R2 (photos, pending billing)
- **Source of truth:** `~/Desktop/uptime-club-cloudflare/` (edit `dist/` → bump build → rebuild zip → deploy). The old local Node/Express copy is stale.
- **Detail notes:** [[Uptime Club App — Build Debrief]] (what exists / how it works / how to deploy) · [[Uptime Club App — Feedback & Backlog]] (feature requests & bugs)

### Paid Media Tracker — **LIVE, v75** (`https://mtmpaidmedia.com/app`; pages.dev URL still works)
Paid-media reporting app: buyers enter monthly MTD scorecards (Monday cadence w/ in-app overdue banners + Tuesday email digest to Allie), Allie owns leads/SQLs/revenue/budgets/goals; dashboard has YoY/MoM/QoQ chips, sparklines, pacing, and a public read-only share link. Two years of data (2025 backfilled).
- **Detail note:** [[Paid Media Tracker — Build Debrief]] — users/roles, weekly rhythm, data rules, deploy runbook, timeline
- **Source:** `~/Desktop/mtm-media-tracker/` · versioned zips = rollback history · reminders via Worker `mtm-paid-media-tracker-cron`
- **Phase 2 (DONE):** leads/SQLs from HubSpot ✅ + spend/scorecard from **Meta, Google, Microsoft/Bing, LinkedIn, TikTok** ✅ — all 6 auto-syncing in the cron Worker (weekday 6am). No manual channel entry left. LinkedIn token needs a re-mint ~every 55 days.

### 4D Quote Builder — **LIVE v16** (`https://mtm-4d-quote-builder.pages.dev/app`)
Quote builder for Four Degree trailers (Lift-a-Load®, Lo Riser®, Wing Jack). Steps mirror the end-dump Build-a-Trailer configurator, and the PDF is laid out like the end-dump Trailer Quote Summary. Admins (Allie, Jill, Brian, Jim Streitmatter for part-number checks) manage prices, options, promos and discount guardrails, and approve over-limit quotes. Built for desktop, tablet and phone.
- **Detail note:** [[4D Quote Builder — Build Debrief]]
- **Source:** `~/Desktop/mtm-4d-quote-builder/` · preview = double-click `start-preview.command` · deploy = DEPLOY.md
- **Next:** Jill verifies option lists → set starting quote # (Admin → Go-Live)

### MTM Marketing Request Desk — **LIVE v8** (`https://mtm-marketing-request-desk.pages.dev/app`)
Allie's personal request tracker: board, calendar, list; per-type checklists flag missing details; logins + types editable in Settings; phone quick-add at `/quick` with **Tap to talk** (speak a request); **Send to Trello** on a request (Merve / Yeddah / both, instant card or Claude-written brief); **`/desk`** in any Claude Code chat adds/updates requests.
- **Detail notes:** [[MTM Marketing Request Desk — Build Debrief]] · [[01 - Projects/Active/MTM Marketing Request Desk/START HERE|START HERE]] (decisions)
- **Source:** `~/Desktop/mtm-marketing-request-desk/` · preview = `start-preview.command` · deploy = `DEPLOY.md` · `/desk` skill = `~/.claude/skills/desk/`

---

## Slated for later

> [!todo] Turn this page into a maintenance hub (requested 2026-11-04)
> This page lists what exists but doesn't track **upkeep**. Allie wants one place to see maintenance for every app and tool. Upgrade **this page** rather than starting a second index. Ideas to scope with Allie:
> - Per app: live URL, current build, last deployed, where the source lives, how to deploy and roll back
> - **Expiring items:** tokens and keys (e.g. LinkedIn re-mint about every 55 days), domains, paid tiers
> - What depends on the Claude login (MTM is on the **Team plan** since 2026-07-20): the CLI login, connectors and Granola jobs break if it ever drops or the account changes
> - Last health check, open bugs, and the backlog link for each app
> - Possibly built into the MTM Marketing Request Desk later, or as its own small dashboard

---

## AI Department (content) — adversarial review loop
**What:** a Claude Code "department" at `~/mtm-ai-dept/` that produces GEO content deliverables (topic proposals, pillar packets, placement pitches) through brief → 5-angle research → two independent writers → editor → five critics (fact, Allie-proxy, buyer, GEO, brand) → rebuttal → judge, up to 3 rounds, so Allie reviews a decent draft plus a review record instead of going back and forth. Built 2026-10-21. Content only until Allie expands it.
- **Run:** `cd ~/mtm-ai-dept && claude` (or Remote Control) → "run the topic proposal loop for pillar N". Nothing is scheduled.
- **Outputs:** `~/mtm-ai-dept/out/` (git) → mirrored to vault `01 - Projects/Active/Website GA4 & CRO/Review Queue/` with `status: awaiting-allie`; social/LinkedIn/email copy → the copy approval sheet.
- **Brakes:** deny list on every live-change tool, write-fence hook (`out/ runs/ ledger/` + the vault project folder only), `STOP` file pauses everything, git = audit trail. Red-team results in `~/mtm-ai-dept/RED-TEAM.md`.
- **Rules + feedback:** `CLAUDE.md`, `rubrics/`, `ledger/allie-feedback.md` (every note Allie sends back is appended so it never returns).
- **Plan:** [[2026-10-20 GA4, CRO & GEO — Master Project Plan]] §9a.

---

## Automations (scheduled, on Allie's Mac)

`launchd` jobs that maintain the vault, sync copy, and back up data — full details, schedules, and health checks in the **[[_Meta/Automations/README|Automations Reference]]**.

- [[granola-scrub]] · [[granola-verify]] · [[granola-filer]] — clean, correct, and file Granola meeting notes daily
- [[desk-scan]] — meeting notes + Gmail → desk Suggestions inbox (daily 8:45)
- [[desk-agenda]] — desk "Discuss with MJ" items → upcoming Marketing Management note (daily 7:00)
- [[copy-sync]] — approved Google Sheets copy → Copy Library (Mon/Thu)
- [[health-check]] — watchdog; alerts phone + email if any job breaks
- [[installwatch]] — logs software installs per device
- [[hubspot-backup]] — full daily HubSpot CRM snapshot (data + config + workflow blueprints), local + Drive, rotated (live daily 2 AM)
- [[hubspot-claude-weekly-check]] — Claude cloud routine (not on the Mac), Fridays 4 PM CT: emails Allie Ken's Claude activity in HubSpot + a per-person log of every other user's Claude writes

---

## Claude Stations (terminal chat hubs)

Double-click icons in **Desktop → Claude Stations** that open a scoped Claude Code chat with its job pre-loaded, auto-resume the last chat, and warn when a chat is deteriorating (summarized 2×+, 7+ days, 50+ MB). A status line in every Claude window shows context % and times summarized. Set up 2026-11-04. Full detail: [[Claude Stations]].
- **Marketing Management** — keeps the *upcoming* MJ Weekly note current (calendar-driven, cutover at meeting start; creates the note if missing).
- **Media Tracker** — the Paid Media Tracker iteration chat (station = `~/Desktop/mtm-media-tracker/`).
- **Spec Sheets** — drop an engineering drawing in `intake/`, build a branded 1-page sales spec sheet (station = `~/mtm-spec-sheets/`; also the `/specsheet` skill).
- **MTM Marketing Request Desk** — app changes + deploy handoffs, the desk-agenda / desk-scan jobs, and big desk passes (fill, triage). Station = `~/Desktop/mtm-marketing-request-desk/` (added 2026-11-10). `/desk` still works from any chat.
- **MTM Warranty Center** — Drake's warranty app: changes, smoke tests, deploy handoffs, HubSpot/Acumatica wiring, SOP + Cheat Sheet. Station = `~/Desktop/mtm-warranty-center/` (added 2026-11-11).
- **4D Quote Builder** — changes, price/option data, HubSpot sync, the in-app Feedback list, deploy handoffs. Station = `~/Desktop/mtm-4d-quote-builder/` (added 2026-11-11).
- **Inventory Week Projects** — eight temporary one-project stations for the Dec 28-30 research; open one and say "start". Station = `~/Stations/inventory-week/` (added 2026-12-23).
- **Mac Link M5** — talks to the Claude on the M4 laptop over Remote Control (station = `~/Stations/mac-link/`, added 2026-12-16).
- **Uptime Club** app — no station yet (on hold, Allie 2026-11-11).

## System logs & references

- [[Claude Stations]] — station folders, launchers, deterioration guard, how to add one
- [[System & Command Log]] — deliberate logbook of meaningful long-term terminal commands (the *why*). Add with `logthat` / `logcmd`.
- [[Device Setup & Installs Log]] + per-device changelogs ([[M4 — Install Changelog]], [[M5 — Install Changelog]])
- [[Claude Code — Phone Access & Notifications]] — running Claude Code from the phone
- Claude account: on the MTM **Team plan** since 2026-07-20; re-login / account-change checks → [[migration-scripts]]

---
*Created 2026-07-24. This is a living index — when Claude builds or updates something, add/refresh its one-liner here and keep the deep detail in the linked note.*

## MTM Warranty Center
- **What:** Drake's warranty desk (MTM + 4D claims): triage → decision → Acumatica packets, vendor recovery, part returns, loaners, time tracking, reports; public EN/ES claim form at `/claim` and warranty transfer form at `/transfer`; voided-warranty log; HubSpot Warranty pipeline mirror + flagged Parts/Service deals; Acumatica/Club-app imports; 15-min automations + Monday digest.
- **Status:** **v7 LIVE** at mtm-warranty-center.pages.dev/app (first deployed 2026-11-06; v7 live confirmed by Allie 2026-12-18) (v6 = v5 + seven-year warranty limited to 2027 model year; v7 = authenticator code once every 10 days per browser) (Drake's first feedback round: public-form bug fix, maintenance question for all trailers, real 5-year curve, Voided warranties page, public warranty transfer form at `/transfer` + Transfers list). Steps: "Updating to v5 / v6 / v7" in `~/Desktop/mtm-warranty-center/DEPLOY.md`.
- **Source:** `~/Desktop/mtm-warranty-center/` · vault `01 - Projects/Active/MTM Warranty Center/` (Build Debrief, Phase 1 Spec, Proposal v2).
- **Replaces:** the Claims/Vendors/Loaners modules of the Uptime Club app (migrate via Import, then strip them there).

## MTM Spec Check

- **What:** sales Q&A over engineering's Top Level Drawings, with the print section shown as proof. v1 built 2026-12-10, not deployed.
- **Source:** `~/Desktop/mtm-spec-check/` · vault `01 - Projects/Active/MTM Spec Check/` ([[MTM Spec Check — Build Debrief]]).
