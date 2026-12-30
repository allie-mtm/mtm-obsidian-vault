---
type: system
area: Sales / HubSpot
updated: 2026-12-30
status: awaiting review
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
| 2026-12-21 | Same scope through 12/21, about 1,850 contacts. Focused on activity since 12/7 | 3 clear misses, 2 judgment calls, 5 duplicates. Allie updated 4 leads to Connected \| Qualified the same day. |
| 2026-12-22 | Contacts created in 2026 only: 1,823 not Qualified, plus 139 Unqualified. Sales, rentals, parts/service and 4D | 10 rep-owned or Unqualified leads to fix, 95 unowned callers with real conversations, 40 weaker callers. 9 set to Connected \| Qualified the same day. |
| 2026-12-23 | All 2026-created contacts, about 1,955 not Qualified, including Unqualified. November and December call transcripts now included | 21 rows on the **Dec 23 2026 Audit** tab: 1 rep-owned miss, 12 unowned callers, 3 weaker callers, 5 to confirm with the rep. Nothing applied yet. |
| 2026-12-30 | All 2026-created contacts, 1,979 not Qualified. Only activity, deals or new contacts since 12/23 (45 contacts) | 1 clear miss, 3 calls to confirm, 4 duplicates of Qualified records. Nothing applied yet. |

## 2026-12-08 findings

- **Rep-owned (16 rows), each hand-checked against notes, calls, emails, deals and lead-status history.** The strongest:
  - Michael Shutt (Eduardo) emailed 12/2 asking for an answer. Eduardo replied 12/3 (see 2026-12-21 findings).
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

## 2026-12-21 findings

### Clear misses (suggest Connected | Qualified)
- [Josh Siemers](https://app.hubspot.com/contacts/44009009/record/0-1/270687165219) (Carl, Attempting): emailed twice on 12/16 asking for a price on a 28' full frame. No reply or quote is logged as of 12/21.
- [Mitchell Street](https://app.hubspot.com/contacts/44009009/record/0-1/269418254444) (Bob, Attempting): has a quote, replied 12/12, and needs a trailer in a couple of months.
- [Cliff Cooper](https://app.hubspot.com/contacts/44009009/record/0-1/269277539454) (Bob, New): Bob sent a quote "as we discussed" on 12/10. Cliff is getting a tractor first.

### Judgment calls
- [Michael Shutt](https://app.hubspot.com/contacts/44009009/record/0-1/263440088696) (Eduardo, Attempting): cash buyer. Eduardo told him 12/3 that MTM can't match his 38' spec and offered 23' or 26' quarter frames. Not ticked on 12/8.
- [Jared, Betcher Trucking](https://app.hubspot.com/contacts/44009009/record/0-1/268669180483) (no owner, blank): Carl quoted a Lo Riser on 12/9. No conversation is logged.

### Duplicates, not missed SQLs
| Extra record | Real record | Real record status |
|---|---|---|
| Gruben Kenneth (192889656135) | Kenneth Gruben (207135268976) | Qualified |
| Josh Hanson (267471500197) | Josh Hanson (267131028307) | Qualified |
| Mills Lewis (269514198019) | Lewis Mills (269497745195) | Qualified |
| Sublett Zach (269623594763) | Zack Sublett (269741572176) | Qualified |
| John Larue (193526554503) | John Larue (269482323519) | Unqualified |

### Applied 2026-12-21
- Allie set Josh Siemers, Mitchell Street, Cliff Cooper and Michael Shutt to **Connected | Qualified**. Confirmed in HubSpot.
- **Still open:** Jared at Betcher Trucking has no owner or lead status.
- **Still open:** the 5 duplicate records above are not merged.

### Likely cause for Cliff Cooper
- "Assign NE leads to Bob" set his status to New seconds after Bob added him.
- The workflow that marks hand-added contacts Qualified only acts on blank statuses, so it would skip him.

## 2026-12-22 findings

Full list with links: [[HubSpot — Missed SQL Audit 2026-12-22 Full List]]

Review it in the **Dec 22 2026 Audit** tab of the review sheet (114 rows). Allie ticks Approve, then says "apply".

- **Main gap:** inbound phone callers. CallRail creates the contact, a rep talks to the person, and nobody sets an owner or lead status.
- **Unowned callers with a real conversation:** 56 sales, 10 rental/lease, 29 parts/service.
- **Weaker callers:** 32 short or handed-off calls and 8 dump body callers.
- **Marked Unqualified against the credit rule:** Jimmy Crowder, Fidel Consuegra, Simon Yovo.
- **4D:** no proven missed SQL. Six quoted leads have no conversation logged, so Carl and Jill would need to confirm.
- **Parts and service deals:** 45 won deals from 2026 (about $360K) show no contact, so those buyers can't be counted as SQLs.
- **Not covered:** call transcripts end in October. About a dozen long unowned calls from November and December have not been identified.

### Applied 2026-12-22
- **Set to Connected | Qualified and confirmed in HubSpot (9):** Ross Roye, Hunter N/A, STS Trailer, County Asphalt office, Jimmy Crowder, Fidel Consuegra, Simon Yovo, Leonard Woodard, Elijah Fourniquet. Logged on Change Log rows 74–82.
- **Left Unqualified:** Ruben Bobkins (not ticked).
- **Removed from the review tab:** 37 contacts named only "Wireless Caller", a city or a phone carrier. They are still in the full list note.
- **Still to review:** 104 rows.

### Cross-check against HubSpot contacts and quotes 2026-12-22
98 CallRail callers checked against contacts and quotes created before and after each call. Whether each caller matches another HubSpot contact is in column H of the review tab, with the contact, reason and link in I to K (21 have a match or possible match, 77 have none). The callers to raise are on the [Leadership Flag List tab](https://docs.google.com/spreadsheets/d/1BXBPIzwYLSASNRDk8SsAbYGeUDuGvUawWy2FhzZKcsI/edit#gid=9120804).

| Verdict | Callers |
|---|---|
| Real sales or rental conversation, nobody working it | 49 |
| Short buying call, given another rep's number | 11 |
| Entered under another contact | 5 |
| Likely under another contact | 3 |
| Parts / service | 21 |
| Dump body | 7 |
| Too thin to count | 2 |

**Entered under another contact**

| Caller record | Where it is | Match | Status |
|---|---|---|---|
| More For Less T | [Alfredo Harris](https://app.hubspot.com/contacts/44009009/record/0-1/38213682515) | Confirmed | Qualified |
| Michael Burgene | [Steven Komin](https://app.hubspot.com/contacts/44009009/record/0-1/235585396509) | Confirmed | Qualified |
| Cta Telecom Svc | [Howard Shore](https://app.hubspot.com/contacts/44009009/record/0-1/18101) | Confirmed | Qualified |
| Cheli Paul | [pcheli1118@aol.com](https://app.hubspot.com/contacts/44009009/record/0-1/194674716035) | Confirmed | Qualified |
| Schwigen Randy | [Randy Schwigen](https://app.hubspot.com/contacts/44009009/record/0-1/203240331357) | Confirmed | Attempting to Contact |
| Mcmanus Therese | [Jose Hernandez](https://app.hubspot.com/contacts/44009009/record/0-1/63536) | Likely | Qualified |
| Ochoa Jerman | [jundochoa1959@gmail.com (JJC Trucking Inc.)](https://app.hubspot.com/contacts/44009009/record/0-1/216258108231) | Likely | Qualified |
| Bickett Tyler | [Tyler Wood](https://app.hubspot.com/contacts/44009009/record/0-1/241310851623) | Likely | Qualified |

**Possible matches for the rep to confirm (still on the flag list)**

| Caller record | Possible contact |
|---|---|
| Gutierrez Cesar | [Eric Ituarte](https://app.hubspot.com/contacts/44009009/record/0-1/231460193436) |
| Arroyo Ysidro | [Fidel Arroyo](https://app.hubspot.com/contacts/44009009/record/0-1/91838335034) |
| James Miller (Austin Miller) | [Trey Hughes, B and R](https://app.hubspot.com/contacts/44009009/record/0-1/92011789630) |
| Bryan Ronny (Logan) | [Logan Douglas](https://app.hubspot.com/contacts/44009009/record/0-1/243421902852) |
| Melgoza Rogelio | [Rogelio Ramirez Cabrera](https://app.hubspot.com/contacts/44009009/record/0-1/238788429356) |
| Lopez Arturo | [Arturo Ramos](https://app.hubspot.com/contacts/44009009/record/0-1/101246627425) |
| Green James | [James Mize](https://app.hubspot.com/contacts/44009009/record/0-1/115892094871) |
| Clay Edward (Eddie) | [Eddie Offutt](https://app.hubspot.com/contacts/44009009/record/0-1/215051407524) |

- **Tennison Ronnie:** has a [second contact](https://app.hubspot.com/contacts/44009009/record/0-1/219656885597), but it has no owner, status or activity. Counted in the 49.
- **Limits:** calls from January to October 2026 only. Texts and calls from reps' own phones do not show in HubSpot.

### New trailer callers in 2026 (list built 2026-12-22)
Every 2026 caller with a real new trailer inquiry, whether or not anyone is working it: [New Trailer Calls 2026 tab](https://docs.google.com/spreadsheets/d/1BXBPIzwYLSASNRDk8SsAbYGeUDuGvUawWy2FhzZKcsI/edit#gid=1589787484). Talking points for leadership: [Leadership Brainstorm tab](https://docs.google.com/spreadsheets/d/1BXBPIzwYLSASNRDk8SsAbYGeUDuGvUawWy2FhzZKcsI/edit#gid=906373927).

| Where it stands | Callers |
|---|---|
| Bought or signed order | 44 |
| Open quote | 26 |
| Quoted, closed lost | 158 |
| Contact assigned, no new trailer quote found | 13 |
| Call record only | 23 |
| **Total** | **264** |

- **Leadership framing:** a brainstorm about solutions, never "sales is letting leads slip".
- **Left off:** used, rental, parts and service, and dump body calls.
- **Counted without a full conversation:** 36 short calls passed to another new trailer rep, and 65 short or untranscribed calls with a new trailer quote on file.
- **Separate records:** 68 callers have a call record apart from the contact the rep works from.
- **Not listed:** about 10 more new trailer callers whose record has no usable name.
- **Transcripts end October 30.** Later calls are listed only when a quote was found.

**November and December calls to listen to (2+ minutes, no quote found)**

| Name on record | Date | Length |
|---|---|---|
| Booker Foundati | 11/3 | 5m50 |
| Hansellogistics | 11/4 | 6m40 |
| Rich | 11/4 | 14m35 |
| Thomas Stockton | 11/10 | 6m44 |
| Matthew Waldrep | 11/19 | 4m34 |
| Johnathon Frink | 12/3 | 4m22 |
| Chuck Allen | 12/7 | 2m56 |
| Sublett Zach | 12/11 | 7m02 |
| Coffel Don | 12/21 | 2m22 |

## 2026-12-30 findings

Source: HubSpot backup of 12/30, 2:43 AM. No sheet tab this time; the list is short.

| Group | Contact | Evidence |
|---|---|---|
| Clear miss | [Grant Edenfield](https://app.hubspot.com/contacts/44009009/record/0-1/272751040786) (Carl, blank, created 12/28) | Emailed 12/27 "I'm ready for a trailer." Carl talked with his dad on 12/28 and sent an in-stock quote. No name on the HubSpot record, email only. His dad, [Mark Edenfield](https://app.hubspot.com/contacts/44009009/record/0-1/217788016682), is already Qualified. |
| Confirm (call) | [Ron Brummel](https://app.hubspot.com/contacts/44009009/record/0-1/272090785942) (Eduardo, blank, form 12/23) | Inbound calls of 4 min and 4.5 min on 12/23, more calls with Eduardo 12/29. |
| Confirm (call) | [Jeffery Kinser](https://app.hubspot.com/contacts/44009009/record/0-1/272696332817) (no owner, 12/28) | 5.4 min answered call 12/28. |
| Confirm (call) | [Quesado Ezequel](https://app.hubspot.com/contacts/44009009/record/0-1/243715035757) (Bob, Unable to Contact) | Answered calls of 69 and 35 sec on 12/23 on the East Coast Paid line. Bob's 12/28 and 12/29 emails read as if he never reached him. |

- **Calls have no transcripts yet.** The CallRail transcripts stop at 12/22. HubSpot has recordings for all three calls.

**Duplicates of a record that is already Qualified (not misses)**

| New record | Qualified record |
|---|---|
| [Rayder Trucking](https://app.hubspot.com/contacts/44009009/record/0-1/271880388024) (Angel) | [Chad Skeen](https://app.hubspot.com/contacts/44009009/record/0-1/219542431765) |
| [doncoffel20@gmail.com](https://app.hubspot.com/contacts/44009009/record/0-1/271299069000) (Angel) | [Coffel Don](https://app.hubspot.com/contacts/44009009/record/0-1/271778294320) |
| [John Hirschfeld](https://app.hubspot.com/contacts/44009009/record/0-1/193129921798) (Eduardo, 2026) | [John Hirschfeld](https://app.hubspot.com/contacts/44009009/record/0-1/46186469388) (Bryan Byers, 2024) |
| [Jose Jara](https://app.hubspot.com/contacts/44009009/record/0-1/271992926526) (Eduardo) | [Jose, Green Day Pro Landscaping](https://app.hubspot.com/contacts/44009009/record/0-1/60673) (same phone) |

- **Left out:** lenders and insurance (Northland, First Financial, Adrian Bank, Appomattox Insurance), vendors (EBizCharge, a loan-team cold email), MTM staff records, voicemail-only or no-answer leads, and calls under 45 seconds.

## 2026-12-23 findings

Review it in the [Dec 23 2026 Audit tab](https://docs.google.com/spreadsheets/d/1BXBPIzwYLSASNRDk8SsAbYGeUDuGvUawWy2FhzZKcsI/edit#gid=9120806). Only rows that are not on the Dec 22 tab.

| Group | Rows |
|---|---|
| Rep-owned miss: [Bertrand Bagley](https://app.hubspot.com/contacts/44009009/record/0-1/270777217067) (Eduardo, Attempting) | 1 |
| Unowned sales callers with a real conversation | 9 |
| Unowned parts callers | 3 |
| Weaker calls sent to Ken's voicemail | 3 |
| Confirm with the rep | 5 |

- **Sales callers:** 8 of the 9 called in November or December and are also on Brian Anderson's call-back list. The ninth, Raul Cruz, called in February.
- **Already Qualified under another record:** Johnny McDonald, Andre Redmond, Matt Hollenbeck.
- **Still to review:** 104 rows on the Dec 22 tab.

**Voicemails with no call back logged in HubSpot (not SQLs)**

| Contact | Date | Asked for |
|---|---|---|
| [Nicole Pickett](https://app.hubspot.com/contacts/44009009/record/0-1/254530594343) (Nicole Hughes, Memphis) | 10/12 | 23 to 26 end dump, from an MTM mailing |
| [Steve Thone](https://app.hubspot.com/contacts/44009009/record/0-1/249268246554) | 9/18 | Dump box |
| [Calvin Fairley](https://app.hubspot.com/contacts/44009009/record/0-1/217107125933) (Hattiesburg, MS) | 4/27 | 23' to 28' end dump |

## Rules used
- **Review lists (Allie, 2026-12-22):** only include contacts with a real person or business name in HubSpot. Leave out "Wireless Caller", city/state and phone carrier names, even when the caller gave a name on the call.
- **Connected | Qualified (Allie, 2026-12-08):** sales made contact and the person could buy MTM trailers at some point. Low credit, a credit denial or a Closed Lost deal does not disqualify anyone; they may buy another way or later.

The evidence rules are the same as on 10/29 (see the memory note *hubspot-missed-connected-check*):
- **Counts as contact:** a lead's email reply, a rep note describing a conversation, a connected call of 60 seconds or more, or clustered quotes.
- **Excluded:** unidentified callers (city/state or "N/A" names, which Allie rejected in October), lenders, vendors and partners, Steve Swearingen's and Angel Ward's service, parts and finance contacts, and any row already reviewed in October.

**Scripts:** 12/30 run in `~/mtm-missed-connected/dec30/` (`build.py`, `new.py`, `chk.py`). Earlier: `~/mtm-missed-connected/dec2026/` (`score2.py`, `build_rows.py`; the raw HubSpot pulls are in `raw/`).

## 2026-12-22 call-back list for Brian Anderson

MJ asked for a list Brian can call from, by rep and most recent call first.

**Sheet:** [Customer Call-Back List - December 2026](https://docs.google.com/spreadsheets/d/1Ta2nvVFOMhpu_CBruBeCiAVk_HtWumXB8IvnfjfbAv4/edit). Allie sends it to Brian. Nothing was changed in HubSpot.

| What | Count |
|---|---|
| Callers with a conversation or short handoff (Call List tab) | 142 |
| Voicemails asking for a call back (Voicemails tab) | 15 |
| Total callers | 157 |
| From the existing Flag List tab | 60 |
| Added from the transcripts | 97 |
| Added callers whose last call was in Nov or Dec | 26 |
| Added callers with no HubSpot contact of their own | 54 |

- **Checked against:** HubSpot contacts and 2026 quotes, by phone, name, company and email. Callers a rep is already working were left off.
- **Second numbers matter:** two callers were matched only through another phone or email given on the call.
- **Not covered:** calls on the Website pool and MTM - Rentals & Used lines, which were not recorded until December 23, 2026. Reps' personal phones and texts are not visible.
- **Flag List tab:** the Call Date column no longer lines up with the callers. The call-back list uses dates from the call log.

### Why 54 callers have no HubSpot contact

Checked live 12/22 by phone, mobile, CallRail email and company phone. There is no "Wireless Caller" or city-name record for them either.

New 2026 callers who reached MTM on one line only, and how many got a CallRail contact in HubSpot within a day:

| CallRail line | Jan to May | June to Dec 22 |
|---|---|---|
| MTM Website | 55 of 205 | 0 of 166 |
| Website pool (calls start in Sept) | none | 0 of 103 |
| Eduardo - Marketing | 2 of 2 | 0 of 49 |
| Carl - Marketing | 3 of 5 | 0 of 20 |
| Bryan Byers - Marketing | 8 of 8 | 0 of 15 |
| MTM East Coast - Paid | 5 of 8 | 0 of 24 |
| MTM Facebook (for comparison) | 256 of 269 | 45 of 76 |

- **When it broke:** May 26, 2026, about 10:40 am Central. The CallRail call log was matched to the calls logged in HubSpot by phone number and time.

| CallRail calls that reached HubSpot | April 2 to May 26, 10:40 am | After, to Dec 22 |
|---|---|---|
| First-time callers | 355 of 355 | 333 of 1,057 |
| Repeat callers | 203 of 209 | 44 of 1,152 |
| All calls | 558 of 564 | 377 of 2,209 |

- **Lines with no first-time caller's call logged since then (0 of 601):** Website, Website pool, East Coast - Paid, Rentals & Used, 4D, Eduardo - Marketing, Carl - Marketing, Bryan Byers - Marketing
  - One of the 601 (a Website caller, August 13) did get a CallRail contact, with no call logged on it
- **CallRail still creates some contacts:** about 270 since May 26, including "Wireless Caller" ones as late as December 9. Nearly all with a line listed come from the older lines (Midwest Paid Search, Facebook, Truck Paper, Parts & Service, Chicago, Spanish, Northeast)
- **@call.com contacts:** 114 created January to May, 6 created after May 26, the newest on September 7

| First-time callers since May 26 with no call logged in HubSpot | Count |
|---|---|
| Total | 724 |
| Not in HubSpot at all (December 23 backup) | 445 |
| Already a contact before the call | 145 |
| Contact created the same day or later | 134 |

- Of the 445, 208 were answered calls of 60 seconds or more

### Cause: a CallRail integration filter
CallRail > Integrations > Integration filters > MTM Trailers > Calls tab. The "All other integrations" row, which covers HubSpot, only sends:
- 9 chosen numbers (MTM Chicago Area plus 8 more)
- First-time callers
- Calls longer than 30 seconds

| First-time calls over 30 seconds since May 26 | Reached HubSpot |
|---|---|
| Lines that still sync | 330 of 336 |
| Website, Website pool, East Coast - Paid, Rentals & Used, 4D, Eduardo, Carl and Bryan Byers' Marketing lines | 0 of 498 |

- **Not visible yet:** the full list of 9 numbers, and who set the filter. The calls changed on May 26 at about 10:40 am
- **Website pool history:** MJ deleted the original pool ("MTM Website") on September 15, 2026 because a customer's lienholder needed a static website number. Allie set up the new 20-number pool ("Website pool") on September 18, after Patty confirmed the deal had funded
- **The deletion did not start the problem:** MTM Website calls stopped syncing normally on May 26, almost 4 months earlier
- **Newer lines:** Eduardo, Carl, Bryan Byers, East Coast - Paid and Rentals & Used calls all start after Allie joined in March 2025. Their calls did sync before May 26. 4D calls start December 4, 2026
- **Google Ads has its own row:** Website pool, first-time callers, over 30 seconds
- **Ruled out:** none of the 108 HubSpot workflows deletes contacts or clears emails. From October 23 to December 23, no CallRail contact was deleted and no @call.com email was removed. Workflow 1775094699 only sets @call.com contacts to non-marketing
- **Fix saved December 23, 2026:** Allie added a separate HubSpot row with all numbers, all calls, any duration, all tags and all lead scores. The "All other integrations" and Google Ads rows are unchanged
- **Google Analytics 4:** Active since December 23, 2026. It had been Pending because the API secret was blank
- **Microsoft Ads:** reconnected December 23, 2026 under marketing@mtmbuilt.com, account Midwest Trailer Manufacturing LLC. It had been failing under an old Chicago Martech login
- **Google Analytics 4 filter row:** saved December 23, 2026. All numbers, all calls, any duration
- **Microsoft Ads filter row:** saved December 23, 2026. Website pool, first-time callers, greater than 30s, same as Google Ads
- **Confirmed working December 23, 2026:** a new caller at 10:54 am on Website pool, then Eduardo - Marketing. The contact was created within seconds and both calls were logged at 11:01 am, with one contact for the number
- **Older contact confirmed December 23, 2026:** a contact created December 10 called at 12:16 pm. The call was logged and no duplicate was created
- **First day:** all 6 finished calls from 10:54 am to 1:30 pm reached HubSpot. The 6 earlier that morning did not
- **Past calls:** don't assume the fix brings them in. The 445 may need to be added separately
