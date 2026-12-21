---
title: Uptime Club — Campaign Deliverables & Assets
type: note
status: active
created: 2026-06-09
tags: [uptime-club, uptime-protection, campaign, deliverables, assets]
---

# Uptime Club — Campaign Deliverables & Assets

*Running master list of everything we need to build for the Uptime Protection / Uptime Club launch. Living doc — add deliverables as they come up. Program detail lives in [[Uptime Club Overview]]; current status in [[2026-06-04 Uptime Club — Current Standing]]. Reflects the **2026-06-09 MJ meeting** ([[02 - Areas/Leadership & Strategy/MJ Weekly/2026-06-09 Marketing Management]]).*

> [!note] How to use
> Each deliverable gets a status, an owner, and enough detail to start. Status legend: 🔲 To scope · 🟡 In progress · ✅ Done. Confidential until the July splash.

---

## 1. Member Welcome Flow 🔲

*Post-signup onboarding that introduces the member's **Uptime Advocate** and makes the $795 partnership feel real on day one. First proof of "we've got your back."*

**Recommended shape: lean multi-touch, human-anchored** — ~3 automated emails + 2 genuine human touches. Not a single email (wastes the moment), not a 10-email drip (reads as corporate polish this audience distrusts).

| # | Timing | Type | Purpose |
|---|---|---|---|
| 0 | Instant on registration | Auto | **"You're in."** Confirm membership, reinforce exclusivity ("you earned this by going 2027"), set expectation: advocate reaches out within 1 business day. |
| 1 | ≤1 business day | **Human** | **Advocate intro, person-to-person** — real name, photo, direct cell/text + email. *"I'm your guy. When something goes wrong, you call me first."* The centerpiece. |
| 2 | Day ~3 | Auto | **"How to actually use this."** Glovebox reference: how to file a claim + the 2-day clock, how the loaner works, 15% off, priority scheduling, points. |
| 3 | Week ~2–3 | Auto | **Proactive value** — point to maintenance/training content (avoid downtime, don't just react). |
| 4 | ~30 days | **Human** | **Advocate proactive check-in** (call/text): *"How's it running? Anything you need?"* Un-copyable proof; seeds renewal. |

**Assets this generates:**
- 4 email templates (incl. personalizable advocate-intro w/ merge name/photo/contact)
- Advocate headshots + short bios (+ backup-advocate plan)
- "Benefits at a glance" one-pager
- "How to use your membership" guide — claim walkthrough + loaner steps
- Internal: advocate-assignment SOP + light call/text scripts (touches 1 & 4)

**Dependencies / watch-outs:**
- Advocate must be operationally real & have capacity (currently "likely [[03 - Resources/People/Service/Drake Stevens|Drake]] / warranty dept"). If one person can't scale, the personal promise breaks at touch #1.
- Company-level membership → add a step to capture/loop in the rest of the team (drivers), not just the buyer.
- Lives in HubSpot workflows; subscription billing setup still open.

---

## 2. Membership Tracking — Source of Truth 🔲

*Track signups + everything that happens across the membership lifecycle.*

> [!important] Launch approach = spreadsheet first, HubSpot later
> We don't run HubSpot **service tickets** today, so for launch the **source of truth is a spreadsheet.** Design the columns to mirror future HubSpot objects so the eventual move is a clean import, not a rebuild. Use a stable **Member ID** as the join key across tabs → becomes the HubSpot Company record later.

**Spreadsheet structure (tabs):**

**Tab 1 — Members** *(1 row = 1 company membership → future HubSpot Company)*
Member ID · Company · Primary contact · Phone/email · Member since · Originating trailer deal · Selling rep · Signup promo · Advocate · Status (Active/Lapsing/Cancelled) · Renewal date · Paid-through · # trailers registered · Renewed? · Churn date + reason · Notes

**Tab 2 — Trailer Registrations** *(1 row = 1 trailer → future custom object)*
Reg ID · Member ID · VIN · Model year · Steel/Alum · Model · Registration date · Loaner-eligible? · Loaner fee (Incl. w/ membership / +$495/yr add'l) · Fee paid? · Notes
*Identifier: **VIN is the unique key** (set it as a unique-identifier property on the future HubSpot custom object). Keep VIN format identical to the existing Deal "Trailer VIN" property — that's the join between the purchase Deal and the registration record; no conflict, properties are object-scoped. Reg ID = an autonumber surrogate/backup. Normalize VIN on entry (uppercase, no spaces) so the unique constraint actually holds.*

**Tab 3 — Claims & Loaner Log** *(1 row = 1 event → future Tickets)*
Event ID · Member ID · VIN · Type (Warranty claim / Loaner) · Date submitted · Date approved · **Days to approval** (formula) · **Within 2-day SLA?** (formula) · Loaner deployed? · Days out · Loaner cost · Advocate · Status (Open/Closed) · Notes

**Tab 4 — Dashboard** *(formulas / pivots off the tabs above)*

**Anchor the dashboard on two questions:**
- **"Are we keeping the promise?"** ⭐ Avg time-to-warranty-approval vs. 2-day SLA · % within SLA · open vs. closed claims · loaner deployments + utilization/cost
- **"Is it paying off?"** Active members + growth · **2027-buyer → member attach rate** · membership ARR ($795 × active) · additional-loaner revenue ($495 ea.) · renewal rate / churn

**KPI strip:** active members · attach rate · avg approval time · loaner deployments · renewal rate

**Watch-outs:**
- Several fields stay blank until open items resolve: points accrual rules, billing setup, advocate assignment. Build the columns now anyway.
- Data must actually flow in — claims/loaner/spend will be **manual entry (likely the advocate)** at launch since there's no ticketing automation. Factor the data-entry burden in or it rots.
- Keep one consistent Member ID scheme from day one — it's the spine of the eventual HubSpot import.

---

## Launch-critical — confirmed needed 6/9 w/ MJ 🔲

*Operational / legal / sales-enablement pieces MJ confirmed we need built for launch. **Ad copy + the project Gantt are the immediate Thursday priorities.***

- 🔲 **Ad copy + angles** *(Thursday priority)* — nail copy before creative; repurposes into the sales flyer, customer-service content, and the email flow
- 🔲 **Program-structure visualization / value comparison** — Uptime Club vs. Mac + the tier/pricing breakdown (how we *show* the value)
- 🔲 **Uptime Club Terms & Conditions**
- 🔲 **Loaner agreement** (Uptime Club version — check whether a current-loaner agreement already exists to adapt)
- 🔲 **Internal info sheet** — for sales + all departments
- 🔲 **Branded external info sheet** — sales hand-out for leads
- 🔲 **Uptime Club logo / lockup**
- 🔲 **Warranty-claim intake review** — does the current intake hold up to the 2-day-approval promise? Fix gaps
- 🔲 **Article / blog** about the Club
- 🔲 **Project plan / Gantt with deadlines** *(Thursday whiteboard session)*

---

## Backlog — deliverables to outline next

*Placeholders pulled from the campaign plan — not yet scoped. Detail as we go.*

- 🔲 July 4th / American-spirit / "Revolutionary" splash creative (all channels) — *no explicit 250 tie-in (6/9)*
- 🔲 Video series (owner / [[03 - Resources/People/Leadership/James Hunt|James]] / MTM Capital) + loaner-customer testimonials (not Greg Longardo)
- 🔲 Downtime cost / competitor comparison charts (Mac & East only)
- 🔲 7-yr warranty launch pack — blog article + LinkedIn + social + company announcement email + sales talking points
- 🔲 MS + TX growth-market materials (co-op, billboards, truck paper, direct mail)
