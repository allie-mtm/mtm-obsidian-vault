---
type: system
area: Sales / HubSpot
updated: 2026-12-08
status: applied
tags: [hubspot, sql, lead-status, audit]
---

# HubSpot — Missed SQL Audit (2026 Leads)

**What it is:** a check for contacts that sales actually talked to but whose Lead Status was never set to **Connected | Qualified** (MTM's SQL definition, the same one the Paid Media Tracker uses).

**Review sheet:** [HubSpot Missed-Connected Review](https://docs.google.com/spreadsheets/d/1BXBPIzwYLSASNRDk8SsAbYGeUDuGvUawWy2FhzZKcsI/edit). The flow is unchanged: Allie ticks Approve, tells Claude "apply", and Claude updates only the ticked rows and logs them on the Change Log tab.

## Runs

| Date | Scope | Result |
|---|---|---|
| 2026-10-29 | Rep-owned, all years | 515 rows on the **Review** tab. 11/5: 50 of the 2026 rows applied; 2024/2025 rows are on hold until 2/15/2027. |
| 2026-12-08 | All contacts created 1/1/2026 to 12/8/2026 with a blank / New / Attempting / Unable status (1,822), all owners | **Dec 2026 Re-check** tab: 24 rows. **Dec 2026 Unowned Calls** tab: 84 reference-only rows. |

## 2026-12-08 findings

- **Rep-owned (16 rows), each hand-checked against notes, calls, emails, deals and lead-status history.** The strongest:
  - Michael Shutt (Eduardo) emailed 12/2 asking for an answer. He's waiting on Eduardo.
  - Manny Delvalle (Bob) said yes to the deferred-payment offer. Bob then marked him Unable to Contact and changed his lifecycle to Other.
  - Cloys Warren and Miles Stratton: Bryan talked to them first, then handed them to Ken.
- **Suggested Unqualified:** Tim Dorsey (credit score 525), Paul Whitler (4D parts complaint) and Jimmy Joyce (swag request).
- **Unowned callers with a sales note from Eduardo (8 rows):** these need a lead status and a rep assigned.
- **Workflow side effect:** on Shavon Whyte, "Assign NE leads to Bob" reset Allie's Attempting status to New about 2 hours later. The workflow can overwrite statuses that were set by hand.
- **Coverage note:** most 2026 contacts with rep notes are already SQL. The won-deal workflow, the manually-added workflow and the 11/5 apply are working.
- **Gap:** about 375 unowned, blank-status CallRail contacts have connected calls but no handler or notes logged. Many are parts, service or admin calls. Long ones are listed for reference only.

## 2026-12-08 applied
- Allie ticked 19 rows on the Dec 2026 Re-check tab, all set to **Connected | Qualified**. That includes Tim Dorsey and Paul Whitler, which had been flagged as possibly Unqualified.
- **Results:** 18 contacts updated. Shavon Whyte was already Connected | Qualified, so no change was needed. All 19 were re-read from HubSpot afterward to confirm, and every change is logged on the Change Log tab (rows 55–73).
- **Not changed:** the unticked rows (Shutt, Joyce, Velasco, Robinson, Wrenn) and everything on the Dec 2026 Unowned Calls tab, where nothing was ticked.
- **Still open:** 8 of the updated contacts have no owner (Benitez Israel, Osoria, Bolton, Trail, Sanders, Ljw Logistics, Pic A Part, Levernier), so they still need a rep assigned.

## Rules used
- **Connected | Qualified (Allie, 2026-12-08):** sales made contact and the person could buy MTM trailers at some point. Low credit, a credit denial or a Closed Lost deal does not disqualify anyone; they may buy another way or later.

The evidence rules are the same as on 10/29 (see the memory note *hubspot-missed-connected-check*):
- **Counts as contact:** a lead's email reply, a rep note describing a conversation, a connected call of 60 seconds or more, or clustered quotes.
- **Excluded:** unidentified callers (city/state or "N/A" names, which Allie rejected in October), lenders, vendors and partners, Steve Swearingen's and Angel Ward's service, parts and finance contacts, and any row already reviewed in October.

**Scripts:** `~/mtm-missed-connected/dec2026/` (`score2.py`, `build_rows.py`; the raw HubSpot pulls are in `raw/`).
