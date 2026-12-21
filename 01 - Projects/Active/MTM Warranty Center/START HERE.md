# Warranty App — START HERE

_Resume brief, written 2026-10-02. Planning is complete; nothing is built. First build planned for the week of 2026-10-05 so Drake can play with it and we can assess immediate improvements._


> **Update 2026-11-06:** Allie reopened the build with two changes — HubSpot sync is now IN (the Oct 2 "no HubSpot" decision is superseded) and Acumatica should go through Drake's own login where possible. Read **[[Warranty App — Proposal v2 (2026-11-06) — HubSpot + Acumatica]]** first; it lists the decisions still needed before anything is built. R2 was approved by MJ on 2026-10-06.


> **Built 2026-11-06 — v1 is done and tested locally, awaiting Allie's Cloudflare deploy.** Read **[[MTM Warranty Center — Build Debrief]]** for what it is and what's still open; source `~/Desktop/mtm-warranty-center/` (DEPLOY.md inside).

## Read in this order
1. **[[Warranty App — Phase 1 Spec (2026-10)]]** — the build document. Everything decided is in here.
2. [[Warranty App — Requirements Consolidation (2026-09)]] — why, who, Drake's two sketches (§7), Allie's answers.
3. [[Warranty App — Market Research & Build Blueprint (2026-10)]] — what other warranty systems do and the full data model we trimmed Phase 1 from.

## Source files in this folder
- `Suppliers with Warranty Policy 06.30.2026.xlsx` — 8 vendors + contacts (one-time seed; the app becomes the source of truth).
- `MTM Trailers Seven Year Limited Warranty.docx` — 2027 steel + aluminum versions. Proration 100/100/100/90/60/40/20, parts only, 10-day part return, claim within 10 days.
- `Four Degree Trailer Warranty.docx` (2 years, current) and `4D-Warranty-nov2025.pdf` (says 1 year, outdated; has the 4D claim procedure).
- Sketches: `_Attachments/2026-10-02 Drake warranty stakeholder sketch.jpg` and `…sketch v2.jpg`.

## Decisions locked
MTM + 4D in one app · approvers Drake (parts) / Steve S. (service) / James (both) / 4D: Jill, Brad, Jim Streitmatter, Carl · only Steve needs Mod-shop access for now · internal app + one public no-login customer form (EN/ES toggle) · Acumatica by copy-ready packet, no API · **no HubSpot** · no escalation person · no backfill · pages.dev URL first · weekly digest to **MRP + Engineering only, never MJ**, 4 fixed blocks · all vendor info in the app · time tracking per claim · login = no-IT option (Access + Google + app authenticator code; fallback email OTP + app code) · MTM end dumps transferable · 4D = 2 years, transferability TBD.

## Open items
- [ ] R2 billing on the MTM Cloudflare account (not set up; MJ expected to approve). App ships with uploads disabled until then.
- [ ] 5-year warranty document for 2026-and-earlier trailers (needed for that coverage template).
- [ ] Phase 1 allowlist of emails.
- [ ] Settings defaults: MTM pre-auth rule, outside-shop rate cap for 4D self-repairs, part retention days, routine-items list.
- [ ] Vendor list gaps: tarps, ABS, hubs, latches, paint (Larry).
- [ ] Paperwork fixes outside the app: 4D owner's manual still says 1 year; MTM documents still say "first purchaser only."

## First build = Phase 1 Spec, in this order
Units + coverage templates → claims + triage checklist + pipeline → customer form (EN/ES) → vendor module + evidence packet → Acumatica packets → time log → automations + digest → login/Access → migrate loaners/vendors/open claims from the Club app.
