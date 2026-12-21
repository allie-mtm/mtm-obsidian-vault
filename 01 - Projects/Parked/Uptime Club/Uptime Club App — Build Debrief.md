---
title: Uptime Club App — Build Debrief
type: note
status: active
tags: [uptime-club, app, cloudflare, debrief, tech]
created: 2026-07-01
---

# Uptime Club App — Build Debrief

*Everything built for the Uptime Club tracker app the week of **June 26 – July 1, 2026**. Companion to [[Uptime Club Overview]]. This is the "what exists, where it lives, how it works, what's next" reference.*

---

## TL;DR

We built a custom web app to run the [[Uptime Club Overview|Uptime Club]] — the "interactive app in place of a spreadsheet" MJ asked for — then **deployed it live on the company's Cloudflare** account. It has a **staff admin app** and a **customer member portal**, backed by a real database. Two working copies exist: a **local source app** (for building/iterating) and the **live Cloudflare version**.

- **Live URL:** `https://mtmuptimeclub.com/admin` (staff login; custom domain live) · root `/` = logo splash · current build **v9**
- **Login:** one shared staff password (stored as a Cloudflare secret; rotatable; 12-hr session)
- **Status:** live and in testing with Drake. The Claims section is now Drake's tool for **all** warranty work (not just club claims). Photo storage (R2) is the main remaining setup item — see Open Items.

---

## Where the code lives

| Copy | Path | Purpose |
|---|---|---|
| **Local source** | `~/Desktop/uptime-club-app` | Node/Express/SQLite app — the working source we build & test in. Runs at `localhost:3000` via `start.command`. |
| **Cloudflare (live)** | `~/Desktop/uptime-club-cloudflare` | The production version: a Cloudflare Pages bundle (`_worker.js` + D1 + R2). Contains the deploy bundle, migration SQL, and `DEPLOY.md`. |
| **Tester zip** | `~/Desktop/uptime-club-app-for-drake.zip` | Standalone copy for running the local app on another computer. |

> **The Cloudflare copy (`~/Desktop/uptime-club-cloudflare`) is now the source of truth** — we edit its `dist/` files directly (`_worker.js` = backend + HTML, `js/app.js` = frontend, `css/style.css`), bump the **Build number** (sidebar footer), rebuild the versioned zip, and deploy. The old local Node/Express app is **stale** (last touched Jun 26) and is no longer the place to iterate. Every Cloudflare change bumps the Build number so we always know which version is deployed.

---

## What the app does (features)

**Staff admin app** (`/admin`):
- **Dashboard** — KPIs: "Is it paying off?" (active members, ARR, Club attach rate, renewals due) and "Are we keeping the promise?" (% within 2-day SLA, avg decision time, open claims, loaners out), plus rewards + launch/task readiness. **Tiles are clickable** and jump to their section.
- **Members** — company-level records, renewal dates, advocate, status, Acumatica + HubSpot ID fields. Create / edit / **delete**.
- **Trailers** — per-VIN registration, loaner tier (included in $795 vs +$495). Create / edit / **delete**.
- **Loaner Fleet** — the physical loaner units (Drake's request). Unit #, VIN, year/make/length/floor, status (Available / Out / Maintenance), **who it's assigned/reserved to** (member or free-text + HubSpot link), **Out-Since** and **Ready-From-Maintenance** dates, a **🔒 Reserved** badge for units spoken-for while in maintenance, and smart summary counts (free / reserved / out / maintenance). Loaded with the real 5-unit fleet.
- **Claims** — Drake's **warranty workspace for ALL claims** (club and non-club). Intake → **2-day SLA** tracking → decision → loaner deployment (72-hr target), with photo/video upload. Each claim carries an **Uptime Club member?** flag, a **Warranty type** (Service job vs Part order), and a **Stage** (New → Reviewing → Awaiting Parts → In Repair → Completed). The view has an **overview stat strip**, a **Board (drag stages) / List toggle**, a **date-range filter** (From/To + 30d/90d/This-yr/All presets), and a **Club-members-only** filter. Logging a claim never adds anyone to the Members list.
- **Rewards** — points ledger. Accrues **1% on New Equipment + Parts/Service only** (no used/rentals/financing). **CSV import** of qualifying purchases with de-dup by invoice #; Acumatica reference/customer-ID hooks for future sync.
- **Task Board** — Kanban (To Do / In Progress / Review / Done), **drag-and-drop** cards. (Renamed from "Launch Board" — it's for all Club tasks, not just launch.)
- **Vendors** — warranty vendor directory with **categories** (Tarps, Hydraulics, etc.) + filter, and a **process status** (Needed / Contacted / Process set / Blocked — e.g. Hyva flagged Blocked).
- **Leads** — submissions from the public join form.
- **Feedback** — an in-app 💬 button on every screen; entries land in a Feedback tab.
- **Settings** — editable pricing/SLAs, the Uptime Advocate's phone/email, and a **CSV Export / backup** (download any table as a spreadsheet).

**Customer member portal** (`/portal`, in the local app — not yet on Cloudflare):
- Member login (staff sets each member's password).
- Their **points balance + history**, **membership** info, **current loaner**, **trailers**.
- **Submit & track warranty claims** with photo upload; tap a claim to see full detail + their photos (scoped so members only ever see their own).
- Clickable **Uptime Advocate** card → call or email (Drake: 773-337-8559 / drake.s@mtmbuilt.com — placeholder until the dedicated Uptime Club number exists).
- Its own 💬 feedback button (for Drake/Angel testing) — tagged "Portal."

**Public forms** (local app): `/join` (membership inquiry → Leads) and `/warranty` (claim submission with photos).

**Responsive:** full tables on wide screens (uses the whole screen width), horizontal scroll where needed, and **rows collapse into cards on phones/tablets**; the sidebar collapses to a ☰ drawer on small screens.

---

## How it's built (plain-tech)

- **Local app:** Node.js + Express, Node's built-in SQLite (one file: `data/uptime-club.db`), vanilla JS front-end. Node was installed locally with no admin rights at `~/.local/node-v24.18.0-darwin-arm64`.
- **Cloudflare app:** Cloudflare **Pages** (Direct Upload, single `_worker.js` advanced mode) + **D1** (the database) + **R2** (photo storage). Login is a real **signed, expiring cookie**; the password is a Cloudflare **secret** (`ADMIN_PASSWORD`). Whole site is **no-indexed** (robots.txt + `X-Robots-Tag` on every response).
- **Design for the future:** Member ID is the spine and **VIN is the join key**; Acumatica + HubSpot ID fields are already in the data so the eventual finance/CRM sync drops in cleanly.

---

## Key decisions & rationale

- **Custom app, not a spreadsheet/no-code tool** — needed real relationships (members↔trailers↔claims↔loaners) + logins + photo uploads.
- **Cloudflare Pages + D1 + R2** (not a Node host) — matches MJ's chosen stack, free-tier friendly, no server to babysit. Required porting the backend (Cloudflare doesn't run Node/Express).
- **Admin-only first deploy** — the customer portal & public forms were intentionally left off the first Cloudflare release to reduce risk; they're a fast follow.
- **One shared staff password to start** (vs. individual accounts) — simplest for launch; easy to upgrade later. Rotating it logs everyone out (a feature).
- **Data lives in D1** (managed/replicated) so the CSV export is a convenience/portability copy, not critical backup.

---

## Open items / next steps

- [ ] **Point the domain** — Cloudflare admin adds `mtmuptimeclub.com` to the Pages project (app reachable at `mtmuptimeclub.com/admin`). Hand-off paragraph is in `~/Desktop/uptime-club-cloudflare/DEPLOY.md`.
- [ ] **Enable R2** (needs a payment method on the account = MJ's call) → then bind the `mtm-uptimeclub-uploads` bucket + redeploy to turn on **photo uploads** (gracefully disabled until then).
- [ ] **Deploy the customer portal + public forms** to Cloudflare (fast follow to the admin app).
- [ ] **Acumatica sync** (Steve) → auto-pull eligible spend for points + the "2027 units sold" attach-rate number.
- [ ] **HubSpot sync** → members/leads two-way (ID hooks already in place).
- [ ] Optional: auto-refreshing **Google Sheet** mirror; individual staff logins; dedicated Uptime Club phone number in Settings.

---

## Operating notes (for whoever maintains it)

- **To change the staff password:** Cloudflare → Pages project `mtm-uptimeclub` → Settings → Variables & Secrets → rotate `ADMIN_PASSWORD` → **re-deploy once**.
- **To ship an update:** we change the local source, port it into `_worker.js`, bump the Build number, rebuild the versioned zip (`mtm-uptimeclub-vN.zip`), and drag it into a new Pages deployment. Confirm the new Build number shows in the sidebar footer.
- **Bindings & names:** D1 database `mtm-uptimeclub` (binding `DB`), R2 bucket `mtm-uptimeclub-uploads` (binding `UPLOADS`), secret `ADMIN_PASSWORD`.
- **Full step-by-step deploy guide:** `~/Desktop/uptime-club-cloudflare/DEPLOY.md`.

---

## Timeline — week of June 26 → July 1

- **Jun 26** — Gathered all Uptime Club context from Obsidian + Granola; built the initial app (Dashboard, Members, Trailers, Claims/Loaners, Rewards, Leads, public join/warranty forms). Installed Node locally.
- **Jun 26–27** — Merged a parallel Codex build's **Task Board** (Kanban) + **Vendor Contacts** into the canonical app. Packaged a Windows/Mac tester zip for Drake; fixed launcher issues.
- **Jun 29** — Shared for remote testing via a **Cloudflare quick tunnel**. Added **in-app feedback** (synced to Obsidian), **clickable dashboard tiles**, the **Loaner Fleet** with the real fleet data, **draggable Task Board**, and the full **rebrand** with real MTM logos. Added **HubSpot hooks**, **vendor categories**, and the **customer portal** (+ portal feedback, advocate call/email, internal photo upload, portal claim detail).
- **Jun 30 – Jul 1** — **Deployed to Cloudflare Pages + D1** (live at `mtm-uptimeclub.pages.dev/admin`); migrated data; added R2-not-enabled graceful handling. Then iterated live (builds v2→v7): **CSV export/backup**, **delete** for members/trailers, rotatable password, **mobile drawer + responsive card tables + full-width layout**, versioned build labels, and the **official stacked logo** in the sidebar. Moved off Allie's personal Cloudflare into MJ's **MTM account** and attached the custom domain — **live at `mtmuptimeclub.com/admin`**.
- **Jul 24** — Resumed iterating (builds **v8 → v9**), turning Claims into Drake's general warranty tool.
    - **v8:** the **Claims section became a full warranty workspace** for ALL claims (not just club) — added an **Uptime Club member flag**, a **claim Stage** with a **drag-and-drop board** (New → Reviewing → Awaiting Parts → In Repair → Completed), an **overview stat strip**, a **Board/List toggle**, and a **Club-members-only** filter. Scoped the club Dashboard's SLA/claim KPIs to **club members only** (+ a "See all warranty claims →" link) so the 2-day promise metric isn't diluted by non-club claims.
    - **v9:** fixed a bug where a claim wouldn't save unless a member was chosen (**unlinked claims now save fine**); added a **Warranty type** (Service job vs Part order) with overview counts, a list column/filter, and a card pill; added a **date-range filter** (From/To on submitted date + 30d/90d/This-yr/All presets, custom ranges supported) that scopes the whole workspace and recomputes the overview.
    - Each needed a small one-time D1 migration (`uptime_member` + `stage`, then `claim_type`). Drake is now living in the warranty workspace and will send more feedback after a stretch of real use.

## Related
- [[Uptime Club Overview]] · [[2026-06-25 Uptime Club Task Force]]
- [[Uptime Club App — Feedback & Backlog]] (live feedback synced from the app)
- Deploy guide: `~/Desktop/uptime-club-cloudflare/DEPLOY.md`
- People: [[03 - Resources/People/Service/Drake Stevens|Drake]] (Uptime Advocate), Angel (testing)
