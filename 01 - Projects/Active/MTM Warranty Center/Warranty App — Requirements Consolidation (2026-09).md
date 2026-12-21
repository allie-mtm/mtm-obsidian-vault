# Warranty App — Requirements Consolidation

> **Updated facts (2026-12):** the 7-year warranty covers 2027 models only (not "2027+" or "evergreen"), and the Uptime Club is public but paused, not confidential. The rest is the September 2026 requirements dump, kept as written.

_Compiled 2026-09-24 from the vault + the live Uptime Club app source + past working sessions. This is the pre-whiteboard requirements dump for pulling the warranty workspace out of the Uptime Club app into its own standalone application._

---

## 1. The decision (the "why we're doing this")

**Warranty is becoming its own entity.** From the 2026-08-27 Parts & Service lunch (Allie, MJ, Drake):

- Warranty work consumed **~80% of Drake's time** over two weeks and **blocks his part sales entirely** — vendor disputes, customer calls, shop coordination, shipping.
- Decision, verbatim: **"Warranty department needs to become its own entity long-term."** Drake will manage for now, but his focus/passion is sales.
- Allie, verbatim: **"pull that warranty section out to be its own module and then… build a whole robust warranty app. We could support you with that."**
- Drake wants, eventually, a **dedicated warranty person tied to MRP** who handles the fenders/processes/booking/shipping and just tells him what's needed.
- The online **parts store is paused** until warranty support is in place.

**Structural pressure forcing the split:** the Uptime Club is a *confidential, paid loyalty program*, but Drake logs **ALL** warranty claims (member and non-member) in its app. The Club's dashboard KPIs count **club-member claims only** — so the app is simultaneously the system of record for all warranty AND a members-only program tool. That mismatch is the core reason to separate them.

**Immediate next step already agreed:** *Drake + Allie whiteboard the full UX (personas, goals, data needs) before expanding the build.* Also flagged repeatedly: **nail down table structure/relationships before building.**

---

## 2. Who Drake is / what he needs

- **Drake Stevens — Service Writer / Parts.** drake.s@mtmbuilt.com · 773-337-8559 (currently doubles as the app's "Uptime Advocate" placeholder number until a dedicated warranty line exists). Joined early 2026; ag / emergency services / heavy-equipment sales background.
- He is the **warranty intake owner** and the app's primary tester/advocate.
- **His actual daily flow (from the 2026-09-22 session):** Drake answers a customer call → helps with their part order → submits the order → MRP team picks the parts → brings them back to Drake → Drake packages and ships to the customer. So the app is part **claim intake** and part **order fulfillment / pick-pack-ship** (short-cycle: hours, not weeks).
- ⚠️ Design note from that session: pick/pack/ship for sales orders is **native Acumatica** (Distribution). Before building a fulfillment layer, confirm whether Drake enters these as Acumatica Sales Orders and whether pickers have ERP access. The likely real gap is **mobile UX + no ERP seats for warehouse pickers**, not missing functionality.

### Drake's concrete feature asks (from the app feedback backlog + meetings)
- Log claims **live, mobile, during phone calls**.
- A **direct shareable link** he can text/email to a customer to self-submit.
- **Photo + video upload** on every claim — both internally and externally (customer-attached).
- **Claims clickable** to show full detail + photos.
- **Loaner return inspection** field: was the trailer returned in condition to refund the $500 deposit?
- **Escalation/routing** (Allie's ask): "if Drake is busy in the shop or dealing with pickups and warranty claims come in… how does that trigger and flag the rest of the uptime team?"
- **Analytics:** which parts/vendors generate repeat claims.

---

## 3. What already exists today (the thing being pulled out)

**Live app:** `https://mtmuptimeclub.com/admin` — build **v9**, one shared staff password (Cloudflare secret `ADMIN_PASSWORD`, 12-hr session), whole site no-indexed.
**Stack:** Cloudflare Pages (single `_worker.js` advanced mode) + **D1** (SQLite, binding `DB`, db `mtm-uptimeclub`) + **R2** (photos, bucket `mtm-uptimeclub-uploads`, binding `UPLOADS`).
**Source of truth:** `~/Desktop/uptime-club-cloudflare/` (edit `dist/` → bump build → rebuild zip → deploy per `DEPLOY.md`). The old local Node/Express copy (`~/Desktop/uptime-club-app`) is stale.
**Data spine:** Member ID is the spine, **VIN is the join key**; Acumatica + HubSpot ID fields already present for future sync.

### Warranty-side tables (clean to move out)
- **`trailers`** — the VIN/unit registry. `member_id` (FK→members, CASCADE), `vin`, `model_year`, `material`, `model`, `registration_date`, loaner fields. ⚠️ `registration_date` is stored but **never used** in any coverage/expiration calc. ⚠️ trailers are hard-owned by a club `member` today — a standalone app needs its own **owner/customer entity** so trailers register without club membership.
- **`claims`** — the core warranty workspace. Fields: `member_id` (nullable FK), `trailer_id` (nullable FK), `vin`, `contact_name/phone/email`, `make_model`, `issue_description`, `claim_type` ('Service job' | 'Part order'), `uptime_member` ('Member' | 'Not a member'), `stage` (New → Reviewing → Awaiting Parts → In Repair → Completed), `date_submitted`, `date_approved`, `decision` (Pending/Approved/Denied/Partial), `status` (Open/Closed), `advocate`, `attachments` (JSON of R2 keys), `source` (Staff/Public form/Portal), loaner fields (`loaner_needed/status/deploy_date/return_date/cost/deposit`), `notes`. Claims **deliberately do not require a club member**.
- **`loaners`** — physical fleet: `unit_number`, `vin`, `model_year`, `make/model/length/floor`, `status` (Available/Out/Maintenance), assignment, `out_since`, `ready_date`, HubSpot links. (5 real units loaded.)
- **`vendor_contacts`** — warranty escalation directory: `vendor_name`, `category` (Tarps, Hydraulics…), rep contact, `warranty_contact`, `process_status` (Needed/Contacted/Process set/Blocked), leverage notes. Hyva/Hyva-cylinder flagged **Blocked — "reportedly never approved a warranty claim."** Cleanly separable.

### What stays with the Club (do NOT move)
`members` (membership record), `points_ledger` (rewards, 1% accrual), `leads` (membership sales). Shared/ops tables that need a decision: `settings` (mixes warranty config `sla_days`/`loaner_target_hours`/`rental_fallback`/`loaner_deposit`/advocate contact **with** club config `membership_fee`/`points_rate`), `launch_tasks`, `feedback`.

### Business logic that EXISTS in code
- The **only** warranty "calculation": a **2-day SLA** metric (`date_approved − date_submitted ≤ 2 days`; breach flag when pending too long). SLA clock **starts from completed submission, not first call.**
- Claim CRUD + kanban stage/status sync (Completed → auto-Closed); VIN normalized on write; setting a decision auto-stamps the approval date.
- R2 photo/video attach; loaner fleet mgmt; vendor CRUD; CSV export of claims/loaners.
- Dashboard warranty KPIs (SLA %, avg decision time, open/pending, loaners out) — but **filtered to `uptime_member='Member'`** only.

### Business logic that does NOT exist yet (must be built new)
- **No coverage window, no expiration date, no proration math, no eligibility check by VIN/model-year.** The "7-yr, 3 yrs at 100% then prorates" promise lives **only in marketing copy**, nowhere in code. `registration_date`/`model_year`/the 7-yr term are never read.
- No warranty registration/transfer flow, no dealer entity, no cost decision tree, no repeat-claim analytics, no customer/dealer warranty portal (a `/portal` exists for club members in the local copy only, not deployed).

---

## 4. Warranty product terms (the rules the app must eventually encode)

- **Public brand name = "Uptime Protection."** The "Uptime Club" name/Club stays confidential. Never reuse "ESA" (Extended Service Agreement aborted 2026-05-27).
- **Coverage by model year:** **2027+ end dumps = 7-year** (evergreen/permanent standard, steel or aluminum, no purchase/agreement needed); **2026 and earlier = 5-year.**
- **7-year = first 3 years at 100%, then prorates through year 7.** Proration is a coverage feature, **NOT** the warranty phasing out. Exact proration schedule after year 3 = **TBD**.
- **2-day warranty claim decision, guaranteed, in writing.** Clock starts at completed submission.
- **Loaner:** provided when a **registered** trailer is down for a **covered repair**; $500 refundable deposit; 72-hr target; if MTM can't supply a loaner, pay customer **$2,000 toward a rental**.
- Other Club perks tied to warranty ops: 15% off parts & service, priority scheduling/parts, one **Uptime Advocate** as single point of contact.
- Positioning guardrail: **confidence, not defect** — coverage is a flex; downtime ≠ defect; frame breakdowns as "if," not "when."

### Registration & transfer rules (from 2026-06-23 Review Warranty Docs)
- Online **warranty registration/transfer form** on the website.
- **New owner must register within 30 days of title transfer.**
- Requires customer info + **photos** (with instructions on required angles/areas). In-person eval also allowed.
- **Approval:** MTM reviews, can approve/deny. **Clean/non-salvage title required. No signs of modification.**
- **Payload data must follow the trailer** through ownership transfers (today it lives only on the quote) so a buyer "can't claim ignorance." Overloading voids warranty (hard to prove, but gives grounds to investigate/deny).
- **Dealers/resellers should submit registrations on new sales — not happening today** (gap to close → implies a dealer role/entity).
- Steel vs aluminum consistency: aluminum has maintenance requirements + claim process; steel doesn't → align steel language, reference the **operator's manual** as source of truth for maintenance (steel manual exists; **aluminum manual doesn't yet**). Confirm overload/abuse exclusion in steel.

### Claims classification goal (from 2026-07-23 CAD/warranty session)
- Classify every warranty issue into **four buckets with dollar values:** (1) Product engineering, (2) Manufacturing/build quality, (3) Vendor/OEM part, (4) Customer misuse. High-volume items to watch: ABS valves, latch failures, Vanguard hub oil leaks.
- No formal digital warranty DB exists yet — Drake keeps physical files + some Acumatica records.
- Acumatica: warranty via production-order report filtered to order type **"WR"**; account **25.90** (accrued warranty) captures all warranty spend. Data only back to 2025; older = physical.

---

## 5. The three intake scenarios to design for (from the lunch)
1. **Customer self-submits** via the website.
2. **Drake sends a direct link** via text/email for the customer to fill in.
3. **Drake fills it out live** while on the phone with the customer (mobile).

Plus: **auto-trigger a maintenance-reminder email** when a claim is submitted; recirculate Steve's trailer-maintenance videos to set expectations. Status board (in review/pending/etc.) visible to **Larry and relevant team**.

---

## 6. Open questions to resolve at the whiteboard
1. **App boundary** — carve out Claims + Vendors + Loaner Fleet (+ 4-bucket analytics); leave Members/Rewards/billing in the Club app. Both apps need shared/synced trailer+VIN data (VIN = join key). Decide the new **owner/customer entity** (replaces the club `members` FK).
2. **Data model / table structure first** — explicitly a prerequisite. Do the Drake+Allie persona/goals/data whiteboard.
3. **Registration + transfer flow** — 30-day window, clean title, no-mod check, required photos w/ angle guidance, payload capture that follows the trailer, dealer/reseller registration.
4. **Fulfillment vs claims** — is the app also the pick-pack-ship queue for Drake's parts orders, or does that stay in Acumatica? (Watch the "second system of record" trap — Acumatica owns PO/SO/inventory.)
5. **Escalation/routing** when Drake is unavailable → flag the uptime team.
6. **Cost decision tree** — when MTM absorbs vs waits for OEM reimbursement; vendor repeat-claim analytics.
7. **Infra** — R2 photo/video storage still needs a payment method enabled on the Cloudflare account (MJ's call). Acumatica sync (WR / 25.90) and HubSpot sync (note the **parallel HubSpot Parts/Service pipeline** effort — reconcile the two so we don't build the same thing twice). Dedicated warranty **email + phone-tree option**.
8. **Proration schedule after year 3** — still TBD; needed if the app ever computes coverage value.

---

## Source files
- `01 - Projects/Parked/Uptime Club/Uptime Club App — Build Debrief.md` (definitive build/deploy ref)
- `01 - Projects/Parked/Uptime Club/Uptime Club App — Feedback & Backlog.md` (Drake's open asks)
- `01 - Projects/Parked/Uptime Club/Uptime Club Overview.md` (brand architecture, terms)
- `02 - Areas/Leadership & Strategy/MJ Weekly/2026-08-27 Discuss Priorities for Parts & Service _ Lunch.md` (the pull-out decision)
- `02 - Areas/Leadership & Strategy/MJ Weekly/2026-06-23 Review Warranty Docs.md` (registration/transfer/coverage rules)
- `01 - Projects/Parked/Uptime Club/2026-06-25 Uptime Club Task Force.md` + `2026-06-30 Warranty details for dump trailers.md`
- `_Granola Inbox/_Review/2026-07-23 Review CAD Files… Warranty_Repair Online Store.md` (4-bucket classification, Acumatica warranty data)
- `_Granola Inbox/_Review/2026-09-08` & `2026-09-22 Marketing Management.md` (QC/warranty process; HubSpot Parts/Service pipeline)
- App source: `~/Desktop/uptime-club-cloudflare/` (`d1-setup.sql`, `dist/_worker.js`, `dist/js/app.js`, `DEPLOY.md`)
- Past session 2026-09-22 (`10a378ee`): Drake's call → order → pick → pack → ship flow + Acumatica considerations.

---

## 7. Update 2026-10-02 — Drake's wish list, his stakeholder sketch, and Allie's planning answers

**Drake's wish list (via Allie):** multi-department access (MRP, engineering, product, service…); Acumatica stays the system where the parts order or WR service job is created, IT may not grant API access soon, so make that hand-off easy regardless; a vendors area with the process and a way to push back when vendors refuse a defective part; a status pipeline; **no HubSpot sync for now**; reliable automations (he is a department of one); **time tracking** to highlight hours spent on vendors, reports, etc.

**Drake's stakeholder sketch** (photo: `_Attachments/2026-10-02 Drake warranty stakeholder sketch.jpg`), transcribed:
- **Customer → Customer Contact (Drake):** "Deals with constant customer frustration on slow resolve time. Deals with push back or no answer from vendor. Communicates with everyone below."
- **Vendors:** "Deal with vendor qualification reports. Push for resolve in timely manner. Make sure MTM is compensated appropriately for their failed product. Hold them accountable."
- **Outside Service Vendors:** "Add quotes in real time, upload qualifications for approval, attach invoices."
- **Mod:** "Reports warranty repairs on jobs & possible real-time solutions."
- **Engineering:** "Uses data to make corrective actions needed."
- **Production:** "Uses data to improve quality and operations."
- **MRP:** "Uses data as leverage with vendors."
- **4D — Jill, Brad, Jim, Carl:** "Approve or deny warranty claims, use data for production and engineering." → **4D (Four Degree) warranty is in scope** with its own approver group.
- **Accounting:** "Access to put proof behind the numbers billed to warranty."

**Allie's answers (2026-10-02):**
- Approvers: **Drake = parts, Steve Swearingen = service, James Hunt = both.**
- All MTM employees are on Google Workspace → Google sign-in, **2FA required.**
- Acumatica entry: **Drake keys parts orders, Steve keys service jobs.**
- **Not public-facing yet**, except: a **customer claim-start form** linked from the website that feeds the app (no login).
- Proof of purchase for vendor disputes: **Drake hunts by hand today.**
- **No escalation person** — it is just Drake.
- **No backfill** — start fresh.
- **No domain yet** — launch on the Cloudflare pages.dev URL, add a domain later.

**Drake's sketch v2** (`_Attachments/2026-10-02 Drake warranty stakeholder sketch v2.jpg`) adds to Customer Contact: *"Also plays detective on the warranty issue,"* and a bottom section **"Customer Contact: manual investigative work before moving up the ladder?"**:
- Customer questions: What happened? Do you have photos? What & where were you hauling? Did this happen with normal operation? Was an experienced operator using it? What's the normal routine for this unit?
- Records: *Newer trailer* — check Drive for (hopefully accurate) record keeping from the original build. *Older trailer* — locate hard copy of the original build order in the file room.
- Determinations: Has this trailer been wrecked? Is this the original owner? Is the damage due to lack of maintenance? Operator error? Misuse? Has the trailer been operated outside its limitations?
→ These become (a) the customer claim-start form questions and (b) an internal **triage checklist** on every claim that feeds the 4-bucket classification and denial reasons; the unit record gets a **build-record link** field (Drive URL or "file room") so the detective work is done once per trailer.

**Allie's answers, round 2 (2026-10-02):** weekly digest goes to **MRP (Larry + team) and Engineering**, NOT MJ — keep it clear and concise, no filler. **Jim = lead engineer for 4D.** Customer form needs a **Spanish toggle**. Access via Google Workspace must be **hardened against attackers** (see Blueprint security notes).
