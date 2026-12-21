# Warranty App — Phase 1 Spec

_Written 2026-10-02 from [[Warranty App — Requirements Consolidation (2026-09)]], [[Warranty App — Market Research & Build Blueprint (2026-10)]], Drake's two stakeholder sketches (`_Attachments/2026-10-02 Drake warranty stakeholder sketch.jpg`, `…sketch v2.jpg`), the supplier sheet (`Suppliers with Warranty Policy 06.30.2026.xlsx`), the warranty documents (`MTM Trailers Seven Year Limited Warranty.docx`, `Four Degree Trailer Warranty.docx`, `4D-Warranty-nov2025.pdf`, all in this folder) and Allie's planning answers. **Nothing is built yet.** This is the document to walk Drake through._

---

## 1. Scope

**In Phase 1**
- Internal warranty desk for MTM **and 4D** claims, used in the app by Drake, Steve S., James and the 4D approvers; read-only for Engineering, MRP, Production, Accounting.
- One public page: the **customer claim-start form** (English/Spanish toggle), linked from the website and textable by Drake.
- Status pipeline with approval routing by claim type and brand.
- Drake's **triage checklist** on every claim, feeding Nick's four buckets.
- **Vendor module**: profiles, vendor claims, pushback evidence packet, scorecard.
- **Acumatica hand-off packets** (copy-ready; no API).
- **Time tracking** per claim.
- Reliable automations: receipts, aging nudges, vendor chasers, a weekly digest to **MRP and Engineering**.
- Loaner fleet moved over from the Uptime Club app.

**Not in Phase 1** (designed for, not built)
- Logins for customers, dealers or outside service shops; the shop quote/qualification/invoice portal from Drake's sketch.
- Acumatica API (read or write). HubSpot anything. Custom domain. Status page for customers. Backfill of paper claims. Chargebacks/appeals. SMS.

---

## 2. Users and roles

| Role | People | Can do |
|---|---|---|
| **Warranty owner** | Drake | Everything: create/edit claims, triage, approve **parts** claims, vendor claims, settings, exports |
| **Service approver** | Steve Swearingen | Approve/deny **service** claims, edit repair details, log shop work, see everything |
| **Senior approver** | James Hunt | Approve/deny **parts and service**, override coverage %, see everything |
| **4D approvers** | Jill Matuszyk, Brad Lain, Jim Streitmatter (4D lead engineer), Carl Puetz | Approve/deny claims where brand = 4D; read all 4D claims |
| **Mod shop (service dept)** | Steve's techs | On claims in repair: add "work performed" notes, hours, photos. No approvals. (Optional in Phase 1; Steve can do this for them to start) |
| **Engineering** | Nick Ballard, Joel Stahl, Jim | Read all; edit bucket/root-cause notes; export; weekly digest |
| **MRP / Supply chain** | Larry Gajeski + team | Read all; edit vendor profiles and vendor claim outcomes; vendor scorecard; weekly digest |
| **Production** | TBD | Read all; export |
| **Accounting** | Steve Witte | Read all; sees Acumatica doc numbers and dollar totals per claim |
| **Admin** | Allie | Everything + user/role list + feedback inbox |

Routing rule: `claim_type = Part order` → Drake's queue; `claim_type = Service job` → Steve's queue; James sees both; `brand = 4D` → 4D approver queue regardless of type. A claim cannot enter an approver queue until the triage checklist is complete.

---

## 3. Screens

**Shared shell**: left nav, brand switch (MTM / 4D / All), global VIN search, feedback button, build number.

1. **My Queue** (home for approvers): cards waiting on *me*, oldest first, age color (green <1 business day, amber 1–2, red >2). One tap to open.
2. **Board / List** (all claims): columns = pipeline stages (§5); filters: brand, type, bucket, vendor, date range, "needs part return", "vendor claim open". Same Board/List + date-range UX as the Club app today.
3. **Claim detail** (one page, sections): Unit & coverage · Customer's story (form answers + media) · Triage checklist · Decision (type, coverage %, denial reason) · Lines (parts/labor/sublet with claimed vs approved) · Repair (Mod shop work performed) · Vendor claim(s) · Part return · Loaner · Acumatica packet + doc numbers · Time log · History (public + internal notes).
4. **New claim (staff)**: Drake's live-on-the-phone entry; same questions as the customer form plus VIN lookup; saves as Draft in 30 seconds, finish later.
5. **Units**: VIN registry (MTM + 4D), owner, dealer, in-service date, coverage summary, **build record link** (Drive URL or "file room, box …"), claim history per unit.
6. **Vendors**: profile list + scorecard; vendor detail = terms, required evidence, contacts, portal/form link, escalation ladder, open vendor claims, outcomes history.
7. **Reports**: buckets by month (Engineering), parts with repeat claims, vendor scorecard (MRP), cycle time + approval rate, time log by category/vendor, cost per claim; CSV export of any table.
8. **Settings**: policy placeholders (§13), stage names, labor-op list, denial reasons, routine items, digest recipients, user roles.
9. **Public: `/claim`** customer form (§4) and `/claim/thanks` with the claim number.

---

## 4. Customer claim-start form (`/claim`, EN/ES toggle)

No login. Mobile-first. Spanish toggle at the top switches every label, helper text and button; answers are stored as given. Writes a Draft claim with `source = Customer form`.

| # | Question (EN) | Field | Required |
|---|---|---|---|
| 1 | Which trailer is this? | Brand (MTM / 4D), VIN (last 8 accepted), model if known | VIN or model |
| 2 | How do we reach you? | Name, company, phone, email, preferred contact (call / text / email) | Name + phone |
| 3 | Who sold it to you? | Dealer or MTM direct, original owner? (yes / no / not sure) | No |
| 4 | What happened? | Free text | Yes |
| 5 | When did you first notice it? | Date | Yes |
| 6 | What and where were you hauling? | Material, approximate load, site/road type | Yes |
| 7 | Did this happen during normal operation? | Yes / No + explain | Yes |
| 8 | Who was operating it? | Experienced with this trailer? (yes / no) | Yes |
| 9 | What is the normal routine for this unit? | Loads per day, typical material, yard vs highway | No |
| 10 | Photos and video | Up to 10 files; prompts: close-up, step-back view, VIN plate, the failed part | At least 1 photo |
| 11 | Where is the trailer now? | City/state, site/building, is it drivable? | Yes |
| 12 | Maintenance (aluminum MTM only) | Have you followed the Aluminum Trailer Maintenance Guide? Upload logs or liner receipts if you have them | No |
| 13 | Suspected parts (4D only) | Part number / description / qty if known from the owner's manual | No |

Questions 4–9 and 11 are the written description, circumstances, load and persons-involved items that the MTM aluminum warranty and the 4D owner's manual already require in a claim, so the form doubles as the "complete written report." The receipt email states the 10-day submission window and that no repair may start before approval.

On submit: claim number issued (format `W-26-0001`, 4D prefix `W4-`), confirmation screen, email receipt to the customer (EN or ES per toggle), email + app notification to Drake. Turnstile check and rate limit on the endpoint (§12).

---

## 5. Pipeline and triage

**Stages (board columns):** New → Triage → Pending Approval → Approved / Partial / Denied → In Repair or Parts Ordered → Awaiting Part Return → Vendor Claim Open → Closed. Side flag: **Need Info** (pauses the 2-business-day clock; auto-emails the customer what's missing). Need Info is a flag, not a column, so cards keep their place.

**Triage checklist** (Drake's sketch v2; must be complete before Pending Approval):

| Check | If yes → |
|---|---|
| Original owner? (no → transfer registered within 30 days?) | No/unregistered → denial reason *Not registered / transfer* |
| Has the trailer been wrecked? | Denial *Accident damage* |
| Damage due to lack of maintenance? | Denial *Maintenance not performed*; bucket *Customer misuse* |
| Operator error? | Denial *Operator error*; bucket *Customer misuse* |
| Misuse? | Denial *Misuse/abuse*; bucket *Customer misuse* |
| Operated outside limits (overload, payload)? | Denial *Overload*; bucket *Customer misuse* |
| Build record located? (Drive link / file room) | Stores link on the unit |
| Causal component is a supplier part? | Bucket *Vendor part*; auto-creates a vendor claim stub |
| Design-related? / Build-quality related? | Bucket *Engineering* / *Build quality* |

Bucket (Engineering / Build quality / Vendor part / Customer misuse) is required at approval. Decision = Approved / Partial (with coverage % and reason) / Denied (with reason code). Approver, timestamp and note go to History.

---

## 6. Data tables (Phase 1)

Built from the Blueprint §4, trimmed:

- **users** — email, name, role, brands allowed, active. (Access provides identity; this table provides role.)
- **units** — brand, vin, model, material, model_year, in_service_date (= date of delivery, the warranty clock), selling_dealer, owner name/phone/email, acumatica_customer_id, payload_rating, **build_record_url / build_record_note**, **warranty_ack_signed (bool) + signed PDF in R2** (the per-trailer signed warranty page with VIN/model/signature), **maintenance_guide_ack** (aluminum), uptime_member, notes.
- **coverage_templates** — brand, model-year range, term years, parts % by year, labor covered (bool). **MTM 2027+ (steel and aluminum, from the signed Seven-Year Limited Warranty):** 7 yrs from date of delivery, parts proration **100 / 100 / 100 / 90 / 60 / 40 / 20**, **labor, freight and downtime not covered**, paint 12 months, alignment must be reported within 30 days of delivery, defective parts returned to the factory freight-prepaid within 10 days. **MTM 2026 and earlier:** 5-yr template (terms to confirm from the old document). **4D:** parts **and** the labor to repair/replace the defective component, no freight, term **2 years** (confirmed 2026-10-02; the Nov 2025 owner's-manual PDF still says 1 year and should be updated), transferability **TBD**. Unit coverage is computed from in-service date, not stored.
- **claims** — claim_no, brand, unit_id, source, claim_type, stage, need_info (bool), form answers (what happened, hauling, normal op, operator, routine, noticed_on, location, drivable), triage fields (§5), bucket, decision, coverage_pct, denial_reason, approver, approved_at, assigned_to, totals (claimed, approved), acumatica_doc_type, acumatica_doc_nbr, loaner fields (from Club app), created_by, timestamps.
- **claim_lines** — claim_id, line_type (PART / LABOR / SUBLET / FREIGHT / MISC), part_no, description, qty, hours, claimed_amount, approved_amount, is_causal, replacement_vs_reimburse, return_required.
- **shop_work** — claim_id, user, date, hours, work_performed, photos. (Mod shop.)
- **part_returns** — claim_line_id, disposition (scrap / hold / return to MTM / return to vendor / photo in lieu), due_by, shipped_at, received_at, status.
- **vendors** — seeded from the supplier sheet (§8): name, component, contact, email, phone, warranty_terms, required_evidence (checklist), claim_method (email / portal / form) + link, escalation (rep → warranty contact → Larry), process_status, notes.
- **vendor_claims** — claim_id, vendor_id, vendor_ref, amount_requested, amount_accepted, status (Open → Submitted → Answered → Accepted / Partial / Rejected → Settled / Written off), submitted_at, response_due, proof_of_purchase_note / link, dispute_log (entries with date + note), evidence_packet_r2_key.
- **attachments** — claim_id, kind (close-up / step-back / VIN plate / failed part / video / invoice / proof of purchase / other), r2_key, uploaded_by (or "customer"), uploaded_at.
- **time_log** — claim_id (nullable for general), user, date, minutes, category (customer call / vendor dispute / shop coordination / shipping / reporting / admin), note.
- **claim_history** — claim_id, at, user, event, from/to, note, internal (bool).
- **loaners** — moved as-is from the Club app.
- **lookups** — denial_reasons, labor_ops (seeded from Hendrickson/SAF/Grote + MTM), routine_items, settings.

---

## 7. Acumatica hand-off (no API)

On Approved / Partial the claim shows a **packet card** for whoever keys it:
- **Parts (Drake keys):** customer ID + name, brand, claim number (for the description line), part number / description / qty per line, replacement vs reimburse, ship-to. "Copy packet" button copies a tab-separated block.
- **Service (Steve keys):** customer, VIN, claim number, WR order type, summary of work approved, approved hours, parts list.
After keying, the user pastes the Acumatica document number into `acumatica_doc_nbr`; the claim shows it on the card and in Accounting's report. **4D uses the same WR order type** (confirmed), so one packet format.

Phase 2 hook: an Acumatica generic inquiry exposed via OData fills `units` automatically; nothing in Phase 1 depends on it.

---

## 8. Vendor module

**Seed list** (from `Suppliers with Warranty Policy 06.30.2026.xlsx`): Hyva (hydraulic cylinder), AXN (axles), Watson & Chalin (single-point suspensions), Vanguard (Meritor axles), Custom Hoist (hydraulic cylinder), Peterson (lighting/wiring), Ridewell (suspensions), Jost (landing gear). **All vendor information lives in the app** (Drake's ask): component supplied, contact name, email, phone, backup contact, warranty contact if different, address for part returns, account/customer number with that vendor, terms, filing method and link. The spreadsheet is the one-time seed; after launch the app is the source of truth and Drake/Larry edit it there.

**Gaps to fill before launch:** no tarp supplier (Roll-Rite / Aero / Johnny's named in meetings), no ABS/brake valve supplier, no hub/wheel-end, no gate hardware/latches, no paint. Hyva has no phone on the sheet.

**Per-vendor profile fields Drake maintains:** stated warranty term, what evidence they demand before they will look (photos, serial, failed part back, install date), how to file (email address / portal URL / PDF form), their stated response time, escalation ladder, "what has worked" notes, and the running scorecard (claims filed, accepted, $ requested vs recovered, avg days to answer).

**Pushback flow:** vendor claim stub is auto-created when triage marks the causal part as a supplier part → Drake adds amount requested + proof-of-purchase note → **"Build evidence packet"** assembles a PDF (claim number, VIN, in-service date, failure story, photos, part/serial, proof of purchase) stored in R2 and attached to a pre-addressed email draft → status Submitted with `response_due` = today + vendor's stated days (default 15) → chaser automation (§10) → outcome recorded with $ accepted → anything rejected lands in the dispute log with Larry's name on the next step.

---

## 9. Time tracking

- On every claim: **Log time** button with presets 5 / 15 / 30 / 60 min, a category, optional note. Two taps.
- Derived automatically: days in each stage, days a vendor claim has been open, number of vendor touches.
- Reports: minutes by category per week; hours per vendor; hours per claim; "warranty hours this month" headline. This is the number that makes the case for a warranty hire.

---

## 10. Automations (all on Cloudflare cron + transactional email, each with a health check)

| When | What | To |
|---|---|---|
| Customer form submitted | Receipt with claim number (EN/ES) · new-claim alert | Customer · Drake |
| Claim flagged Need Info | Email listing exactly what's missing, reply-to Drake | Customer |
| Claim enters Pending Approval | "Waiting on you" alert | The routed approver |
| Decision recorded | Outcome email with next steps (parts shipping / schedule service / denied with reason) | Customer |
| Pending > 1 business day | Nudge | Approver + Drake |
| Pending > 2 business days | Red flag on board + email | Approver, Drake, James |
| Vendor claim past `response_due` | Pre-written chaser draft; repeat every 5 business days; after 3, flag for Larry | Drake (and Larry on 3rd) |
| Part return past `due_by` | Reminder | Customer/dealer, Drake |
| Daily 7:00 am | "Your board today": counts by stage, red items, vendor chasers due | Drake |
| **Weekly Monday 7:00 am** | **Digest (below)** | **MRP (Larry + team) · Engineering (Nick, Joel, Jim)** |

**Weekly digest, fixed format, fits one phone screen, nothing else added:**
1. New claims this week: count, split by bucket (Engineering / Build quality / Vendor part / Customer misuse).
2. Top 3 failing parts or components this month, with claim counts.
3. Open vendor claims past due: vendor, days late, $ outstanding (MRP version leads with this block; Engineering version leads with block 2).
4. One line: what changed since last week.
No charts, no KPIs, no links beyond "open the app." MJ is **not** a recipient.

---

## 11. Migration from the Uptime Club app

- Export `claims`, `loaners`, `vendor_contacts`, `trailers` from the live D1 via the Cloudflare dashboard (wrangler on Allie's Mac is not logged in).
- Load `loaners` as-is; `vendor_contacts` merge into `vendors`; `trailers` become `units` with `uptime_member = Member`; existing open claims come over as headers with stage mapped (New→New, Reviewing→Triage, Awaiting Parts / In Repair→In Repair, Completed→Closed). No paper backfill.
- Then remove Claims / Vendors / Loaners from the Club app; its dashboard reads member claims from the warranty app's API filtered on `uptime_member`.

---

## 12. Login and security

**Decided 2026-10-02: whichever option needs no IT involvement.** Build order: try **A** first (best daily experience); if creating the Google sign-in client from Allie's account is blocked by Workspace policy, ship **B** without waiting on anyone. Both give true two-factor with no Workspace admin work.

**A. Cloudflare Access + Google sign-in + app-level authenticator code (recommended).** Access allowlists named emails; users sign in with their existing Google account; the app then asks for a 6-digit code from an authenticator app (Google Authenticator / Authy) that each user enrolls once. That is true two-factor with **no Workspace admin involvement**: factor 1 is the Google account, factor 2 is the app's own code. Setup needs a Google OAuth client, which Allie can create from her own mtmbuilt.com Google account; if Workspace policy blocks that, fall back to B.

**B. Cloudflare Access with emailed one-time code + app-level authenticator code.** Zero Google configuration. Users get a code by email on each new session, then the authenticator code. Slightly more friction per login; same security.

**C. App-managed username/password + authenticator code.** Fully self-contained but means building and maintaining password reset, lockout and hashing. Not recommended when A or B exist.

Any option still needs **Access in front of the app**, which is what blocks the open internet before the login screen ever renders.

**Hardening (applies to all options)**
- Access policy = **allowlist of named emails**, never the whole domain; session **8 hours**; Access logs kept.
- **Worker verifies the Access JWT** (`Cf-Access-Jwt-Assertion`) on every request and looks up the role from `users` by the verified email. Access misconfiguration therefore cannot expose data.
- Authenticator enrollment is required on first login; recovery codes issued once; Allie can reset a user's enrollment.
- Public `/claim` form: **write-only** endpoint, **Turnstile** challenge, rate limit per IP, upload caps (10 files, 25 MB each, images/video only, content-type sniffed), filenames rewritten, R2 objects private and served only through authenticated routes.
- Audit log of every login and every change (claim_history). Exports logged.
- Cloudflare WAF managed rules on; security headers (CSP, no-sniff, frame-deny); `noindex` everywhere; secrets only in bindings; no shared password anywhere.
- Quarterly allowlist review; off-boarding = remove from Access + `users`.

**Email sending without IT:** mtmbuilt.com DNS appears to live in MJ's Cloudflare account (the same one hosting mtmuptimeclub.com). If Allie has DNS edit rights there, the SPF/DKIM records for a `warranty@mtmbuilt.com` sender can be added without Daniel K. Confirm by opening the DNS tab for mtmbuilt.com in that account.

---

## 13. Policy placeholders in Settings (decisions owed by Drake / Steve S. / James)

1. Pre-authorization: **4D requires approval before any repair** (owner's manual §1.4) and the customer may propose a self-repair with parts, hours and hourly rate for 4D to accept or counter. MTM documents don't state a pre-auth rule; the MTM default should match 4D. Confirm.
2. Labor: **MTM standard warranty covers parts only** (no labor, freight, downtime). Any labor MTM pays is goodwill and should be flagged as such on the line. **4D covers labor to repair/replace** at a pre-approved rate. Outside-shop rate cap for 4D self-repairs still needed.
3. Failed-part return: **documents say 10 days, freight prepaid by the customer** (steel: from discovery; aluminum: from claim approval). Retention period after approval not stated.
4. Routine items that skip approval (and $ cap).
5. ~~Year 4–7 proration~~ **Resolved: 90 / 60 / 40 / 20.** ~~4D term~~ **Resolved: 2 years.**
6. Default vendor response days (proposed 15).
7. **Claim submission deadline: 10 days from discovery** (aluminum document, explicit). Enforce as a warning, not a block, in the app.
8. **Transferability — decided 2026-10-02: MTM end dumps ARE transferable** (with the 30-day registration gate from the 06-23 decision). The MTM warranty documents still say "made solely to the first purchaser" and need that line revised. **4D transferability TBD.** The app models `transferable` per coverage template, so 4D can flip later.

The app ships with editable defaults so none of these block the build.

---

## 14. Prerequisites before the build starts

- [ ] **R2 enabled** on the MTM Cloudflare account — confirmed NOT set up as of 2026-10-02; needs a payment method on the account (MJ expected to approve). Cost at this scale is cents per month (10 GB free, then $0.015/GB-month, no egress fees). Until it's on, the app ships with uploads gracefully disabled exactly like the Club app, so it does not block the build, only the photo feature.
- [ ] Login: §12 A, falling back to B. Access application set up by Allie. No IT.
- [ ] Sending email: `warranty@mtmbuilt.com` sender with SPF/DKIM on an email API (Resend or Postmark). DNS via MJ's Cloudflare account if Allie has access, else Daniel K. Cloudflare Email Routing is receive-only.
- [ ] Turnstile site key (Allie, Cloudflare dashboard).
- [ ] Vendor list gaps filled (tarps, ABS, hubs, latches, paint) with Larry.
- [ ] Spanish translations of the form reviewed by a native speaker on the team.
- [ ] Phase 1 allowlist to confirm: Drake, Steve S., James, Jill, Brad, Jim Streitmatter, Carl, Nick, Joel, Larry + team, Steve W., Allie (Mod shop techs later; Steve covers them for now).
- [ ] Hosting: new Pages project `mtm-warranty` + D1 `mtm-warranty` + R2 `mtm-warranty-uploads` in the MTM account, pages.dev URL to start.

---

## 15. Open items

- Production role: who, and do they need anything beyond read + export?
- ~~Mod shop techs in Phase 1?~~ **Resolved: only Steve needs access for now; he logs shop work.**
- Does the Club app keep any claims UI, or only the member-claims KPI?
- ~~4D term~~ Resolved: 2 years. Update the Nov 2025 4D owner's-manual PDF (still says 1 year).
- MTM 2026-and-earlier 5-year document: need a copy to build that template.
- ~~First-purchaser clause~~ Resolved: end dumps transferable; MTM warranty documents need the "first purchaser" sentence revised. 4D transferability still TBD.
- 4D claims currently route to quotes@mtmbuilt.com and the main line; the form link should replace that in the owner's manual.
