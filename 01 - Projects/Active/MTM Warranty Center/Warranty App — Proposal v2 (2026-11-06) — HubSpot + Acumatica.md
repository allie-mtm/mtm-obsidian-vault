# Warranty App — Proposal v2 (2026-11-06): structure, HubSpot sync, Acumatica path

_Written 2026-11-06 for Allie's sign-off before any build. Supersedes two items in [[Warranty App — Phase 1 Spec (2026-10)]] (the "no HubSpot" decision and the Acumatica-by-packet-only path); everything else in the Phase 1 Spec stays locked. Inputs: Drake's stakeholder notes photo (`~/Downloads/IMG_5951.jpg`, 2026-11-06 — it is the same sketch v2 already transcribed in [[Warranty App — Requirements Consolidation (2026-09)]] §7, nothing new), the three vault planning notes, the live HubSpot portal (pipelines, tickets, properties), Granola meetings Jun–Nov 2026, and fresh outside research (sources at the end)._

---

## 1. What changed since the Oct 2 plan

| Item | Oct 2 plan | Now |
|---|---|---|
| HubSpot | "No HubSpot sync for now" (Drake's wish list) | **Sync to HubSpot** (Allie, 2026-11-06). Open question = new Warranty pipeline vs. a property tag on the Parts/Service pipelines → §3 |
| Acumatica | Copy-ready packets only, no API | **Sync "through Drake's own login"** where possible; direct Acumatica access saved for a later iteration because it pulls IT in → §4 |
| R2 photo storage | Blocked on MJ | **Approved** — MJ 2026-10-06: "It's fine" (10 GB free, then $0.015/GB-mo; account runs ~$5/mo today). Uploads are no longer a gated feature |
| Drake's notes | Sketch v2 | Same sketch; confirms the stakeholder map below |

**Drake's stakeholder map (from the photo — the roles the app must serve):** Customer → **Customer Contact (Drake)**: slow-resolve frustration, vendor push-back/no answer, communicates with everyone below, plays detective. **Vendors**: qualification reports, push for timely resolve, make sure MTM is compensated, hold accountable. **Outside service vendors**: add quotes in real time, upload qualifications for approval, attach invoices. **Mod**: reports warranty repairs on jobs + real-time solutions. **Engineering**: corrective actions. **Production**: quality/ops improvement. **MRP**: leverage with vendors. **4D (Jill, Brad, Jim, Carl)**: approve/deny 4D claims, use data. **Accounting**: proof behind numbers billed to warranty. Bottom half = the customer-context questions + records check + six determinations → already the customer form (§4 of the spec) and the triage checklist (§5).

---

## 2. What the live systems look like today (checked 2026-11-06)

- **HubSpot deal pipelines:** New Trailer Sales (default), Used, Rentals, **Service (id 678610518: Preparing Quote → Quote Sent → Pending Insurance → Quote Accepted → Won/Lost; 142 deals)**, **Parts (id 713663820: Preparing Quote → Quote Sent → In Picking/Production → In Shipping → Won/Lost; 310 deals)**, 4D New Trailer Sales. Parts and Service are real, in daily use.
- **HubSpot tickets:** one default "Support Pipeline", **0 tickets ever created**. No custom objects active (Service object deactivated). Seats: core, sales-pro, view-only, agent, partner — no Service Hub seat visible.
- **Deal properties:** no VIN/serial/warranty/claim property exists today; `model` and `trailer_specifications` are the only unit-ish fields.
- **Acumatica:** warranty lives as production orders of type **WR** (service) and parts orders Drake keys; accrued warranty = GL **25.90**; data back to 2025 only. No warranty object in Acumatica (community consensus: everyone customizes — Cases screen or PO-return-to-vendor hacks).
- **Uptime Club app** (mtmuptimeclub.com/admin, v9): Drake's current claims board; its claims/loaners/vendors tables migrate per Spec §11.

---

## 3. HubSpot: new Warranty pipeline vs. property tag — recommendation

**Recommendation: a dedicated "Warranty" deal pipeline for the claim itself, AND an `is_warranty` + `warranty_claim_no` property on the Parts/Service deal that the approved claim spawns.** Both, each where it belongs.

Why not just a property tag on Parts/Service:
1. A warranty claim's lifecycle (New → Triage → Pending Approval → Approved/Partial/Denied → In Repair / Parts Ordered → Awaiting Part Return → Closed) does not fit "Preparing Quote → Quote Sent → Closed Won." Drake would be dragging claims through sales stages that mean nothing for a claim.
2. Warranty is cost, not revenue. Tagged warranty deals inside Parts/Service inflate counts, skew stage conversion and the amounts Brian/MJ read off those pipelines (see [[revenue-source-of-truth-not-hubspot]] — don't make HubSpot revenue muddier).
3. Pipeline-level reporting, views, and automation are free once it's its own pipeline; a property filter has to be remembered on every report.

Why not tickets: semantically closer (HubSpot's support object has "Waiting on contact" ≈ Need Info and SLA tooling in Service Hub), and zero legacy data to pollute — but nobody at MTM works in tickets, custom ticket pipelines may need a Service Hub subscription (HubSpot's "Simplified Pipeline Limits" beta lifts that, not confirmed for this portal), reps and Brian live in Deals, and the **4D quote builder's HubSpot sync code (deal create/update, contact match, stage pull, PDF attach) is reusable as-is for deals**. Tickets = fallback if you'd rather keep warranty out of the Deals tab entirely.

**Proposed Warranty pipeline stages** (mirror of the app's stages, so the HubSpot board reads the same as the app): New · Triage · Need Info · Pending Approval · Approved · Partial · Denied · In Repair / Parts Ordered · Awaiting Part Return · Closed. (Won/Lost semantics: Closed = won, Denied = lost, so HubSpot's closed-state logic still works.)

> **Superseded 2026-11-06 (Allie, during setup):** 6 stages only — New · Triage · Pending Approval · Approved · Denied · Closed. Partial is a coverage % on Approved; In Repair / Parts Ordered live on the linked Parts/Service deal; Need info / Awaiting part return / Vendor claim open are **tags** (`warranty_tags`), not stages. Fulfillment deals are $0. See the Build Debrief v2 section.

**What syncs and in which direction** (same rule as the quote builder — [[quote-builder-hubspot-is-source-of-truth]] for people, app is truth for the claim):
- **App → HubSpot, one deal per claim:** name `W-26-0001 · VIN last 8 · Customer`, stage mirrored on every transition, `amount` = approved claim value (cost visibility for Accounting; pipeline excluded from revenue reports), properties: `warranty_claim_no`, `warranty_brand` (MTM/4D), `warranty_claim_type` (Part order / Service job), `warranty_bucket` (Engineering / Build quality / Vendor part / Customer misuse), `warranty_decision`, `warranty_denial_reason`, `warranty_vin`, `warranty_coverage_verdict`, `warranty_app_url`. Owner = Drake (parts) or Steve S. (service); 4D claims = Jill. Associated to the HubSpot contact + company (email match → use HubSpot record; phone match → "do you mean?"; never edit existing contacts — proven in quote builder v13).
- **App → HubSpot timeline:** a note on decision, on vendor-claim outcome, and the evidence packet / decision letter PDF attached as `PUBLIC_NOT_INDEXABLE` (private files are invisible to Core-seat users — quote builder v14 lesson).
- **Approved claim → fulfillment deal:** when a claim is Approved/Partial, the app creates (or links) a **Parts** or **Service** pipeline deal with `is_warranty = true`, `warranty_claim_no`, amount = approved $, owner Drake/Steve. That is the "property tag" idea, placed on the leg that actually flows through Parts/Service today, so picking/shipping and Steve's service flow keep working unchanged and warranty volume is filterable there.
- **HubSpot → app:** contact/company changes only, plus a 15-min stage pull as a safety net if someone drags a Warranty deal in HubSpot (app logs it as a history event and asks Drake to confirm — HubSpot never silently changes a decision).
- **Customer form submission:** creates the app claim immediately; the HubSpot deal + contact are created when Drake moves it out of New (so spam/duplicates never hit the CRM) — same "create people at a defined point" rule the quote builder settled on.

**Side benefit worth deciding:** customer-facing emails (receipt, Need Info, decision) could go out through HubSpot (already-authenticated sending domain, logged on the contact timeline) instead of standing up `warranty@mtmbuilt.com` SPF/DKIM. Workflow emails need marketing-contact status; the Single-Send API needs the transactional add-on. Recommendation: Phase 1 sends system email from the app (Resend/Postmark, as specified) and logs a timeline note in HubSpot; revisit HubSpot sending once volume justifies it. Your call.

---

## 4. Acumatica "through Drake's own login" — what that can realistically mean

Facts that shape this (2026 licensing guide + Acumatica community):
- A username/password REST login (`/entity/auth/login`) works, but it is still a server-to-server API connection: it consumes one of the licensed **Web API connections** (capped per tier — 5/10/20/60 in the 2026 guide; separate from named users), needs the Web Services API enabled and API rights on Drake's role, and must log out or it holds the slot. It also means storing Drake's ERP password in the app. That is "connecting straight to Acumatica" wearing Drake's badge — IT would see it, and it's the wrong security posture.
- The proper "Drake logs in and consents" route is OAuth authorization-code, which requires an admin to register a Connected Application (SM303010) → that is the IT involvement you want to defer.

So "his own login, no IT" realistically means **Drake-driven transport, not an app-held credential**:

**Phase 1 (recommended): copy-ready packets out + file/email import in.**
- Out (already in spec §7): Approved claim → "Copy packet" (parts for Drake, WR job for Steve) → they key it in Acumatica as today → paste the Acumatica doc number back; HubSpot deal gets `acumatica_doc_nbr` too.
- In (new): an **Import page** that accepts the Excel/CSV export of Acumatica Generic Inquiries Drake can already run under his login — **Trailers Shipped** (VIN, customer, ship date → fills `units` and the warranty clock), **WR production orders** (doc #, VIN, status, cost → matches open service claims), **25.90 accrued warranty** (monthly cost tie-out for Accounting). Drag-drop, or Acumatica's built-in "schedule this report by email" sends it to an app inbox address on a weekly cadence (Allie raised exactly this on 2026-09-22) and a Cloudflare Email Worker parses it. Idempotent upserts keyed on VIN / doc number. Zero IT, nothing stored, runs on Drake's permissions.
- Design rule: the import maps into the **same tables and field names** a future OData/API feed would fill, so swapping the transport later is a plumbing change, not a data change.

**Phase 2 (still no IT, if it works in practice):** a "Send to Warranty App" bookmarklet/extension that runs inside Drake's logged-in Acumatica browser tab, reads the GI via OData in his session, and posts to the app. Needs a spike to confirm Acumatica's page security allows it; not a Phase 1 dependency.

**Phase 3 (needs Daniel/IT):** Connected Application + OAuth (Drake consents once) or a service account → nightly GI/OData into `units`; later, write-side drafts (WR sales order, credit memo, AP debit adjustment against the vendor) left On Hold for Steve/Steve W. to release. Push notifications flip the claim to Credited. Still logs out properly to respect the Web API connection cap.

---

## 5. App structure (Phase 1 Spec, with the deltas applied)

**Stack:** Cloudflare Pages advanced worker + D1 + R2 (approved) + cron Worker for sync/digests, new project `mtm-warranty` in the MTM account, pages.dev URL first. Same build toolchain as the 4D quote builder (self-healing schema, console-safe migrations, error reports to a feedback inbox).

**Modules / screens**
1. **My Queue** — items waiting on me, oldest first, business-day age colors (green <1, amber 1–2, red >2).
2. **Board / List** — pipeline columns (stages above), filters brand/type/bucket/vendor/date/"needs part return"/"vendor claim open"; same Board/List + date-range UX Drake already uses.
3. **Claim detail** — Unit & coverage verdict · Customer's story + media · Triage checklist (gates Pending Approval) · Decision (type, coverage %, denial reason) · Lines (parts/labor/sublet, claimed vs approved) · Repair (Mod shop work performed) · Vendor claim(s) · Part return · Loaner · **Acumatica card** (packet + doc #) · **HubSpot card** (deal link, sync status, last sync) · Time log · History (public/internal).
4. **New claim (staff)** — Drake live on the phone; VIN lookup first; Draft in 30 seconds.
5. **Units** — VIN registry (MTM + 4D), owner, dealer, in-service date, coverage summary, build-record link, claim history, **Acumatica import status** per unit.
6. **Vendors** — profiles seeded from the supplier sheet, required-evidence checklist, filing method, escalation ladder, scorecard; vendor claim stub auto-created when triage marks "supplier part"; evidence-packet PDF; chaser automation.
7. **Outside service vendors (Drake's sketch)** — Phase 1 = fields on the claim (quote $, qualification docs, invoice upload, approve/deny the quote). Phase 2 = a tokenized no-login upload link per claim so the shop attaches its own quote/invoice. Phase 3 = shop logins.
8. **Reports** — buckets by month (Engineering), repeat-failing parts, vendor scorecard (MRP), cycle time + approval rate, hours by category/vendor (the "warranty hire" number), cost per claim, **Accounting tie-out** (approved $ vs Acumatica WR/25.90 import). CSV export everywhere.
9. **Import** — drag-drop / email-in for the Acumatica exports (§4).
10. **Settings** — policy placeholders, stage names, denial reasons, routine items, digest recipients, users/roles, **HubSpot field map + sync log**, **Acumatica import mappings**.
11. **Public `/claim`** — EN/ES customer form (Spec §4), Turnstile, 10 files/25 MB, receipt email with claim number.

**Roles** unchanged from Spec §2 (Drake owner; Steve S. service approver; James senior; Jill/Brad/Jim/Carl for 4D; Engineering/MRP/Production/Accounting read + exports; Allie admin). Login = Spec §12 option A (Cloudflare Access + Google + app authenticator), fallback B.

**Automations** unchanged from Spec §10 (receipts, Need Info emails, approver nudges at 1 and 2 business days, vendor chasers every 5 business days → Larry on the 3rd, part-return reminders, Drake's 7 am board, Monday digest to MRP + Engineering only — never MJ), plus: HubSpot sync retries + a catch-up pass in the cron, and an import-health check ("no Trailers Shipped file in 14 days").

**Data tables** = Spec §6 plus: `hs_links` (claim → deal id, fulfillment deal id, contact/company ids, last sync, lock), `hs_log`, `acumatica_imports` (file, type, rows, upserted, errors), and on `claims`: `acumatica_doc_nbr`, `acumatica_doc_type`, `fulfillment_deal_id`.

---

## 6. Outside research — what's new since the Oct 2 blueprint

The Oct 2 survey (12 platforms, ~50 OEM procedures) still stands; this pass focused on the two new questions.
- **CRM modelling:** the consistent advice is an **asset/unit record that outlives the contact and the deal** (serial, model, in-service date, warranty expiry as a date, service history) with claims hanging off the asset, not the person. The app's `units` table is that record; HubSpot only needs the VIN on the deal because the app owns the registry. HubSpot's own community answer for warranty tracking favoured a deal pipeline with stages and properties; tickets are built for short-cycle support work and "outgrow" into custom objects for longer, multi-step cases.
- **Small-manufacturer tools:** WarrantyHub ($549–849/mo, ERP API, no HubSpot connector found), Dyrect (native HubSpot, ~$49/mo, D2C-oriented, weak ERP), ReverseLogix (HubSpot + big ERPs, enterprise-priced, returns-first). None combines a HubSpot connector and an Acumatica integration for a one-desk OEM — same conclusion as October: build it.
- **Acumatica reality:** no warranty object; users model vendor recovery as a **PO return receipt of a non-stock item to the warranty vendor** or customize the Cases screen. That is a useful hint for Phase 3: the vendor-claim packet should carry exactly what Larry/Steve W. need to key a PO return / AP debit adjustment.
- **OEM dealer-portal norms** (East/Optimum, ServiceNow, SAP): pre-authorization by phone before work, claim invisible to the OEM until "Save & Submit," RMA screen showing what must be returned and where. All already in the spec's pipeline and part-return gate.

---

## 7. Decisions needed from Allie before build (nothing starts until these are answered)

1. **HubSpot object:** Warranty **deal pipeline** (recommended) or **tickets**?
2. **Direction:** app = source of truth for the claim, HubSpot = mirror + people (one-way writes, contact pull, stage pull as a safety net). OK?
3. **Fulfillment leg:** auto-create a flagged Parts/Service deal on approval (owner Drake / Steve S.)? Or only when Drake clicks "create order"?
4. **Acumatica Phase 1 = packets out + import in.** Which Generic Inquiries/reports can Drake already export under his login (Trailers Shipped? WR production orders? 25.90)? If none exist yet, who builds a GI — can Drake/Nick, or is that Daniel?
5. **Customer emails:** from the app (needs `warranty@mtmbuilt.com` DNS — Cloudflare DNS, possibly no IT) or via HubSpot?
6. **Name + URL:** pick the exact product name now so it's used in full everywhere (e.g. "MTM Warranty Desk" / "MTM Warranty Center" — your pick), project `mtm-warranty`, pages.dev first.
7. **Still-open items from Oct 2** (unchanged): 5-year document for 2026-and-earlier; Phase 1 email allowlist; Settings defaults (pre-auth rule, outside-shop rate cap, part retention days, routine items); vendor list gaps (tarps, ABS, hubs, latches, paint).
8. Confirm the rest of the Phase 1 Spec stays locked as written.

**Build order once approved:** Units + coverage templates → claims + triage + pipeline → customer form (EN/ES) → HubSpot sync (reuse quote-builder module) → vendor module + evidence packet → Acumatica packets + Import page → time log → automations + digest → login/Access → migrate Club-app loaners/vendors/open claims → Drake lives in it 2 weeks → monthly iteration with the in-app feedback button.

---

## 8. Decisions recorded 2026-11-06 (Allie)

1. **HubSpot object = dedicated Warranty deal pipeline.** ✅
2. **Fulfillment leg = auto-create the flagged Parts/Service deal on Approved/Partial** (owner Drake for parts, Steve S. for service). ✅
3. **Acumatica Phase 1 = copy-ready packets out + Import page in** (Excel export / emailed GI report under Drake's own login). Direct API deferred. ✅
4. **Customer-facing emails go out through HubSpot, not the app.** ✅ Design consequence: the app writes the claim's state to deal properties (`warranty_claim_no`, `warranty_language` EN/ES, `warranty_missing_items`, `warranty_decision`, `warranty_next_steps`) and moves the stage; **HubSpot workflows on the Warranty pipeline send the receipt / Need Info / decision emails** to the associated contact, EN and ES versions branched on `warranty_language`. Contacts created by the app must be set as marketing contacts (or the transactional add-on used) — confirm which the portal supports before building the templates. Internal alerts (approver nudges, vendor chasers, Drake's 7 am board, Monday digest) still come from the app's cron Worker, so `warranty@mtmbuilt.com` DNS is no longer a Phase 1 prerequisite.

Still open before build: exact app name; which Acumatica GIs Drake can export today; Phase 1 email allowlist; Settings defaults; vendor list gaps; 5-year document; marketing-contact vs transactional email mechanism in HubSpot.

---

## Sources (this pass)
HubSpot portal 44009009 (pipelines, ticket count, deal properties, org details — read 2026-11-06) · Granola: 2026-08-27 Parts & Service lunch, 2026-09-08 and 2026-09-22 Marketing Management (HubSpot QC/tickets idea; Trailers Shipped report + Acumatica API/Daniel), 2026-10-06 Marketing Management (R2 approved), 2026-07-23 CAD/warranty session (WR orders, 25.90, four buckets) · [Acumatica Licensing Guide April 2026](https://www.acumatica.com/media/2026/05/Acumatica-Licensing-Guide-April2026-Final-May-21.pdf) · [Acumatica REST login headers (community)](https://community.acumatica.com/other-developer-topics-290/rest-login-headers-31690) · [API login limit with access token (community)](https://community.acumatica.com/develop-integrations-with-web-services-apis-289/api-login-limit-error-for-rest-api-calls-with-access-token-5552) · [REST API logout (community)](https://community.acumatica.com/develop-integrations-with-web-services-apis-289/rest-api-logout-method-19817) · [Stacksync Acumatica API guide](https://www.stacksync.com/blog/acumatica-api-integration-guide) · [Apideck: configuring an Acumatica Connected Application](https://developers.apideck.com/connectors/acumatica/docs/application_owner+oauth_credentials) · [MYOB/Acumatica OAuth registration](https://help.myob.com.au/advanced/Docs/Published/IntegrationDevelopmentGuide/OAuthOIDC_Registration_GeneralInfo.html) · [Acumatica warranty claim tracking (community)](https://community.acumatica.com/field-service-112/warranty-claim-tracking-28522) · [Warranty costs in Field Service (community)](https://community.acumatica.com/field-service-112/how-are-companies-supposed-to-track-warranty-costs-in-field-service-33754) · [GI via OData friendly names (community)](https://community.acumatica.com/reports-and-generic-inquires-115/generic-inquiry-via-odata-friendly-names-and-extra-fields-31573) · [HubSpot: set up and customize pipelines](https://knowledge.hubspot.com/object-settings/set-up-and-customize-pipelines) · [HubSpot community: track customers through warranty phase](https://community.hubspot.com/t5/CRM/How-do-I-track-customers-through-warranty-phase/td-p/19429) · [HubSpot community: link products to tickets](https://community.hubspot.com/t/how-can-you-link-products-to-tickets-without-having-a-products-linked-to-a-deal-yet/109307) · [Ziel Lab: when to build a custom object](https://ziellab.com/post/hubspot-custom-objects-revops-b2b-guide) · [Hypha: HubSpot CRM data architecture](https://www.hyphadev.io/blog/complete-guide-hubspot-crm-data-architecture) · [WarrantyHub manufacturer software](https://warrantyhub.com/manufacturer-warranty-software/) · [Dyrect warranty software guide](https://www.dyrect.co/guide/warranty-management-software) · [ReverseLogix warranty management](https://www.reverselogix.com/product/warranty-management/) · [NeuroWarranty: best warranty software 2026](https://www.neurowarranty.com/blog/best-warranty-management-software) · [East dealer warranty claim instructions](https://eastmfg.com/wp-content/uploads/2023/04/East-Dealer-Warranty-Claim-Instructions.pdf) · [ServiceNow dealer portal](https://www.servicenow.com/docs/r/manufacturing/mco-use-dealer-portal.html) · [Claimlane: Rocky Mountain dealer claims + ERP](https://www.claimlane.com/resources/case-studies/rocky-mountain-dealer-warranty-claims)
