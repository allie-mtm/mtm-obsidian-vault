---
type: research
status: draft
created: 2026-09-28
attendees:
  - "[[Allie Mikenas]]"
project:
area: "[[02 - Areas/Leadership & Strategy]]"
tags:
  - strategic-planning
  - lead-gen
  - demand-gen
  - 2027-planning
related:
  - "[[2026-09-24 Marketing Planning]]"
  - "[[2026-09-22 Marketing Management]]"
---

# Demand Gen & New Lead Source Research — MJ's Homework

> **Purpose:** MJ's assignment from [[2026-09-24 Marketing Planning]] — a serious research block on traditional / demand-gen marketing to stand up **a new lead source** and show a credible **path to +30% SQLs at the same-or-lower cost per SQL**, with less dependence on Google/Meta. This is the substance behind the Oct 1 slide (marketing presents after [[Brian Anderson]]).
>
> **The bar (MJ's words):** *"Is it pie in the sky or do you have a path?"* We don't need it nailed down — we need a believable path and a couple of real new sources.

---

## 1. The headline recommendation

Build **one proactive outbound lead engine** that turns the data we already talk about (**Polk + EDA**) into **validated, ranked, routed, collateral-matched call/mail lists** for the sales team — then activate it three ways: **field reps (incl. the new Southeast bird dog), curated direct mail, and outsourced appointment-setting.** 

This is the "new channel" answer. It's proactive (we go find proven buyers) instead of purely inbound (waiting on Google/Meta), which is exactly the resilience MJ wants. And it's buildable — the engine is the same shape as the dashboard app I already run (Cloudflare + D1 + HubSpot sync).

Everything else (GEO, email, TikTok, 4D, partnerships) is either **optimizing existing sources** or **top-of-funnel support** — real, but not the "new lead source" MJ is asking me to prove out.

---

## 2. The +30% SQL path (the math frame)

MJ's framing: get **~10 points** by getting better at the sources we already have, and **~20 points** by adding a couple of new sources. Here's that as an allocation. **Numbers below are illustrative — I'll plug in our real YTD baseline from the dashboard (it now tracks lead source + organic traffic).**

Let current annual SQLs = **S**. Target = **1.30 × S**.

| Bucket | Source | Incremental SQLs | Cost per SQL direction | New or optimize |
|---|---|---|---|---|
| Get better at what we have | Paid search/social efficiency (not more spend) | ~+5% | Hold or ↓ | Optimize |
| Get better at what we have | Website / GEO + email flows + fix GA4 conversion tracking | ~+5% | Very low (organic) | Optimize |
| **New source** | **Outbound engine (Polk/EDA → routed lists → calling)** | **~+8–10%** | $ per appointment | **New** |
| **New source** | **Bird dog / Southeast field lead gen** (we supply the routes/collateral) | **~+5%** | Shared w/ sales payroll | **New** |
| New source | 4D B2B business development | ~+3–5% | $ | New |
| New source | Curated direct mail (high-value + warm house list) | ~+2–3% | $$ per response | New/assist |
| Support | TikTok / partnerships / podcasts | Brand + assist | Low–med | New/assist |

**≈ 30%.** On **return:** that's not marketing's number to compute (margins/close rates live with sales + finance) and we don't need it Thursday — MJ said Oct 1 is about the *path*, not proven ROI. The bet we *can* defend is **lead quality**: this new source targets *proven buyers* of this equipment class, so the SQLs should convert better than a cold paid click. The actual return gets **proven in a cheap Q4 pilot**, and dollars aren't due until the **mid-November** budget cycle. That's the honest, credible answer — not pie in the sky.

**Resilience angle for the slide:** today we're heavily dependent on Facebook + Google. If we doubled Facebook spend we might get +20% *from Facebook* — but we'd be more fragile, not less. The engine + field + mail add SQLs that **don't depend on ad platforms at all.**

---

## 3. The lead engine — how we actually leverage Polk & EDA

This is the core of MJ's ask: *"leverage the addresses we have in Polk and EDA... turn those into conversations,"* with an **intermediate research/validation step** because *"there's too much junk in those lists."* Here's the design.

### 3a. What each data source actually is (so we buy the right thing)

- **EDA (Equipment Data Associates)** — now **"EDA by Fusable."** Sells cleaned **UCC-1 lien filings** — the record a lender files when a business *finances* equipment, all 50 states. Per record you get **equipment type/make/model, the buyer (business + address, D&B-augmented), the lender, and the filing date/location.** 
  - **Why it's gold:** a UCC filing is a *confirmed buyer* of this equipment class, and the **date is a replacement clock** — equipment financed 4–7 years ago is coming due. It's a buying-*timing* signal, not just intent. Also shows who bought a **competitor's** trailer and when (displacement targets).
- **Polk** — now **S&P Global Mobility** (rebranding to "Mobility Global" in 2026); "Polk" survives as the product brand. Built on ~100% of US vehicle title/registration data. Gives **Vehicles in Operation (VIO)** and **new/used registrations**, incl. medium/heavy **commercial truck** data + upfit info, geocoded to ZIP/county, with commercial-vs-consumer owner flags. This is the **owner universe** layer. (Trailers themselves register thin — the rich data is on the power units/fleets.)
- **Both are quote-only** — neither publishes pricing. Expect **five-figure annual minimums** for a targeted commercial extract; Polk enterprise VIO runs into six figures. **Do not put a specific data-cost number in front of leadership without a quote.**

### 3b. Cheaper/adjacent sources to blend in

| Source | Gives us | Cost |
|---|---|---|
| **FMCSA Company Census / SAFER** | Every DOT carrier: name, address, fleet size, equipment counts, dump/construction cargo, active status. ~2M records. | **Free/public** (bulk CSV) |
| **Data Axle (Salesgenie)** | Firmographic fill: small contractors, owner-operators, home-based haulers by NAICS + geo | ~$99–299/mo SMB tiers |
| **Dodge / ConstructConnect / Shovels.ai** | Construction project & building-permit signals (who's ramping up work) | ~$300–1,000/mo+ (Shovels cheaper) |
| **State DMV registration** | Direct owner/VIN lists | Paid **+ legally gated (DPPA)** — needs permissible use; this is *why* Polk exists (they handle compliance) |

**Pragmatic trio for us: FMCSA (free) + EDA (buying signal) + Data Axle (fill-in).** Add Polk later if budget allows exact registration truth.

### 3c. The pipeline (this is the "intermediate research step")

```
1. INGEST   → pull EDA filings + Polk/FMCSA owners + our dormant HubSpot
              leads (quoted, never bought) into one table
2. CLEAN    → CASS-standardize addresses (Smarty/Melissa) → NCOA move-update
   (the       → D&B business-status flag to KILL defunct businesses
   junk        → phone/email validate
   filter)   ← THIS is the step that removes the "too much junk" problem
3. SCORE    → rank each record by: equipment age vs. replacement window
   (AI)        (EDA lien date) + fit (equip type, fleet size) + distance to a
              rep/route + competitor-displacement + dormant-in-HubSpot
              → output = "who should we actually call/mail" (not the raw list)
4. SEGMENT  → split into dealer prospect / owner-operator / fleet
   + MATCH     → attach the RIGHT collateral to each (dealer one-pager vs.
              owner-operator brochure) and the right rep/channel
5. ACTIVATE → geocode (Mapbox) → cluster into drive routes → push to:
              • field reps + Southeast bird dog (Badger Maps, synced to HubSpot)
              • direct-mail print run (curated segment)
              • inside sales / appointment-setter (callable segment)
6. MEASURE  → write source back to HubSpot (hidden source property),
              matchback + holdout + call tracking
```

### 3d. Build vs. buy — the MTM-shaped answer

- **We build** steps 1–4 (ingest, clean, score, segment). This is the same stack as my dashboard app (Cloudflare Pages + D1, HubSpot sync). Cleaning/scoring is an AI pass over enriched rows — squarely in what I already do.
- **We buy** the data feeds (EDA; maybe Data Axle) and a rep-facing routing front-end — **Badger Maps** is purpose-built for outside sales (plots CRM accounts, optimizes daily routes, syncs to HubSpot), **~$35–44/user/mo**.
- **We optionally outsource** the dialing to an appointment-setter (see §4) so reps only get booked meetings.
- **Validation/enrichment tools:** Smarty (cheapest US address), Melissa (address + phone, CASS-certified, ~$5–12k/yr), D&B for business-status. Geocoding: Mapbox (~$0.75/1,000, ~85% cheaper than Google).

**The bird dog connection:** the new Southeast boots-on-the-ground hire is the *human activation layer* for this engine — we feed him validated, routed, collateral-loaded lists so he's hunting the right addresses, not driving blind. Same for existing territory reps. This is how "marketing supports sales effectiveness" becomes concrete.

---

## 4. Outsourced demand gen (the "should we hire an agency" question)

MJ's instinct was right to be picky. There are three vendor types — only one is our channel:

- **(a) Appointment-setting / SDR-as-a-service** ✅ — US-based reps dial our target list, qualify, and **book meetings on our reps' calendars.** Product = booked SQLs. Works for considered, phone-friendly, offline purchases (us). **This is the one.**
- **(b) Intent-data / demand-gen agencies** ⚠️ — identify "in-market" accounts and run campaigns, usually **+ your ad budget.** Intent data is thin for a niche like end-dump trailers (built for SaaS). This is the *"they just want the ad budget"* trap MJ called out. Use their *data* as fuel, not as the channel.
- **(c) List-calling services** — cheap, transactional, higher risk of offshore dialers and thin leads. Owner-operators sniff out a script instantly. Only for cheap list-burn tests.

**Shortlist (US-based, construction/equipment experience):**

| Vendor | Why it fits |
|---|---|
| **Concept** (conceptltd.com) | Construction-*equipment*-specific; works with OEMs + dealers. Closest audience match. |
| **Abstrakt Marketing Group** | Explicit construction/industrial; **guarantees meetings or works free until met**; no offshore. |
| **GenSales** | US callers dialing by hand, dedicated contractor/construction practice. |
| **SalesRoads** | North-America SDRs, 100k+ appointments set, 4.9 Clutch. |
| **Callbox** | Named manufacturing + logistics/trucking practices (larger, uses global centers). |

**Cost:** retainers cluster **$3k–$9k/mo**; per-appointment **$300–600** for quality; hybrid (base + per-meeting bonus) is the smart structure — they own quality. In-house SDR for comparison = $80–110k/yr loaded.

**How to buy it safely:** paid **3-month pilot** (the market minimum anyway), a **written qualification/reject spec**, hybrid or per-meeting pricing, and judge on **show-rate**, not "meetings booked." Ask flatly where their callers sit. Walk from anyone who pivots to our ad budget.

---

## 5. Direct mail — the honest version

Direct mail fits us **because** the products are high-ticket and our audience is *under-mailed* — an owner-operator/fleet decision-maker gets 6,000+ digital impressions a day but <5 pieces of physical mail (~1,000× less competition in the mailbox). But MJ's warning holds: **it rarely visibly pays for itself, and blanket mailing is the #1 money pit.**

**Plan around these, not the hype:**
- **Response rates:** **5–9% to our known/house contacts**, **2–4% to cold prospects.** ("Response" = a call/scan/visit, not a sale.)
- **Cost per piece (all-in):** postcard **$0.53–1.50**; oversized postcard **$0.40–1.00**; **brochure ~$2.30–5.00**; dimensional/lumpy (for named big accounts) **$5–25+**. At our list sizes (hundreds–low thousands) we won't hit bulk pricing — budget the high end. *Rough: a 1,000-piece brochure drop ≈ $2,300–5,000.*
- **What makes it work:** curated list + variable personalization + **rep follow-up within days** (mail warms up the call — it's not a standalone). The "offer" for a $50k+ purchase is *the next conversation* (spec sheet, yard visit, financing/lease angle), not a discount.
- **Attribution (be honest with leadership):** hard for long cycles + small lists. Best defensible method = **holdout group (exclude 10–20%) + matchback against HubSpot pipeline + a unique call-tracking number.** Judge on *pipeline influenced*, not last click. ⚠️ Coordinate the tracking number with our paused CallRail routing (fallback line 708.831.2090).

**Where to point it:** the combined **end-dump + 4D brochure** → **dealer prospects, large fleet targets, and named high-intent accounts** (from the engine), plus a warm **house-list** postcard where the 5–9% lives. This is exactly the "who gets the expensive brochure" targeting problem MJ raised — the engine (§3) *is* the answer to it. The TLDR direct-mail-resurgence read I flagged checks out: physical cuts through inbox fatigue, and consumers don't mind AI-made *mail* the way they mind AI slop in the feed.

---

## 6. Recommended sequence

**Q4 2026 (set the stage — this is what "path" means):**
1. Pull our real YTD lead-source baseline + current cost per SQL from the dashboard → build the incremental model with real numbers.
2. **Fix GA4 key events** (quote-form conversions aren't flagged → we have no verified conversion baseline). Nothing else can be measured properly until this is done.
3. Get **quotes** from EDA (and price Data Axle) — no numbers to leadership until quoted.
4. Prototype the engine on **free FMCSA data + our dormant HubSpot list** to prove the clean→score→route flow before paying for EDA. ⚠️ Check marketable status / opt-out / hard-bounce suppression before any email to the HubSpot dormant list.
5. Shortlist + intro calls with **2–3 appointment-setters** (Concept, Abstrakt, GenSales) — learn from the pitches even if we don't sign.

**Q1 2027 (activate):**
6. Engine feeds the **bird dog + territory reps** routed lists (Badger Maps).
7. **Direct-mail pilot** to ~100–200 high-fit accounts + a warm house-list postcard, with rep follow-up + holdout/matchback.
8. If pilots hold, sign a **3-month appointment-setter pilot** on hybrid pricing.

---

## 7. What goes on the Oct 1 slide (my ~4 min after Brian)

- **One line of framing:** *"We grow SQLs 30% at the same or lower cost per SQL, and we get less dependent on Facebook and Google doing it."*
- **One visual:** YTD leads by source → the incremental stack to +30% (get ~10% better at what we have + add new sources).
- **The new channel, named:** a proactive **outbound lead engine** — we turn Polk/EDA proven-buyer data into validated, routed call/mail lists for the field team (incl. the new Southeast rep), with direct mail and outsourced appointment-setting as activation.
- **The honest part:** *"Return is what we prove in Q4 — data quotes, a measured pilot, then the budget in November."* That's the path, not pie in the sky.
- **The enabler:** all of this (plus GEO, TikTok, 4D) needs **content and hands** → the in-house hire.

---

## Sources & confidence

- **All Polk/S&P and EDA dollar figures are quote-only — no public price exists.** Don't cite a data-cost number without a quote.
- Vendor pricing, direct-mail benchmarks, and tool costs are from vendor/industry/review pages (2025–2026), directional not contractual.
- Direct-mail response benchmarks (4.4% DM / 0.12% email, 9% house / 4.9% prospect) trace to the **2018 ANA/DMA Response Rate Report**, recycled since — treat as directional; our own past-campaign data is a better baseline if we go formal.
- Key links: EDA edadata.com · Fusable API fusable.com/fusable-api · S&P Mobility spglobal.com/mobility · FMCSA data.transportation.gov · Melissa/Smarty (data hygiene) · Badger Maps (routing) · Abstrakt/Concept/GenSales/SalesRoads/Callbox (appointment-setting).

*Full source lists for each area are in the research backup if needed.*

**See also:** [[2026-09-29 Traditional Lead Gen Vendor Shortlist (niche-scoped)]] — named, priced, niche-scoped firms for direct mail, referrals, events, dealer recruitment, and strategy-only help (none want the ad budget or the brand).
