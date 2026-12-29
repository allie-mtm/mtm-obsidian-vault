---
type: project
status: waiting on Allie
created: 2026-12-29
area: Sales & HubSpot
tags: [hubspot, callrail, sales, reporting]
---

# Weekly HubSpot Update Report

Brief: [[16 - Weekly HubSpot Update Report]] · How to run it: [[03 - Resources/Workflows/Weekly HubSpot Update Report|Weekly HubSpot Update Report]] · Page: [Weekly HubSpot update report](https://claude.ai/artifact/ANPb7onnDtdTPGC5TPrkmg)

## Answer
- **It works and can go out Friday, January 8.** Nothing has been sent, and nothing in HubSpot has changed.
- **A normal week is about 4 names across the whole team.** The test weeks ranged from 1 to 10.
- **Expect more in January.** Website pool and Rentals & Used calls weren't recorded until December 23, so they aren't in that number.
- **Someone still has to check the list before it goes out.** In a month the rules had never seen, 3 of 20 names were wrong.

## Decisions for Allie

| # | Decision | Suggested |
|---|---|---|
| 1 | Send time | Friday morning, before the 9:00 HubSpot block |
| 2 | Form leads still marked New | Leave out. There were only 0 to 2 a week |
| 3 | A week with one or two names | Send it anyway |
| 4 | The 157 people on the December call-back list | Leave off. Brian already has them |
| 5 | When the next step was with Ken | Remind the rep who took the call, and say the next step was with Ken |
| 6 | One waiting time for this and project 15 | One week, as decided December 23. Project 15 suggests 1 business day, then 3 more |
| 7 | Sending by itself | Not yet. Wait for a few weeks with no wrong names |

## Who goes on
- A trailer buyer called, and the call is at least one full day old
- The contact is missing, or it has no owner, no lead status, or only a caller ID name

**Changed from the brief:** a contact with an owner, a status and a real name stays off, even with no note since the call. In the test weeks that was 15 callers, mostly existing customers. Listing them would feel like nitpicking.

## Who stays off
- Parts, service, vendors, wrong numbers and existing orders
- Anyone owned or quoted under another phone, name or company
- Callers returning a rep's call

## How long to wait
- When reps logged something after a buyer called, 73 of 85 did it within 2 days
- Friday's report covers calls through Wednesday, so every rep gets at least one full day

## Test results

| Friday | Buyers who called | On the report |
|---|---|---|
| Nov 6 | 12 | 2 |
| Nov 13 | 24 | 10 |
| Nov 20 | 15 | 3 |
| Nov 27 | 15 | 2 |
| Dec 4 | 13 | 2 |
| Dec 11 | 16 | 6 |
| Dec 18 | 22 | 4 |
| Dec 25 | 17 | 1 |
| **Total** | **134** | **30** |

- Calls from November 2 to December 22, recorded lines only
- No rep had more than 6 in a week. Most weeks it was 0 to 2 each

### Wrong names

| Test | Names | Wrong |
|---|---|---|
| October, before any fixes from it | 20 | 3 (15%) |
| November and December, first try | 33 | 4 (12%) |
| October, after fixes | 19 | 2, both marked "look at this first" |
| November and December, after fixes | 30 | 1, marked "look at this first" |

- **Use the 15% as the honest rate.** The "after fixes" numbers come from the same weeks the fixes were made on
- **What was wrong:** quoted under another contact or company, an existing customer picking up a loaner, someone returning Ken's call, and someone pricing a private sale
- Claude checked every name against its transcript and HubSpot. Allie hasn't marked them

### Paths tested
All 16 tests pass, using made-up callers. They cover action taken, no action, rep says handled and no rep on the call.

## What happens after a reminder

| What HubSpot shows a week later | Where it goes |
|---|---|
| A call, note, email, quote or completed task by a person | Off the list |
| Rep replied "handled" | Off the list |
| Owner or status filled in, but nothing logged | Allie, to ask the rep |
| The reminder's own task ticked off, but nothing on the contact | Allie, to ask the rep |
| Nothing | Brian Anderson, once |
| No rep was on the call | Brian Anderson, to assign |

- Another call from the customer doesn't count as rep action. Neither do automatic workflow tasks.

**Will reps wait for the report?** Can't tell yet. The one-day wait and the note to Brian both work against it. If the weekly count climbs instead of falling, that is the sign.

## Weekly or only when there are enough names?
Weekly. Waiting for a pile means older leads, and most reps would see only one or two names.

## What can run by itself

| Step | Who | Time | Cost |
|---|---|---|---|
| 1. Export recordings and call log from CallRail | Allie | About 10 minutes (estimate) | None |
| 2. Transcribe | Claude | A few minutes (estimate) | About $1 to $2 a week in Deepgram credit |
| 3. Sort calls, check HubSpot, write drafts | Claude | About 2 minutes | Claude plan usage |
| 4. Check the marked names | Claude, then Allie | About 5 minutes (estimate) | None |
| 5. Gmail drafts and HubSpot tasks, after Allie approves | Claude | A few minutes (estimate) | None |
| 6. Send | Allie | 2 minutes (estimate) | None |

- **Transcribing:** recorded calls averaged about 140 minutes a week, or about $0.91. The new lines could double it.
- **Automatic email to reps:** the current setup only reaches Allie. Resend needs a domain MTM Trailers controls to be [verified first](https://resend.com/docs/dashboard/domains/introduction), which takes a DNS change. Its free plan allows [100 emails a day](https://resend.com/docs/knowledge-base/account-quotas-and-limits).
- **Keep the check by a person** until a few weeks go out with no wrong names.

## Once project 15 is running
- Steps 1 to 3 go away
- Callers arrive with a real name, owner, status and task, so this list should shrink to people who still haven't had a call back
- Only one of the two should send reminders

## What it can't see
- Calls and texts on a rep's own phone
- Changes made in HubSpot after the nightly backup, about 2:40 am. Claude checks the final names live before drafting
- Calls with no transcript. The report says how many weren't checked

## Sample: reminder to a rep
From the Friday, December 18 test. Not sent.

> **Subject:** Quick HubSpot check: 2 callers to follow up with
>
> Hi Bryan,
>
> These 2 callers may have been missed. Could you reach out if you haven't yet, then update HubSpot?
>
> **Greg Kern** 309-635-6871 [Open in HubSpot](https://app.hubspot.com/contacts/44009009/record/0-1/50793280850)
> Called Dec 16: Aluminum 30 ft quarter frame end dump for stockpiling; asked about new price and a three-year lease. Also mentioned a used one
> The next step was with Ken. Please check that it happened.
> Needed in HubSpot: owner, lead status, real name, a note on where it stands
>
> **Blaine Spitler** 217-251-6687 Not in HubSpot yet
> Called Dec 14: 26 to 28 ft steel end dump, probably quarter frame, with arm tarp; pricing on both new and slightly used
> Needed in HubSpot: a new contact, a note on where it stands
>
> Already handled by phone or text? Reply "handled" with the name and I'll take it off.
>
> Anything still open next Friday goes to Brian Anderson so nobody gets lost.
>
> Thanks,
> Allie

- A third caller, Daniel Eggers, was taken off in the check. They asked for a trailer MTM Trailers doesn't build and ended the call.

## Sample: HubSpot task
Text only. None was created.

| Field | Value |
|---|---|
| Title | Follow up with Greg Kern: may have been missed |
| For | Bryan Byers |
| Due | One week after the reminder |
| Contact | [Open in HubSpot](https://app.hubspot.com/contacts/44009009/record/0-1/50793280850) |
| Note | Called Dec 16 from 309-635-6871. Aluminum 30 ft quarter frame end dump for stockpiling; asked about new price and a three-year lease. The next step was with Ken Mecum. Reach out if you haven't, then add owner, lead status, real name, a note on where it stands. |

## Sample: note to Brian Anderson
**Sample only. No reminder was really sent.** It shows callers from the December 11 test who still had no update on December 18. All five are also on the December call-back list.

> **Subject:** 5 callers with no HubSpot update yet
>
> Hi Brian,
>
> 5 callers from an earlier reminder still have no update in HubSpot. They may have been handled by phone or text, which HubSpot doesn't show.
>
> **Bryan Byers**
> - **Joseph, DMV Farm Trucking** 318-498-0640. Called Dec 8: used quarter frame end dump. The next step was with Ken Mecum. Reminder sent Dec 11. No update found since.
> - **Jonathan Frink** 812-798-6161. Called Dec 3: four-axle frame end dump, rental or purchase. The next step was with Ken Mecum. Reminder sent Dec 11. No update found since.
>
> **Carl Puetz**
> - **Charlie Mumford** 937-308-0727. Called Dec 4: used four-axle with short sides. The next step was with Ken Mecum. Reminder sent Dec 11. No update found since.
> - **Jeff, Jato Group** 330-350-0210. Called Dec 4: end dump for a customer hauling bulk road salt. Reminder sent Dec 11. No update found since.
> - **Henry Timmerman** 419-852-1846. Called Dec 3: used 2015 East 34 ft. Reminder sent Dec 11. No update found since.
>
> Thanks,
> Allie

- The sixth caller that week, Randy Davis, came off by themselves: Carl quoted them December 14.

## Sample: tracking list

| Caller | Rep | Reminder | A week later | To Brian |
|---|---|---|---|---|
| Joseph, DMV Farm Trucking | Bryan Byers | Dec 11 | No update found | Dec 18 |
| Jonathan Frink | Bryan Byers | Dec 11 | No update found | Dec 18 |
| Charlie Mumford | Carl Puetz | Dec 11 | No update found | Dec 18 |
| Jeff, Jato Group | Carl Puetz | Dec 11 | No update found | Dec 18 |
| Henry Timmerman | Carl Puetz | Dec 11 | No update found | Dec 18 |
| Randy Davis | Carl Puetz | Dec 11 | Quoted Dec 14 | No |
| Keith Bowman | Bryan Byers | Dec 4 | Now has an owner and status, nothing logged | No, Allie asks first |

## Also noticed
- **Bill Rowe is on the December call-back list, but Bob Nason looks to be working them already.** There's a "WC Rowe 26STFF" quote from October 13, the day they called, filed under a contact named Jeff Barry. The Bill Rowe contact (WC Rowe Corp) is Bob's.

## Files
- Tool: `~/mtm-weekly-hubspot-report/` with a README
- Samples: `output/practice-2026-12-18/` in that folder
