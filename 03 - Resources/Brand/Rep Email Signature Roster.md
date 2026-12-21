---
type: reference
status: active
created: 2026-12-18
last_confirmed: 2026-11-30
tags: [email, sales-reps, signatures, callrail, hubspot]
---

# Rep Email Signature Roster

**Purpose:** Signature-card details for per-rep versions of MTM Trailers emails. The card carries the rep's name, title, phone and a circular headshot.

## Roster

Details confirmed as of 2026-08. Eduardo's number rule was set 2026-11-30.

| Rep | Title | Phone for emails | CallRail number name | Headshot URL (hubfs) |
|---|---|---|---|---|
| Bryan Byers | General Sales Manager | 815-339-8832 | Bryan Byers - Marketing | `https://crm.mtmtrailers.com/hubfs/Bryan.png` |
| Eduardo Benitez | Regional Sales Manager | 773-453-5130 | MTM Chicago Area (& Offline) | `https://crm.mtmtrailers.com/hubfs/Eduardo.png` |
| Bob Nason | Regional Sales Manager | 617-533-0725 | MTM East Coast - Paid | `https://crm.mtmtrailers.com/hubfs/Bob%20Nason%20-%20Transparent%20Background.png` |
| Carl Puetz | Regional Sales Manager | 309-388-3559 | Carl - Marketing | `https://crm.mtmtrailers.com/hubfs/Untitled%20design-1.png` |
| Brian Anderson | Sales Director | 309-883-6510 | None. Only rep without a CallRail number. | `https://crm.mtmtrailers.com/hubfs/Untitled%20design%20(23).png` |
| Ken Mecum | Inside Sales, Used & Rentals | 773-232-8902 | CallRail tracking number. His line for BOTH Used and Rentals. | `https://crm.mtmtrailers.com/hubfs/2-Aug-25-2025-06-17-36-3381-PM.png` |

## Phone number rules

- Rep emails ALWAYS use each rep's CallRail tracking number (Allie, 2026-11-30).
- Reps have two kinds of number: a direct work line and CallRail tracking numbers. Marketing always uses the CallRail numbers, so calls can be tracked. A rep can have more than one CallRail number.

### CallRail numbers by name (from the CallRail call log export, checked 2026-12-18)

| CallRail number name | Number | Used for |
|---|---|---|
| Bryan Byers - Marketing | 815-339-8832 | Bryan Byers |
| Carl - Marketing | 309-388-3559 | Carl Puetz |
| Eduardo - Marketing | 309-247-7743 | Eduardo Benitez (not used in his emails) |
| MTM Chicago Area (& Offline) | 773-453-5130 | Eduardo Benitez emails |
| MTM East Coast - Paid | 617-533-0725 | Bob Nason emails |
| MTM Northeast General | 617-870-6654 | Bob Nason's whitelisted Meta page copy |
| MTM East Coast TruckPaper | 617-855-6724 | TruckPaper listings |
| MTM - Rentals & Used | 773-232-8902 | Ken Mecum, used and rentals |

- All reps except Brian Anderson have a CallRail tracking number.
- Eduardo: ALWAYS use 773-453-5130, because most of his customers are Chicago-based (Allie, 2026-11-30).
- Eduardo: do NOT use his "Eduardo - Marketing" number, 309-247-7743.
- Bob: use 617-533-0725 in emails, NOT his direct line 860.428.0385.
- Bob has no "Bob - Marketing" number.
- Verify numbers against the CallRail call-log export, Number Name column: `~/Desktop/CallRail Transcripts/_CallRail call log*.csv`.
- The `tel:` link must match the displayed number.

## From address

- From name and reply-to are the rep's own address.

| Rep | Address |
|---|---|
| Bryan Byers | bryan@mtmbuilt.com |
| Eduardo Benitez | eduardo@mtmbuilt.com |
| Carl Puetz | carl@mtmbuilt.com |
| Bob Nason | bob@mtmbuilt.com |
| Brian Anderson | brian.a@mtmbuilt.com |

## Promo rules

- No "Let's Pull Together" sign-off on promo rep emails.
- New-trailer promo reps: Bryan, Eduardo, Carl, Bob, Brian Anderson.
- Ken is excluded from new-trailer promos. He covers used and rentals.

## Build notes

- A rep version is the unassigned build in first-person voice, with this signature card in place of the generic contact line.
- Email builds live in the vault Code folder (source of truth). Build log: `02 - Areas/Paid Media/Campaigns/Email/Code/README.md`.

## Gotchas

- Headshot filenames are NOT uniform. Bryan and Eduardo are clean `Firstname.png`. Bob and Carl have arbitrary names.
- Confirm the exact headshot URL per rep. URLs with spaces use `%20`.
- Past bug: the live Bryan Uptime Club email displayed 815-339-8832 but its `tel:` link pointed to Eduardo's 773-453-5130. Fixed in the leasing builds.
