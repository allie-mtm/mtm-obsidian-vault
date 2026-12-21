---
type: reference
status: resolved
tags: [security, phishing, incident, hubspot, gmail, email, runbook]
date: 2026-09-17
---

# Phishing Incident — Bryan's Account Compromise & Recipient Notification

**Date of incident:** 2026-09-17
**Status:** Handled / closed

## What happened

Bryan's Google Workspace account (`bryan@mtmbuilt.com`) was compromised. The attacker sent a single phishing blast to **881 unique recipients** pulled from his contacts.

| Detail | Value |
|---|---|
| Subject | `RFPSSQ - 4 - Open Document to Review` |
| Sent | 2026-09-17 15:04:54 UTC |
| Sending IP | 174.183.203.206 |
| Unique recipients | 881 |
| Delivery outcome | **881 delivered — zero bounces** |

Source file: `MaliciousEmailList.xlsx` (Google Workspace Email Log Search export). Sheet 1 = deduped recipient emails; Sheet 2 = the raw 3,583-row delivery log with per-recipient event status.

## The problem we had to solve

Everyone who received the phish needed a notification **fast**. Two constraints collided:

1. **Google caps mass sends** at 500 external recipients / 24 hrs — 881 wouldn't go in one pass.
2. **We didn't want to bulk-import 881 unknown addresses into HubSpot.** Not all were contacts, and importing raw would create net-new records and raise marketing-contact/subscription problems.

**Plan:** split the list. Send to everyone reachable via HubSpot; IT sends the remainder through Google.

## How the list was split

Every one of the 881 was checked against HubSpot via the API (batched `IN` filters on `email`), pulling `hs_marketable_status` and `hs_email_optout` alongside.

| Bucket | Count |
|---|---|
| Total recipients in file | 881 |
| Non-human (HubSpot BCC address, googlegroups unsubscribe) — dropped | 2 |
| MTM internal (@mtmtrailers.com) | 5 |
| **Real outside people** | **874** |
| → In HubSpot **and** marketing-eligible | **755** |
| → In HubSpot but opted-out / non-marketing | 62 |
| → Not in HubSpot at all | 57 |

**Final deliverables (on Desktop):**

- `PHISH-NOTICE_1_HubSpot-send.csv` — **755**, all confirmed existing contacts, all marketing-eligible
- `PHISH-NOTICE_2_Bryan-Gmail-send.csv` — **125** for IT to send via Google
  - 57 not in HubSpot
  - 62 HubSpot-suppressed
  - 5 internal @mtmtrailers.com
  - 1 known hard bounce (Ed Lyons, `ed@flagrade.com`)

125 fit comfortably in a single 500/day Google batch — no staggering needed.

Final send went from a **donotreply** address on both sides, not from Bryan's account.

---

## Lessons / gotchas worth keeping

### 1. "Is a HubSpot contact" ≠ "can be emailed from HubSpot"
This is the big one. 817 of the 881 were in HubSpot, but only 755 could actually receive a marketing send. HubSpot **silently suppresses**:
- contacts flagged **non-marketing** (`hs_marketable_status = false`)
- contacts **opted out** (`hs_email_optout = true`)
- contacts on the **suppression list** — prior hard bounces and spam complaints (a *separate* list, not visible in those two properties)

If you only check "does this email exist as a contact," 62+ people silently get nothing. For a security notice that's a real miss. An unsubscribe from marketing does **not** mean someone shouldn't be told their address received a phish from our domain.

### 2. The hard-bounce set needs a second pass
Hard bounces aren't exposed by the two properties above. Either sweep for them up front, or — simpler — **after the HubSpot send, pull the send report's bounced / not-sent rows and hand those to IT as a small second batch.**

### 3. Importing a list into HubSpot — where the option actually lives
There is **no import option inside the Lists tool.** The path is:

`Contacts → Import → Start an import → File from computer → One file → One object → Contacts → upload`

The "create a list from these contacts" option appears on the **import overview page after the import completes** — not on the review step before it.

To get back to a past import later: **https://app.hubspot.com/import/44009009**
(or Contacts → Contacts → "Imports" link at top right of the table)

⚠️ On this incident, creating a list from the import overview first reported **1,470 contacts** for a 755-row file. Cause never pinned down; the list was discarded and built another way. **Always sanity-check the member count against your source file before using an import-generated list.**

Because all 755 already existed as contacts, importing created **zero** new records and cost nothing in marketing contacts. That's the entire payoff of pre-checking instead of dumping the raw 881 in.

### 4. The phish is now logged inside HubSpot
`44009009@bcc.hubspot.com` was on the recipient list — MTM's own HubSpot BCC address. That means the phishing email was **logged to contact timelines** and appears as a legitimate-looking email from Bryan. Reps browsing records will see it. Decide whether to leave it as a record or clean it up.

### 5. Sender choice
We sent from a **donotreply** address. The alternative — sending from Bryan's own address — is a stronger authenticity signal to recipients (they saw the phish come from there), but only once the account is genuinely secured.

---

## Runbook — if this happens again

1. **Secure the account first.** Password reset, revoke all sessions, confirm 2FA, and **check Gmail → Settings → Filters and Forwarding for rules the attacker added.** Attackers routinely leave an auto-forward behind. A "we're secure now" notice while mail is still being siphoned is worse than nothing.
2. **Export the recipient list** from Google Workspace Admin → Reporting → Email Log Search. Dedupe recipients; keep the event log to confirm what actually delivered.
3. **Strip non-humans and internal staff** — BCC-to-CRM addresses, group/unsubscribe addresses, own-domain staff. Staff get told directly, not via a form notice.
4. **Check every remaining address against HubSpot**, pulling `hs_marketable_status` and `hs_email_optout`. Three buckets: sendable via HubSpot / in HubSpot but suppressed / not in HubSpot.
5. **Send the sendable set via HubSpot**; hand suppressed + not-in-CRM to IT for Google, respecting the 500/24hr cap.
6. **Backfill after the send** — bounced and not-sent rows from the HubSpot send report go to IT.
7. **Do not bulk-import the raw list** into HubSpot. Pre-check first so the import creates zero new records.

## Reference

- HubSpot portal ID: `44009009`
- Working files: `~/Desktop/PHISH-NOTICE_1_HubSpot-send.csv`, `~/Desktop/PHISH-NOTICE_2_Bryan-Gmail-send.csv`
- Source export: `~/Downloads/MaliciousEmailList.xlsx`
