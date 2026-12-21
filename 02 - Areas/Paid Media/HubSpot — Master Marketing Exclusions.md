---
type: reference
status: active
tags: [hubspot, lists, exclusions, email, sms, meta-remarketing, promos]
created: 2026-11-23
updated: 2026-11-23
---

# HubSpot — Master Marketing Exclusions

Exclusion setup for promotional marketing: email, SMS, and HubSpot-synced ad audiences such as Meta remarketing. Portal 44009009.

**Source:** [[2026-11-23 Sales Team Weekly Meeting]]. What was said there:
- Dealer contacts must have their dealer properties checked in HubSpot so they're excluded. Deadline: before the Dec 1 promo send.
- Contacts on a closed-won deal are kept out of promo marketing for **1 year**. Annual and fleet buyers are the exception, and reps should contact them by hand.
- Deals still in Quote Sent do get the promo. Reps need to move sold deals to Closed Won promptly, because the emails and remarketing ads run off the deal stage.
- To keep a specific customer out of a promo (for example, Tracy Road), Bob checks the **Dealer Customer** field.

## The lists

| List | ID | Type | Count (11/23/26) | Logic |
|---|---|---|---|---|
| **Master Marketing Exclusions** | [1014](https://app.hubspot.com/contacts/44009009/objectLists/1014) | Active | — | In 890 OR 1013 OR 951 OR 1017 OR 1428 |
| Dealers - All | [890](https://app.hubspot.com/contacts/44009009/objectLists/890) | Active | — | Dealer Inquiry form submitted OR Dealer = true |
| Removed From Marketing | [1013](https://app.hubspot.com/contacts/44009009/objectLists/1013) | Static | — | Asked to be removed, left the industry, or passed away |
| Detractors - Master List | [951](https://app.hubspot.com/contacts/44009009/objectLists/951) | Active | — | — |
| Dealer Customers | [1017](https://app.hubspot.com/contacts/44009009/objectLists/1017) | Active | — | Dealer Customer = Yes (sales maintains it) |
| Closed Won - New Trailers - Last 12 Months | [1428](https://app.hubspot.com/contacts/44009009/objectLists/1428) | Active | 295 | Contact on a New Trailer Sales Pipeline deal that closed won in the last 365 days. **Leaves out list 1432.** |
| Repeat Buyers - New Trailers - 2+ Purchases in 2 Yrs (Snapshot 11/23/26) | [1432](https://app.hubspot.com/contacts/44009009/objectLists/1432) | **Static** | 47 | See below |
| Signed Order - New Trailers - Open (Optional Exclusion) | [1430](https://app.hubspot.com/contacts/44009009/objectLists/1430) | Active | 273 | Open New Trailer deal in Signed Order. **Not in the master.** Add it per campaign. |

**How to use it:** exclude **1014** on every promo send and every ad audience. Add **1430** as well when a campaign should skip people who have already committed to buy.

## Repeat-buyer carve-out (list 1432)
- **Purpose:** keep frequent buyers in promo marketing even when they bought within the last year.
- **Rule (Allie, 11/23/26):** New Trailer closed-won deals on 2+ different dates within the last 2 years, with the first and last purchase **30+ days apart**. Several deals closed on the same day count as one purchase. The 30-day gap filters out single orders that were closed over a few days.
- **Why it's data-only:** sales won't keep a "repeat buyer" property up to date long term.
- **How it plugs in:** list 1432 is excluded from list 1428. A repeat buyer therefore doesn't land in the master just for buying recently. If they're also a dealer, a dealer customer, a detractor, or in Removed From Marketing, they stay excluded.
- ⚠️ **It's a snapshot and won't update itself. Rebuild it before each campaign** by asking Claude to "rebuild the repeat buyer list".
- At the 11/23 build there were 64 contacts with any gap, 47 at 30+ days, and 40 at 60+ days.

## Open items
- [ ] Update list 1014's **description** in the HubSpot UI. The connector errored on every attempt, so it still describes the old four-list version. Suggested text: *"Promo exclusions: Dealers, Removed From Marketing, Detractors, Dealer Customers, Closed Won New Trailers last 12 mo (minus repeat buyers 1432). Signed Order (1430) optional per campaign."*
- [ ] Set list 1014 as the exclusion on the Christmas Comes Early email (draft 228056211634), the SMS sends, and the Meta/Google audiences before the **Dec 1** launch.
- [ ] 273 contacts are in Signed Order against 322 closed-won in a whole year, which is high. Some of those deals are likely finished but never moved to Closed Won.

## Change log
- **2026-11-23:** Renamed list 1014 from "Dealers, Removed From Marketing & Detractors - Combined" to "Master Marketing Exclusions" and added list 1428 to it. Created lists 1428, 1430 and 1432. Set list 1432 as an exclusion on list 1428.

## Rep Exclusion Lists (built 2026-11-30)
For per-rep promo sends (first used on Christmas Came Early rep emails). Each is an active list = Master Marketing Exclusions (1014) OR any *other* rep's contact list. Attach as the exclusion on that rep's email.

| List | ID | Includes |
|---|---|---|
| Bryan Byers Exclusion List | 1434 | 1014 + Bob's Contacts (269) + Eduardo's Contacts (116) + North - Northwest Contacts \| Carl (418) + Brian Anderson Contacts (929) |
| Eduardo Benitez Exclusion List | 1435 | 1014 + Bryan's Contacts (117) + 269 + 418 + 929 |
| Carl Puetz Exclusion List | 1436 | 1014 + 117 + 269 + 116 + 929 |
| Bob Nason Exclusion List | 1437 | 1014 + 117 + 116 + 418 + 929 |
| Brian Anderson Exclusion List | 1438 | 1014 + 117 + 269 + 116 + 418 |

- Bryan/Bob/Eduardo/Brian lists are owner-based. Carl's 418 is **territory-based** (state in MN, WY, OR, MT, WA, CO, SD, WI, ND, NE, OH, ID, MI, UT), regardless of owner.
- Allie (11-30): nobody but Brian Anderson should own contacts in Carl's territory. As of 11-30, 12 contacts in those states are owned by Eduardo (8), Bryan (2) or Bob (2) — sales data cleanup; those 12 are currently excluded from both their owner's and Carl's rep sends.
- **11-30 cleanup:** 8 stale ones moved to Carl, each with the note "Reassigned to Carl due to location being [state]". Allie did Edward Gallagher + Andy Helblinh by hand. Claude did Peter Carroll (ID), Kyla Mallo (CO), Roberto Medina (OH), Jose Luis Aguilar (MI), Jim Carroll (MI), Drew Jones (NE). 4 recently active ones left with their owners on purpose: Jody Shramek + Daniel Saenz (Eduardo), Colton Ruggles + Kim Shaw (Bob).

## Unassigned Master Send List (built 2026-11-30)
List **1439**, active. Use it for the unassigned (non-rep) promo sends.
- **Starts from:** marketing contacts, the same base as All Current Marketing Contacts (364).
- **Excludes:**
  - Master Marketing Exclusions (1014) and the rep lists 117, 116, 269, 418 and 929
  - @call.com addresses (CallRail placeholder emails made from phone numbers)
  - contacts with no email
  - lifecycle stage Other
- **How the count drops as of 11-30:**

  | Step | Removed | Contacts left |
  |---|---|---|
  | All marketing contacts | | 14,251 |
  | Master Marketing Exclusions (1014) | 693 | 13,558 |
  | Rep lists | 5,920 | 7,638 |
  | @call.com and no email | 302 | 7,336 |
  | Lifecycle stage Other | 79 | **7,257** |
- **Options looked at but not added:**
  - internal and test contacts (11)
  - contacts with 10+ emails sent since their last open or click (3,004)
  - bounced, unsubscribed or quarantined contacts (130; HubSpot already skips them at send)

## Rep Non-Marketing Contacts Audit (2026-11-30)
Rep-owned contacts that are non-marketing:

| Rep | Non-marketing | Marketing |
|---|---|---|
| Bob | 665 | 1,407 |
| Bryan | 329 | 2,125 |
| Carl | 326 | 1,215 |
| Eduardo | 307 | 1,863 |
| Brian | 1 | 29 |

- **Most of these should stay non-marketing.** Many have no email (615), have hard bounced (424) or are unsubscribed (358). These groups overlap.
- **198 should be marketing contacts.** They have a valid email, aren't unsubscribed or bounced, and aren't lifecycle stage Other: Bob 82, Bryan 46, Eduardo 35, Carl 35.
  - 179 of the 198 were created in 2026, mostly from April on.
  - Most came from the sales inbox extension (74) or were created by hand in HubSpot (63).
  - Full list: Desktop `Rep Non-Marketing Contacts - should be marketing (2026-11-30).csv`.
- **Property history shows the reps' own actions set them to non-marketing.** The source is the Sales Extension or CRM UI under the rep's name, and no automation ever changed them afterward.
- **Root cause: workflow 1665545308 "Auto-Mark Sales Contacts as Marketing Contacts" is OFF.**
  - Created 2025-06-24 and last edited 2025-11-04.
  - It enrolls contacts by "Created by user": Eduardo, Allie, Bob, Bryan, Ken, Brian and MJ. **Carl is missing.**
  - Re-enrollment is off.
  - Its only action is to set the contact as a marketing contact.
  - Contacts from CallRail, Xait, forms or imports have no "created by" user, so this workflow would never catch them.

### Workflows that set contacts to non-marketing (checked 2026-11-30)
All 116 workflows were scanned. Every one that changes marketing status is listed here.

**ON**

| Workflow | ID | Who gets set to non-marketing |
|---|---|---|
| Set Contacts to non marketing contacts | 1775094699 | Marketing contacts on list 745 "Marketing Suppression List": hard bounced, unsubscribed, lead status Unqualified, no email, or on the Bad Leads list (816) |
| Unengaged 4D Contacts - Non Marketing Contacts | 1721373962 | Members of list 666 "4D Non Openers - Acquisition Announcement" |

- Both use "set as non-marketing **at next renewal**", so a contact stays marketing until HubSpot's billing update and then flips.
- Neither re-enrolls.
- Neither caused the 198 rep misses: those contacts' history shows the reps set them non-marketing themselves.

**OFF**

| Workflow | ID | What it does |
|---|---|---|
| Auto Suppress of Marketing Contacts Who have Bounced or Unsub | 1734543456 | Duplicate of 745's job |
| Update contact marketable status until renewal based on list membership | 1718905192 | Non-marketing for list 126 "Unengaged contacts-1" (11+ sends with no open, or 16+ sends) |

**Set contacts to marketing.** Turned on: "0APR - Missed Sends to Marketing Contacts", "Sept 2025 - non marketing contacts to marketing contacts", "Truck Show Raffle Confirmation - Feb 2026", and the 5 "Post Quote Follow Up from Brian" workflows (Carl, Jill [4D], Eduardo, Bob, Bryan). Turned off: "Auto-Mark Sales Contacts as Marketing Contacts", "Engaged Non-Marketing Contacts" and "4D Contacts & Customers - Marketing Contacts".

## Marketing Contact Cleanup (2026-11-30)
Goal: before the Dec 1 billing update, pick up the leads sales forgets to mark as marketing contacts and drop the ones we're paying for that can never receive email.

**Marketing contact limit: 17,000** (Allie confirmed 11-30). Before cleanup: 14,251.

**Done**
- **A1.** List 745 "Marketing Suppression List" now also catches:
  - @call.com emails
  - lifecycle stage Other or Vendor
  - email domains mtmbuilt.com, cultivatestudios.com and testgmail.com
  - test453@gmail.com

  That brings it to **1,140** members.
  - My earlier estimate of 697 undercounted the @call.com contacts: there are 689, not 371.
  - Before the cleanup, only 68 members had actually been flagged to flip. Others had been sitting in the list since April without being processed.
- **A2.** Workflow 1775094699 "Set Contacts to non marketing contacts": re-enrollment turned ON and existing contacts enrolled (~1,140). Each one is flagged to become non-marketing at the next billing update.
- **Reminders for part 3** (the "Still want to hear from MTM Trailers?" email to unengaged contacts):
  - Google Calendar: Jan 4, 2027 at 9:00
  - Marketing Request Desk: request #29

**Also done after Allie's go (11-30 PM; she confirmed the next marketing contact update is Dec 1, 2026)**
- **B. Capture.** New list **1442** "Rep Leads - Should Be Marketing Contacts". Workflow 1665545308 "Auto-Mark Sales Contacts as Marketing Contacts" now:
  - triggers on list 1442 instead of "Created by user"
  - has re-enrollment ON
  - is turned ON, with existing contacts enrolled. 518 contacts became marketing contacts and list 1442 emptied, as expected.
  - Owners covered: Bryan, Eduardo, Carl, Bob, Brian, Ken, Jill, Steve Swearingen and Drake Stevens.
  - Its rules are the exact opposite of list 745's, so the two workflows can't flip the same contact back and forth.
- **C.** Turned OFF: 1693261426 "Sept 2025 - non marketing contacts to marketing contacts", 1692210742 "0APR - Missed Sends to Marketing Contacts" and 1771390252 "Truck Show Raffle Confirmation - Feb 2026".
- **D.** Deleted the inactive workflows:
  - 1734543456 "Auto Suppress of Marketing Contacts Who have Bounced or Unsub"
  - 1692215970 "Engaged Non-Marketing Contacts"
  - 1718905192 "Update contact marketable status until renewal based on list membership"

  HubSpot lets you clone a deleted workflow for up to 90 days.
- **Not deleted:** 1665545308 "Auto-Mark Sales Contacts as Marketing Contacts". It's the live capture workflow now.
- **Count caveat:** HubSpot's search index (SQL) undercounts by about 640 compared with the list engine. Use list or segment counts, or the billing page, as the real numbers.
- **End of 11-30:**
  - 14,825 marketing contacts (list engine)
  - 718 flagged to become non-marketing at the update (still processing toward about 1,140)
  - Limit: 17,000

**Projected counts:** about 14,530 after B, then about 13,400 after the Dec 1 update. That leaves plenty of room under 17,000.

### Christmas Came Early send prep (2026-11-30, evening)
- Added list 745 (Marketing Suppression List) to every rep exclusion list (1434–1438), as one more "OR in list 745" condition. Contacts that are being removed but are still marketing until the Dec 1 update won't get rep promo sends. There were about 225 of them, including 63 @call.com addresses that would have bounced.
- Added list 745 as an exclusion on the Unassigned Master Send List (1439). That removes 43 more: Unqualified, Bad Leads and internal contacts.
- The five rep emails were already scheduled with active lists. HubSpot re-checks those lists at send time, so they pick up today's changes, including the 518 newly marked rep leads, without being rescheduled.
- The Unassigned email (608218023560) is still a draft with no recipient list. Allie will add 1439 as its recipient list and keep 972 (4D Master List) as an exclusion.

### Master SMS Send List (built 2026-11-30)
- **List 1443 "Master SMS Send List"** (active), 3,192 at build.
  - Filter: in list 566 AND SMS Marketing Consent is not "No".
  - Excludes: 1014 Master Marketing Exclusions, 745 Marketing Suppression List, 665 Manual SMS Unsubs.
- **Source of truth = HubSpot "Marketing SMS" communication subscription**, not the custom properties.
  - List 566 "SMS - Engaged Marketing Contacts" = marketing contact + Phone number known + opted into Marketing SMS. The segment API can't build that subscription filter, so 1443 builds on 566.
- **SMS consent path (Welcome Flow, wf 1667301192):**
  1. Welcome email 5, "Skip the Inbox Clutter". Versions: English, Carl, Eduardo, Bob, Bryan.
  2. crm.mtmtrailers.com/sms-opt-in
  3. "SMS Consent Opt In" form (5ee3514e) sets `sms_marketing_consent` Yes/No.
  4. wf 1741608969 "Updates SMS Subscription" opts the contact into Marketing SMS.
- **Fixed 11-30:** wf 1741608969 previously opted in EVERY form submitter, including people who answered No. It now has a branch "Consent = Yes" (SMS Marketing Consent is Yes) before the subscribe step; "None met" does nothing.
  - Johnny Jones (83001) answered No but was subscribed → unsubscribed from Marketing SMS 11-30.
  - Paul Ensley (149303843000) answered No; he was not subscribed, so no change was needed.
- **Custom `sms_consent_status` (list 708, 2,088)** was bulk-set by Allie on 2026-03-04 from the **old texting service's** consent records.
  - 190 of them (marketing contacts, phone known) are NOT opted into HubSpot Marketing SMS, so they're not textable yet. Opting them in is pending Allie's decision.
- **Gap:** 566 requires Phone number, so form opt-ins with only Mobile Phone (Gary 36233247361, Abdo 20254949766) are left out. Pending a check of which number field HubSpot SMS sends to.
- **Update 11-30 (later):**
  - **Mobile fix:** list 566 now has Group 2 = marketing contact + opted into Marketing SMS + **Mobile Phone Number is known**, so mobile-only opt-ins count. Verified: Gary + Abdo are now in.
    - HubSpot SMS subscriptions are tied to the number itself; Gary's mobile-only record shows "subscribed to SMS".
    - There is no "which phone property" setting in SMS settings.
  - **Old texting service opt-in (Allie approved):**
    - Static list **1446** "Old Text Service SMS Consent - Opt In 2026-11-30" = 189 contacts. The duplicate Johnny Jones (73926952469, same number as the 83001 opt-out) was removed first.
    - Step 1: Settings → SMS → Tools → "Reformat phone numbers for SMS" on 1446. Normalized phone/mobilephone to +1 and subscribed the reformatted numbers.
    - Step 2: bulk "Edit communication subscriptions" → SMS → Subscribe → Marketing SMS on all 189.
    - Both steps used legal basis "Freely given consent from contact", with the explanation: old texting service consent migrated 3/4/2026.
    - Known bad number: William (73951) phone 1574910359 won't deliver.
  - **Result:** only ~86–124 of the 189 ended up subscribed. Counts were still settling at 11-30 evening while list 566 recalculated.
    - The rest had previously **opted out of Marketing SMS in HubSpot** (replied STOP). Example: Peter Jehle (2201) history shows opted in (Legit interest – Lead, form), then opted out "Stop".
    - HubSpot correctly refuses to re-subscribe STOP opt-outs. So the old-service "Subscribed" property is stale for those people. Do NOT try to force them back in.
  - Master SMS Send List 1443 ≈ 3,300 after these changes; re-check once processing settles.
  - **SMS blast scheduled by Allie for Tue 12/1, 3pm**, to list 1443. Depending on performance, a reminder SMS goes out Mon 12/14 or Tue 12/15.
    - Calendar reminder: Mon 12/7, 9:00 CT, to check performance and schedule the reminder.


## 2026-12-07 Rep-reported bad emails (list 1454)
- New STATIC list **1454 "Bad Emails - Rep Reported (Do Not Email)"**, added to 1014 (filter verified).
- Seeded from Brian Anderson's 4D Pull Together Package cleanup Sheet (claude.ai/artifact/57XzmyvCzevG6wFFdeEza3): 28 of 33 addresses matched a contact exactly.
- Not matched (no contact with that exact email): connor.taft@threeforksranch.com, harry.kampakis@stucki.com, brittany.buff@stucki.com, rmg155@msstate.edu, Mike.Tenpas@westmilwaukeewi.gov.
- 1014 description still lists the old segments (connector can't update descriptions).

- Replacement contacts from Brian's sheet: created 19 new contacts (no owner, no lead status, company associated where a record existed). They came in as NON-marketing contacts. Updated email on Brian Dabney (146471175261 -> bdabney@hilcotransport.com) and Dick Bowers/Services Unlimited (171952644497 -> service@servicesunlimitedcharlotte.com) and removed both from 1454. Skipped info@ventim.se (overseas), teri@serigraphic-screen.com (unverified), bjennings@flqcy.com (already existed).

## Ken Used Year-End Send - All Territories (built 2026-12-11)
List **1463** "Used Inventory Year-End - Dec 2026 - Ken (All Territories)", active. Recipient list for the Ken used year-end email (draft 229740913666).
- **Starts from:** marketing contacts with an email, lifecycle stage not Other, no @call.com. All territories, rep lists NOT excluded, Ken's contacts included.
- **Excludes:**
  - 890 Dealers - All, 1013 Removed From Marketing, 951 Detractors, 1454 Bad Emails - Rep Reported
  - 745 Marketing Suppression List
  - 972 4D Master List
  - 1456, 1459, 1461 (new helper lists, below)
- **Not excluded on purpose:** 1017 Dealer Customers (Allie: dealer customers can get used and rental sends). That's why this list doesn't use 1014 as a whole.
- **New helper lists (all active):**

  | List | Name | Rule |
  |---|---|---|
  | 1456 | Recent Purchases - All Trailer Pipelines - Last 12 Months | New, Used or 4D deal closed won in last 365 days; repeat buyers (1432) left OUT of this list so they still get the send |
  | 1459 | Signed Order - All Trailer Pipelines - Open | New, Used or 4D deal currently in Signed Order |
  | 1461 | New Trailer Quote Sent - Last 60 Days | New Trailer deal that entered Quote Sent in last 60 days, open or since lost |

- **Stage IDs used:** Closed Won = closedwon (New), 123411225 (Used), 1214326900 (4D). Signed Order = 123362613 (New), 123381613 (Used), 1214326897 (4D).
- **Gotcha:** one segment that ORs several deal-association conditions previews at ~35,000 (nearly every contact), so each condition is its own list.
- 1432 repeat-buyer snapshot is still from 11/23/26.
