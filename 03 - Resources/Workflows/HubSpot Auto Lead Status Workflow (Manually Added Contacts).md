---
type: workflow
status: active
created: 2026-12-18
last_confirmed: 2026-10-21
tags: [hubspot, workflow, lead-status, sales]
---

# HubSpot Auto Lead Status Workflow (Manually Added Contacts)

**Purpose:** Sets Lead Status to Connected | Qualified on contacts that reps add by hand. Reps were not setting Lead Status on those contacts.

## IDs

| Piece | Value |
|---|---|
| Workflow ID | 1906548107 |
| Portal | 44009009 (MTM Trailer Mfg) |
| Not this portal | 49561352 (UAT dev portal) |
| Turned on | 2026-10-21 |
| Existing contacts enrolled at turn-on | 44 |

- Workflow name: "Auto Lead Status – Manually Added Contacts → Connected | Qualified"

## How it works

### Trigger (filter criteria)

- Record source is any of CRM UI, Mobile iOS, Mobile Android.
- Lead status is unknown.
- Email does not contain "financ" or "mtmbuilt.com". Blank emails are included.
- Create date is after 12/31/2024.

### Actions

- 30-minute delay.
- Branch: if Lead status is still unknown, set `hs_lead_status` = CONNECTED (label "Connected | Qualified").
- Re-enrollment is off.

## Decisions (Allie)

- Overwrite blank Lead Status only.
- Exclude lenders by email domain.
- Exclude employees.
- Backfill 2025 and 2026 only.

## Known limits

- The lender exclusion works on email only.
- Lenders with no email, or with a domain that does not contain "financ", slip through.
- Extend the exclusion list if Allie names more lenders.
