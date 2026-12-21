---
type: reference
status: active
tags: [hubspot, credits, data-agent, smart-property, dealer]
created: 2026-12-01
updated: 2026-12-01
---

# HubSpot — Credits & Dealer Smart Property

Portal 44009009. HubSpot Credits: 3,000 free per month, reset on the 2nd. No paid credits are set up, so usage stops at the limit and there's no charge.

## What uses credits
Almost all of it is the **Dealer** smart property (Data Agent). It's a contact checkbox, filled by web research, classifying each contact as Dealer or Non-Dealer. Each run that returns a result costs **10 credits**. Skipped runs are free.

## Nov 2026 usage (2,350 of 3,000)
- **Nov 9: 600 credits.** 43 contacts imported (`4D Midwest Prospects – Carl (Nov 2026)`) plus 17 created through the HubSpot connector for Claude.
- **Nov 30: 200 credits.** Thanksgiving-weekend contacts processed in a batch (Nov 27 to Dec 1: 26 new contacts, 26 runs).
- Normal days: 20 to 140 credits, which is 2 to 14 new contacts.

## Change made Dec 1, 2026 (skip imports)
- **Off:** "Fill when new records are created." It can't filter by record source.
- **On:** custom trigger "Membership change": a contact is **added to** segment **1447** "Data Agent – Dealer auto-fill (non-import)". "Keep existing results" is checked.
  - Segment filter: record source ≠ Import **AND** create date ≥ 2026-12-01 **AND** Dealer is blank.
  - HubSpot made a background workflow for this trigger.
- Result: form, CallRail, rep and integration contacts still get classified. Imported contacts don't and cost 0 credits.
- Contacts created through the Claude connector show as "Integration," so they still run. Warn Allie before any bulk creates.

## Don't
- **Never remove the create-date cutoff from segment 1447.** Every existing contact with no Dealer value would join at once and use up the month's credits.

## Where to look
- Usage: Settings → Account & Billing → HubSpot Credits → Historical Usage (daily chart)
- Per-run detail: Data Agent → Activity
- Trigger settings: Data Agent → Manage → Dealer → Edit auto-fill
