---
type: system
status: done
tags: [hubspot, data-cleanup, callrail, duplicates]
---
# HubSpot — CallRail Duplicate Contact Audit

**Why:** CallRail creates a HubSpot contact with only a phone number and a `<phone>@call.com` email. Sales then makes a new contact by hand instead of finding the CallRail one, so the person ends up as two contacts.

## Round 1: contacts created in 2025 or earlier (run 2026-12-08)
- **Scope:** CallRail contacts (`@call.com` email, phone only) created on or before 2025-12-31. 226 contacts checked.
- **Match rule:** the 10-digit phone in the `@call.com` email equals the phone or mobile phone of a manually created contact (CRM UI, Sales Extension, mobile app, email integration or BCC). Other `@call.com` contacts were left out of the comparison.
- **Result:** 41 matches. No CallRail number matched more than one manual contact. 35 of the manual contacts have deals; none of the CallRail contacts do. In 14 pairs the manual contact already existed before the CallRail one was created.
  - 36 are High confidence: the name matches, or the caller ID shows no person's name (for example "Wireless Caller" or a city name).
  - 5 need review because the caller ID name is a different person (could be a spouse, a business line or a shared phone): Crowder Erica → Jim Casper jr, Mattheis Paul → David Fuccillo, Bradley Helms → Michael Norville, Vidal Daniel → Jacob Probasco, Streiff Allen → Kory Gross.
- **Review sheet:** [HubSpot CallRail Duplicate Contacts — 2025 & Earlier (Review)](https://docs.google.com/spreadsheets/d/1PddD8gjlmUUawidmWqg7UWtWWIESGCR5hCWvcBkcmjU/edit) (renamed "HubSpot CallRail Duplicate Contacts (Review)"; tabs "2026 to Date" + "2025 & Earlier"). Tick **Merge?** on the pairs to merge.
- **Suggested primary record:** the manual contact, because it has the real name and email. The CallRail contact merges into it.
- **Nothing has been merged in HubSpot.** Merging waits for Allie's ticks and an explicit go.
- **Working files:** `~/mtm-missed-connected/dupes/` (`match.json`, the CSV, raw pulls).

## Source columns (added 2026-12-08)
- Columns V–Z show Marketing Lead Source and Original Traffic Source (with its drill-downs) for both records in each pair. I checked property history for every contact with no Marketing Lead Source: none of them ever had one.
- **The attribution sits on the CallRail record.** All 41 rep-created contacts have Original Traffic Source = Offline Sources (CRM_UI or Extension). It has never changed on any of them.
- **21 pairs:** the rep-created contact has no Marketing Lead Source, but the CallRail record has one (mostly Paid Search Google or Paid Social Meta).
- **3 pairs:** neither record has one.
- **3 pairs:** the two records disagree: Lail (Paid vs Organic Google), Milam (Paid vs Organic Meta), Grove (Paid vs Organic Microsoft).
- **Before merging:** decide which source should survive on each merged contact. For the 21, copy the CallRail record's Marketing Lead Source onto the rep-created contact first.

## Round 1 applied (2026-12-08)
- Allie ticked all 36 High-confidence pairs. The 5 Review pairs were left unmerged.
- **How the merges were run:** through HubSpot's merge API from a logged-in Chrome tab, because the HubSpot connector has no merge action. Primary = the rep-created contact.
- **Merging creates a new record ID.** Columns AA–AC of the "2025 & Earlier" tab list each new ID, the final Marketing Lead Source and the status.
- **What a merge keeps:** the primary contact's name, email, owner, lead status and deals. Where the primary had no Marketing Lead Source, it filled in from the CallRail contact. Original Traffic Source stays "Offline Sources".
- **Marketing Lead Source rule (from Allie):** choose the closest dropdown value from the traffic source.
  - Direct Traffic → Website
  - Organic Search → Organic | Search | Google, unless the history shows Bing (then Microsoft)
  - Paid Social → Paid | Social | Meta, unless it was TikTok
  - Where the rep's contact already had a value, it was kept.
  - **Result:** 13 contacts updated. Killian (CallRail number "MTM Parts, Service & Used Equipment") and Kumar (fourdegreetrailer.com) were set to Website.
- **Note:** David Cummings' merged contact has no real email; it kept the @call.com address because the rep's contact had none.

## Round 2: contacts created in 2026 to date (scan 2026-12-08)
- 148 CallRail contacts checked. **The newest @call.com contact was created 2026-09-07,** so CallRail appears to have stopped creating these contacts after that date (the connection has been partly broken since May 26, 2026; see [[HubSpot — Missed SQL Audit (2026 Leads)]]).
- 28 match a rep-created contact by phone (18 High, 10 Review). Review covers different-person names, same last name with a different first name (possible spouse), and business names. No CallRail number matched more than one contact.
- The "2026 to Date" tab has a **Suggested Marketing Lead Source** column with a dropdown. It uses the rep's value if the contact already has one; otherwise it maps from the CallRail contact's traffic source under the rule above.
- **New: "CallRail Tracking Source."** This field records which tracking number the person called. A Source Flag marks rows where it disagrees with the suggestion (9 rows). Example: Damschroder's traffic source is Organic Google, but he called the Truck Paper number.
- **Applied 2026-12-08:** Allie ticked all 28 pairs, including the 10 Review rows, and they were merged. Marketing Lead Source was set from sheet column W (her reviewed Manual Marketing Lead Source). "truck paper" was saved as TruckPaper and "website" as Website.
- **Verified:** every merged contact kept the rep's email, owner, Connected status and deals. New IDs are in columns AB–AD of the "2026 to Date" tab.
- **Totals for this audit:** 64 duplicate contacts merged (36 + 28). The 5 unticked Review pairs from 2025 and earlier remain separate.

## Next
- Allie reviews the sheet, then I merge only the ticked pairs.
- Possible next rounds: contacts created in 2026; a fuzzy phone match (formatting or extension differences).
