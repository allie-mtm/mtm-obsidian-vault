# Warranty App — Market Research & Build Blueprint

_Compiled 2026-10-02. Companion to [[Warranty App — Requirements Consolidation (2026-09)]] (the internal requirements dump). This note answers: **what do real warranty systems do, which of those patterns should the standalone MTM warranty app copy, and how does that reconcile with what is already built in the Uptime Club app?** Method: ~150 web searches/fetches across 12 commercial platforms, ~50 trailer/component-OEM warranty PDFs and dealer portals, Acumatica docs, plus a re-read of the live app source (`~/Desktop/uptime-club-cloudflare/`, build v9) and the vault._

---

## 1. Bottom line

1. **Nobody sells an off-the-shelf fit for a 1-person warranty desk at a trailer OEM.** Enterprise tools (Tavant, Syncron, PTC, Pega, SAP, Oracle, Infor) are $50k–200k+/yr and Salesforce/ERP-bound. The closest small-OEM product is **WarrantyHub at $549–849/mo** — that is MJ's "better to pay for" threshold. The closest *end-dump* analog is **Optimum Auto Solutions, which East Manufacturing runs** and credits with cutting claim processing from 35 days to 10. We should copy its shape, not buy it.
2. **The existing Claims module is a kanban of repair progress, not a warranty system.** It has no unit/VIN registry independent of club membership, no coverage math, no claim line items (parts/labor $), no part-return tracking, no vendor (supplier) claim object, no audit trail, no dealer entity. Every real system has all seven. That is the build.
3. **What already exists is worth keeping almost verbatim:** the Cloudflare Pages + D1 + R2 stack, the signed-cookie login, the claims header fields, Board/List + date-range UX, the 2-day SLA metric, the Vendors directory, the Loaner Fleet module, CSV export, and the feedback button. Lift them into a new project (`mtmwarranty`), don't rewrite.
4. **Recommended scope = Tier 0 (internal, Drake-only) first**, built around five things every surveyed system shares: **VIN lookup with coverage verdict → claim with 3 C's + photos → line items (claimed vs approved) → part-return gate → one-click vendor claim.** Dealer self-service and Acumatica money-posting come after Drake has lived in it for a month.
5. **Four policy decisions block the build and need MJ/Steve/James, not code:** pre-authorization rule, dealer labor-rate model, failed-part return window, and the "routine items" auto-approve list. Section 7 has the industry norms to pick from.

---

## 2. Keep / change / drop from the Uptime Club app

| Existing piece | Verdict | Why |
|---|---|---|
| Stack (Pages `_worker.js` + D1 + R2, cookie login, noindex) | **Keep** | Matches MJ's stack; Drake already has the URL pattern |
| `claims` header (vin, contact, make_model, issue_description, claim_type, stage, decision, status, dates, source, attachments, notes) | **Keep, extend** | Becomes the claim header; add failure/repair dates, 3 C's, codes, dealer, totals (§4) |
| `stage` New→Reviewing→Awaiting Parts→In Repair→Completed | **Change** | These are shop-progress stages; adjudication needs Need-Info, Authorized, Awaiting Part Return, Credited (§5) |
| `decision` Pending/Approved/Denied/Partial | **Keep** | Matches Siebel/Infor/Pega; add "Need Info" and a denial reason code |
| `uptime_member` flag | **Keep** | The Club app will read warranty data filtered on this; it is the only link back |
| Loaner fields on claims + `loaners` fleet table | **Keep** (move whole) | Loaner is triggered by a covered repair; it belongs with the claim even though it is a Club perk |
| `vendor_contacts` (category, warranty_contact, process_status, leverage notes) | **Keep, promote** | Becomes the `vendors` lookup that vendor claims hang off |
| `trailers` (FK → members, CASCADE) | **Replace** | Needs an owner-independent `units` registry keyed by VIN (§4) |
| `members`, `points_ledger`, `leads`, membership settings | **Drop** (stay in Club app) | Confidential program; warranty is public-facing |
| Dashboard SLA KPIs filtered to members | **Change** | Warranty dashboard = all claims; Club dashboard keeps the member slice via API |
| Public `/warranty` form + `/portal` (local Node copy only, never deployed) | **Rebuild** | MJ's three intake scenarios (web, texted link, Drake live on phone) make this the first customer-facing surface |
| R2 photo upload (disabled until billing) | **Keep, unblock** | Every OEM surveyed requires photos before work; this is a hard prerequisite |

---

## 3. Products surveyed

| Product | Market | What's distinctive / worth stealing |
|---|---|---|
| **Optimum Auto Solutions** (East Mfg's system) | Trailer/vocational OEMs | Registration → auto warranty start/end; labor-op catalog with average allowable hours; Causal + Replacement checkboxes per part; clarification loop; RMA Authorized→Shipped→Received. East: 35 days → 10 days |
| **Tavant Warranty On-Demand** (DTNA, Hyster-Yale, Trane) | Truck/CE OEMs | Dealer action folders: Draft / Forwarded (returned for correction) / Due Parts / Overdue Parts (auto-deny) / Rejected Parts; causal part must be in parts replaced; Claimed vs Approved grid with % to accept; Claim History with public + internal comments |
| **Syncron Warranty** (ex-Mize) | Durable-goods OEMs | Statuses Draft → Pending → Need Info → Approved/Rejected; auto-generate supplier claim + RMA from a warranty claim; parts kept 90 days after approval |
| **PTC iWarranty** | Large industrial | Supplier claim "packages" (batch many claims to one vendor); OEM↔vendor part cross-reference; SRT management |
| **Pega Warranty** | Auto/CE | Most explicit field list; Prior Approval, Appeal, Chargeback case types; supplier responsibility % |
| **Oracle JDE / Siebel / Fusion** | Mid/large OEMs | Cleanest status taxonomy; role-based edit rights per status; duplicate dealer-reference check; auto-generate supplier claim from dealer claim |
| **SAP LO-WTY** | Large OEMs | "Versions" of one claim per party (customer asks $100, OEM asks vendor $125, vendor pays $75) — the model for MTM's absorb-vs-recover decision tree |
| **Infor LN** | Mid-size discrete mfrs | Line flags "Return Material Required" and "Wait on Supplier Claim Approval"; one-click move of a customer-claim line to a supplier claim |
| **WarrantyHub** ($549/$849 mo) | Small/mid manufacturers | SLA timers per stage, approval $ tiers, escalation, 80+ notification triggers, audit log of every action. The price benchmark |
| **ERPNext Warranty Claim** (open source) | SMB | The MVP floor: one record + serial lookup that returns Under/Out of Warranty |
| **Claimlane / Extend / AfterShip** | E-commerce | Intake UX, customer status timeline, "forward to supplier" button; photo slots |
| **Decisiv SRM, CDK WRAP, ServicePower, Registria, Dyrect** | Adjacent | Service-event mgmt, dealer labor uplift, consumer registration — not adjudicators. Not relevant beyond UX cues |

Names that turned out not to exist as products: Warrantix (parked), Onsite Warranty (dead). Snap-on's OEM warranty page is 404.

---

## 4. Data model to adopt (mapped to today's schema)

Every surveyed system converges on the same eight entities. Existing tables noted in brackets.

**`units`** — the warranty clock. _[replaces `trailers`; no member FK]_
`vin` (index last-8 for lookup), `model`, `material`, `model_year`, `build_date`, `ship_date`, `in_service_date` (sale/delivery; the clock start), `selling_dealer_id`, `owner_name/phone/email`, `unit_no` (fleet #), `payload_rating` (must follow the trailer per 06-23 decision), `acumatica_customer_id`, `acumatica_so_nbr`, `registered_at`, `registration_source` (MTM / dealer / owner / transfer), `uptime_member`. Rule when never registered: fallback start = ship date (Wabash uses finish date + 30 days; Hendrickson uses date of manufacture).

**`coverage_lines`** — generated per unit from a policy template. _[new]_
`coverage_code` (structure / hydraulics / paint / tarp / electrical / component-passthrough), `start_date`, `end_date`, `parts_pct_by_year` and `labor_pct_by_year` (JSON arrays; MTM 2027+: `[100,100,100,p4,p5,p6,p7]` with p4–p7 **TBD**; 2026-and-earlier: 5-yr template), `transferable`, `passthrough_vendor_id`. This is where "7 yrs, 3 at 100% then prorated" finally lives in code.

**`component_passthrough`** — Wabash-style matrix. _[new, small]_
`component` (hoist cylinder, axle, suspension, tarp, lights, ABS…), `vendor_id`, `parts_months`, `labor_months`, `return_required`, `file_with` (MTM vs vendor-direct), `vendor_portal_url`.

**`claims`** header. _[keep + extend]_
Add: `claim_no` (human, e.g. W-26-0142), `request_type` (Pre-Approval / Payment), `based_on_claim_id` (resubmittal lineage), `unit_id`, `dealer_id`, `repairing_dealer_id`, `dealer_ro_no`, `date_of_failure`, `date_in`, `date_repair_complete`, `mileage_hours`, `complaint` / `cause` / `correction` (the 3 C's — replaces free-text `issue_description`), `failure_code` (VMRS Key 18), `position` (road/curb side, axle #), `causal_part_no`, `bucket` (Nick's 4: Engineering / Build quality / Vendor part / Customer misuse), `pre_auth_no`, `priority_safety`, `claimed_total`, `approved_total`, `coverage_pct_applied`, `denial_reason_code`, `settlement_type` (credit memo / check / replacement parts / customer paid), `acumatica_credit_memo_nbr`, `acumatica_wr_order_nbr`, `paid_at`. Keep all loaner fields.

**`claim_lines`**. _[new — the biggest gap]_
`line_type` PART / LABOR / SUBLET / FREIGHT / TRAVEL / MISC. PART: `part_no`, `description`, `qty`, `unit_cost_claimed`, `unit_cost_approved`, `is_causal`, `replacement_requested` (ship a part vs reimburse), `return_required`. LABOR: `labor_op_code`, `std_hours`, `hours_claimed`, `hours_approved`, `rate_claimed`, `rate_approved`, `overage_reason`. Every line: `adjudication_code`, `approved_amount`.

**`part_returns`** (RMA). _[new]_
`rma_no`, `claim_line_id`, `disposition` SCRAP / HOLD / RETURN-TO-MTM / RETURN-TO-VENDOR / PHOTO-IN-LIEU, `due_by`, `shipped_at`, `carrier_pro_no`, `received_at`, `inspection_result`, `status` Requested → Shipped → Received → Inspected.

**`vendor_claims`** (supplier recovery). _[new — Drake's #1 pain]_
`claim_id`, `vendor_id` _[→ existing `vendor_contacts`]_, `vendor_claim_ref`, `vendor_part_no`, `responsibility_pct`, `amount_requested`, `amount_accepted`, `status` Open → Submitted → Answer Received → Accepted / Partial / Rejected → Settled / Written-off, `settlement_type` (credit / replacement part / exchange), `submitted_at`, `response_due` (Navistar makes suppliers answer in 15 days — set a default and let the dashboard age it), `acumatica_ap_debit_adj_nbr`.

**`attachments`** _[replace the JSON column]_ — `claim_id`, `kind` (close-up / perspective / VIN plate / failed part / RO / sublet invoice / video / maintenance proof), `r2_key`, `uploaded_by`, `uploaded_at`.

**`claim_history`** _[new]_ — `at`, `user`, `from_status`, `to_status`, `comment`, `internal` (bool). Public comments feed the customer/dealer timeline; internal ones stay in-house.

**Lookups** — `dealers` (`approved_labor_rate`, `retail_door_rate`, `payment_method`, Acumatica customer ID), `vendors` _[= vendor_contacts]_, `labor_ops` (code, description, std hours — seed from Hendrickson L583 / SAF / Grote schedules + MTM's own), `denial_reasons`, `failure_codes` (VMRS), `routine_items` (auto-approve list), `policy_templates`.

**Users** — today there is one shared password. The warranty app needs at least named users (Drake, Steve S., James, Larry read-only, Allie) because the audit trail and "who approved" are meaningless otherwise. Cloudflare Access with Google login is the zero-code way.

---

## 5. Lifecycle (replaces the 5-stage board)

Union of Siebel, Syncron, Tavant, East, DTNA and Oracle Fusion, trimmed to what a one-desk OEM needs:

```
DRAFT → PRE-AUTH REQUESTED → AUTHORIZED
            │                     │
            └──────────────► SUBMITTED (repair done, or parts-only request complete)
                                  │
                                  ▼
                           UNDER REVIEW ◄────────────┐
                              │     └── NEED INFO ───┘   (SLA clock pauses)
                              ▼
            APPROVED | PARTIALLY APPROVED | DENIED (reason code)  → APPEALED (30-day window)
                  │
                  ▼
            AWAITING PART RETURN (only if a line has return_required; Due → Overdue → auto-deny)
                  │
                  ▼
            CREDITED / PAID / PART SHIPPED → CLOSED        (CHARGED BACK = post-close reversal)
```

Two child state machines run in parallel: **part_returns** (Requested → Shipped → Received → Inspected) and **vendor_claims** (Open → Submitted → Answered → Accepted/Partial/Rejected → Settled). The existing shop-progress idea (Awaiting Parts / In Repair) survives as a `repair_status` field, not as the primary pipeline.

Standard code lists to seed on day one: **VMRS Key 18** failure codes (10 Bent, 12 Broken, 14 Cracked, 18 Leaking, 19 Loose, 28 Improperly Installed, 35 Rusted/Corroded, 41 Torn, 44 Worn, 45 Wrong Part, 51 Inoperative); **Key 15** work accomplished (Adjust / Replace / Weld / Repair / Diagnose); **denial reasons** (missing info, coverage expired, not registered, no pre-auth, overload/abuse/modification, environmental/chlorides, aftermarket parts, maintenance not performed, wear item, part not returned, duplicate, unsubstantiated time, no defect found, vendor-direct).

---

## 6. Patterns to replicate, prioritized against what Drake/MJ/Nick asked for

| # | Pattern (source) | Who it answers | Tier |
|---|---|---|---|
| 1 | **VIN lookup auto-fills unit + live coverage verdict** (ACTIVE / EXPIRED / NOT REGISTERED / PASS-THROUGH-VENDOR) before anything else is typed (East, ERPNext, ServiceCPQ, DTNA) | Drake: "see if that part's actually under warranty"; Patty's fake-VIN case | 0 |
| 2 | **3 C's + photos as required fields; red (block) vs blue (warn) validation** (DTNA OWL, East, Cottrell's 3 labeled photo slots) | Drake: photos/video "tell me a greater story"; MJ: "we got a picture, add the picture" | 0 |
| 3 | **Claim lines with claimed vs approved $ and % to accept** (JDE, Pega, Tavant, Infor) | Nick: 4 buckets *with dollar values*; proration needs per-line math | 0 |
| 4 | **Replacement-part vs reimburse checkbox per part** (East, Hendrickson) | Drake's Hyva workaround (bill customer, reimburse later); maps to $0 SO vs credit memo | 0 |
| 5 | **Need Info state that stops the SLA clock** (Syncron, Siebel, Tavant "Forwarded") | The 2-business-day promise "from completed submission" | 0 |
| 6 | **One-click "create vendor claim from this claim"** copying lines + responsibility % + vendor part X-ref (JDE, Syncron, Infor, PTC) | Drake: "I don't have time to be arguing with our vendors"; Larry's monthly review | 0 |
| 7 | **Vendor claim aging with response-due date + per-vendor scorecard** (Navistar 15-day rule, Claimlane monthly escalation, PTC packages) | Drake: "which vendor is becoming more of an issue… give that report to Larry" | 0 |
| 8 | **Part-return gate with disposition + due/overdue timers** (Tavant Due/Overdue Parts, Navistar SCRAP/HOLD/RETURN, photo-in-lieu) | Vendors (Hyva, Vanguard) demand the failed part; today it's a filing cabinet | 0 |
| 9 | **Claim history with public + internal comments** (Tavant, WarrantyHub audit log) | MJ: status visible to Larry and team; Nick: dataset from day one | 0 |
| 10 | **Queue dashboard: aging by status, SLA color, safety-first flag** (WarrantyHub, Detering daily triage) | Allie's escalation ask (#10): who picks it up when Drake is in the shop | 0 |
| 11 | **Pre-authorization as a numbered request type** ("Based On" payment claim later; DTNA, XL, Great Dane) | Every trailer OEM voids unauthorized work; closes the Lobos self-billing hole | 0/1 |
| 12 | **Routine-items auto-approve list under a $ cap** (Great Dane routine allowances, WarrantyHub thresholds) | Lets lights/pigtails/hardware skip Steve + James | 1 |
| 13 | **Customer/dealer status timeline + email on every transition** (Extend, AfterShip, Claimlane: cuts "where's my claim" calls 40–70%) | Drake: "reassuring the customer every 20 minutes" | 1 |
| 14 | **Dealer self-service intake scoped to their units; "Submit Clarification"** (Tavant/East dealer portals) | Tracey Road, Higgs doing service; dealers not registering units today | 1 |
| 15 | **Registration/transfer flow with photo angles, 30-day gate, title check, payload capture** (Registria rating-plate photo; 06-23 decisions) | Drake's paper transfer template | 1 |
| 16 | **Resubmittal lineage + appeal window + chargeback** (DTNA Based On / Supplemental) | Prevents double-pay on re-opened claims | 2 |
| 17 | **Acumatica: CRM credit memo + $0 "WR" sales order drafts from an approved claim; AP debit adj for vendor recovery; push-notification webhook flips status to Credited** | Steve Witte's 25.90 accrual; Drake's "tie the invoice to it" | 2 |
| 18 | **Duplicate-claim detector (VIN + part + 90 days), failure clustering by model/build month, maintenance-reminder email on submit** | Nick/Joel latch + ABS valve investigations; MJ's maintenance email | 2/3 |

Explicitly **not** replicating: auto-adjudication rules engines (volume too low), AI chatbot for customers (Drake: "that just might make them more mad"), full dealer labor-rate uplift (CDK WRAP) and campaign/recall management until there is a recall.

---

## 7. Trailer-OEM norms — the policy decisions that gate the build

These are the choices MTM has to make; the industry range is given so the whiteboard can just pick.

- **Pre-authorization.** Universal among trailer OEMs: Dorsey, Felling, Landoll, Timpte, Strick ("will not be paid under any circumstances"), East (call, then open claim before work). No trailer OEM publishes a $ threshold; DTNA's is $5,000. **Decide:** pre-auth required for all labor, or only above $X / structural.
- **Dealer labor rate.** Four models in the wild: flat cap (PJ $25/h, Felling $75/h, Dexter $80/h, XL $120/h); approved dealer rate ≤ posted retail × standard time (Great Dane, DTNA, Hendrickson); OEM-cost ceiling ("not exceeding what Timpte would charge"); no labor at all from component makers (Hyva, Roll-Rite, Truck-Lite). Universal exclusions: overtime, travel, mobile calls, towing, downtime, shop supplies; diagnostic capped at 1 h. Parts markup: Great Dane dealer cost + 18%, DTNA 10% handling. **Decide:** MTM's model and the cap. **Nothing in the vault covers this today.**
- **Standard repair times.** Seed the labor-op catalog from published schedules: Hendrickson air spring 1.0 h, height control valve 1.0, welded axle 9.5 / U-bolt 5.5; SAF shock 0.5, bare axle 8.0, slider 10.0; Grote harness ≤ 3.0, LED ≤ 1.0. Add MTM's own for gates, cylinders, tarps, floors.
- **Photos.** Norm = close-up + perspective + VIN plate before work starts (East, DTNA, Cottrell); Dexter also wants build date + axle serial. DTNA pays 0.2 h for photo admin. Photo-in-lieu of part return saves freight. **Decide:** required set per claim type.
- **Failed-part retention/return.** Retain 90–120 days (Wabash 120, Syncron 90); return within 14–45 days of request (Wabash 14, PJ/Big Tex/Load Trail 30, Hendrickson/Dexter 45, Navistar 60); tag with claim # + VIN; dealer prepays freight, reimbursed if defective; not returned = claim disallowed or dealer billed full price. **Decide:** MTM's window and who pays freight.
- **Deadlines.** Owner notifies within 5 days; dealer opens claim within 10 days of discovery; claim filed within 14–30 days of repair; OEM responds within 30 days (MTM's 2 business days beats everyone — keep it, with the clock pausing in Need Info); registration within 10–30 days of sale (MTM already chose 30 for transfers).
- **End-dump coverage patterns** (for the `coverage_lines` templates): body/structure prorated 100/100/50/30/20 (Travis), 100/80/60/40/20 (MAC), 100/100/75/50/25 (Midland, with a 24/7-usage multiplier); hydraulics = cylinder maker's term only (MAC 12 mo; Hyva 12 mo from first use, no labor; Mailhot 4 yr); paint 12 mo–3 yr with chloride/stone-chip exclusions; alignment 30 days; tarps 90 days (Roll-Rite: fabric none, motors 5 yr); fatigue cracking from overload excluded. **MTM's year-4-to-7 proration % is still TBD and is needed before the template can be built.**
- **Vendor-direct routing dealers will hit:** Hendrickson WCS portal, SAF-Holland service report, Meritor OnTrac, Haldex/WABCO/Bendix direct, Grote 100% part return via RGA, Truck-Lite/Peterson RGA no labor, Jost 60-day claim with RO + VIN, Dexter photo form, Shur-Co RMA with call tag. Navistar's supplier manual is the template for MTM's own vendor terms: supplier pays material at cost + handling + dealer rate × SRT + freight; no-trouble-found split 70/30; 15-day response.

---

## 8. Acumatica integration path (read-only first)

- **No native warranty-claim object in Acumatica.** Field Service tracks company-vs-vendor warranty durations per component and a read-only Warranty checkbox on service-order lines; the community consensus is "everybody has a customization." A standalone app is the right call.
- **Step 1 (Tier 0, read-only):** a Generic Inquiry joining serial/VIN on shipments and invoices → sales order → customer, exposed via OData; the Worker pulls it nightly into `units`. This alone gives Drake VIN → dealer → in-service date without typing. Needs Daniel M. to build the GI and a service-account OAuth app (SM303010).
- **Step 2 (Tier 2, write):** approved claim → draft **CRM credit memo** on the dealer account (or a non-stock "Warranty Credit" line), and/or a **$0 sales order** on the existing **WR** order type for replacement parts; both left On Hold for Steve to release. Vendor recovery → **AP debit adjustment** against the vendor. Push Notifications (SM302000) webhook back to the Worker flips the claim to Credited. GL 25.90 stays the accrual bucket; the app stores the document numbers, never the accounting.
- **Trap to avoid:** do not rebuild pick/pack/ship. Acumatica owns inventory and SOs; the app owns the claim and links to the Acumatica document numbers.

---

## 9. Proposed build order

**Tier 0 — Drake's internal desk (build first, ~the next sprint)**
Units registry (manual + CSV + later OData) with coverage templates · claim header with 3 C's, codes, 4 buckets, photos (R2 unblocked) · claim lines with claimed/approved · lifecycle in §5 with Need-Info clock pause · part-return records · vendor-claim records with aging · named users via Cloudflare Access · queue dashboard + KPIs (open by age, approval rate, cycle time, cost/claim, claims per unit by model, top failure codes, vendor requested vs recovered) · CSV export · loaner fleet moved over · in-app feedback button · email on status change.

**Tier 1 — Customer & dealer surfaces**
Public intake at a short URL Drake can text (mobile-first, photo/video from phone) · magic-link status page per claim · dealer login scoped to their units with Submit Clarification · registration/transfer form (30-day gate, title, photos, payload) · routine-items auto-approve · maintenance-reminder email on submit.

**Tier 2 — Money & vendors**
Acumatica credit memo / $0 WR order / AP debit-adj drafts · push-notification sync · vendor claim weekly packages with response-due · component pass-through matrix driving "file with MTM vs vendor-direct" guidance · appeal + chargeback.

**Tier 3 — Later**
Campaign/recall object, PDI checklist at registration, goodwill approval $ tiers, failure clustering, duplicate detector, SMS.

**Migration from the Club app:** export `claims`, `loaners`, `vendor_contacts`, `trailers` from the live D1 (dashboard export; wrangler on this Mac isn't logged in), transform into the new schema (existing claims → header with one MISC line = $0, stage mapped New→Submitted, Reviewing→Under Review, Awaiting Parts/In Repair→Approved, Completed→Closed), then strip Claims/Vendors/Loaners from the Club app and point its dashboard at the warranty API filtered on `uptime_member`.

---

## 10. Whiteboard agenda (what still needs humans)

1. The four policy picks in §7: pre-auth rule, dealer labor-rate model, part-return window, routine-items list.
2. Year 4–7 proration percentages (blocks the coverage template).
3. Named users and roles: Drake (owner), Steve S. + James (approvers), Larry (vendor view), Steve W. (finance view), Allie (admin). Cloudflare Access + Google, or app-level logins?
4. Whether claims from dealers (Tracey Road, Higgs) are in Tier 0 or Tier 1.
5. R2 billing enablement on the MTM Cloudflare account (MJ) — hard prerequisite for photos.
6. Dedicated warranty email address and whether the Worker sends from it.
7. The HubSpot parts/service pipeline (Liberty/Cody/Lucia/Seth) vs this app — agree the boundary so claims aren't logged twice.
8. Confirm Drake's Acumatica flow (WR production orders; does a parts-only warranty get any Acumatica document today?).

---

## Sources (primary)

**Trailer / component OEM warranty procedures:** East dealer claim instructions (east-trailers.com/wp-content/uploads/2023/04/East-Dealer-Warranty-Claim-Instructions.pdf) · Optimum/East case study (optimuminfo.com/resources/success-stories/east-trailers-improves-warranty-claim-processing-time) · MAC 5-yr warranty (mactrailer.com/hubfs/Warranty%20Documents/MAC%20Trailer%20-%205%20Year%20Limited%20Warranty.pdf) · Travis claim procedure (travistrailers.com/warrantyclaimprocedure) · Wabash limited warranty + component summary (onewabash.com) · Great Dane SB475 (static.nhtsa.gov/odi/tsbs/2016/MC-10166269-9999.pdf) · DTNA WAR406 manual (static.nhtsa.gov/odi/tsbs/2019/MC-10161129-9999.pdf) · Navistar supplier warranty requirements (navistarsupplier.com/Documents/SupplierWarranty/202-A) · Hendrickson L583 (hendrickson-intl.com) · SAF-Holland labor schedule (literature1.safholland.com XL-AM10008LT) · Dorsey, Strick, Midland, PJ, Big Tex, Load Trail, Felling, XL Specialized, Talbert, Utility Keystone, Cottrell, Dexter, Jost, Roll-Rite, Warren warranty pages · TMC VMRS intro (tmc.trucking.org/sites/default/files/VMRS_INTRO.pdf).

**Platforms:** Tavant (tavant.com; Hyster-Yale + Trane dealer help portals) · Syncron warranty e-book + contractor procedure PDF · PTC iWarranty datasheet · Pega Warranty 8.6 product overview · Oracle JDE warranty claims, Siebel Automotive dealer claims, Fusion maintenance supplier warranty · SAP LO-WTY help · Infor LN service claims docs · WarrantyHub (warrantyhub.com/manufacturer-warranty-software, /claims-workflow-management) · ERPNext warranty_claim doctype · Claimlane, Extend, AfterShip, ServiceCPQ, RTA Fleet, Decisiv, CDK WRAP.

**Acumatica:** Equipment Management datasheet · community threads on warranty tracking (community.acumatica.com/field-service-112/warranty-claim-tracking-28522) · REST/OData/Push Notification help pages · credit memo API example · ASC Equipment & Warranty Tracking ISV.

**KPIs:** ClearOps "7 KPIs every warranty manager should know" · Claimlane returns/warranty KPIs · InsightPro warranty KPIs · Corpay warranty reimbursement.

**Internal:** [[Warranty App — Requirements Consolidation (2026-09)]] · Uptime Club App — Build Debrief · Uptime Club App — Feedback & Backlog · 2026-06-23 Review Warranty Docs · 2026-06-29 Uptime Club Planning · 2026-07-23 Review CAD Files… · 2026-08-27 Discuss Priorities for Parts & Service · 2026-09-08 and 2026-09-24 MJ meetings · `~/Desktop/uptime-club-cloudflare/schema.sql`, `dist/_worker.js`, `dist/js/app.js`.
