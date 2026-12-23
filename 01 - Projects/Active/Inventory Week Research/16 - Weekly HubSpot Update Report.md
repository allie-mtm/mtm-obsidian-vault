---
type: project
status: ready
created: 2026-12-23
outcome: A weekly report, ready for Allie to send the sales team, listing potential SQLs that still need updating in HubSpot
deadline: 2027-01-08
area: Sales & HubSpot
tags: [project-brief, hubspot, callrail, sales, reporting]
---

# 16 - Weekly HubSpot Update Report

## Goal
Build a short weekly report that shows each rep which potential SQLs haven't been updated in HubSpot, so they can call the person back and finish the record.

**The first version should be ready to send Friday, January 8.** Allie reviews and sends it.

**Decisions it supports:** what goes to the team each week, when, and how much of it can run by itself.

## Where this came from
Marketing Management with MJ, December 22:
- MJ suggested a weekly report that Allie sends out, like the status report Patty sends.
- It should not feel like an attack or extra busywork. A few in a month is nitpicky; about 60 in a year is a lot.
- MJ also raised waiting until the count reaches a certain level before sending it.
- Allie's concern: reps could start relying on the report instead of updating HubSpot themselves.
- Longer term, MJ wants the contact created and the rep alerted right after the call. That is project 15.

| Project | Job |
|---|---|
| [[15 - Real-Time Calls to HubSpot]] | Gets each caller into HubSpot right after the call |
| **16 - this one** | Catches what still wasn't finished by the end of the week |

## What we know
- **The call-back list for Brian Anderson was the one-time version of this.** It had 157 callers, grouped by rep with the most recent first. 26 last called in November or December, so a normal week may be only a few names.
- **CallRail calls reach HubSpot again as of December 23, 2026.** A contact now appears by itself, often with a caller ID name, a placeholder @call.com email and no owner. So "is there a contact?" no longer shows whether a rep did anything.
- From September 28 to December 22, 87 of 102 contacts created by CallRail had no owner.
- Website pool and Rentals & Used calls are recorded only from December 23, so earlier weeks undercount those lines.
- Calls and texts from reps' own phones don't show. A missing update doesn't mean nobody followed up.
- Reps often enter a caller as a new contact with a different name or number. That caused false matches before.
- The team already has two weekly touchpoints: "ACTION: Update HubSpot" Fridays at 9:00 am, and the Monday 9:00 am sales meeting.

## Starting definition of "needs an update"
Test this and adjust it.

**On the report:** a real buyer called, a fair amount of time has passed, and at least one of these is missing:
- An owner
- A lead status
- A real name instead of a caller ID name
- Any sign of a next step (note, task, quote, email or logged call)

**Left off:**
- Vendors, parts, service, wrong numbers and Cherry Tree Kitchens
- Anyone already being worked under another contact, phone, email or company
- Calls too recent for a rep to have reasonably entered

A low credit score or financing denial never takes someone off the list.

## Questions to answer
1. What counts as "needs an update", now that CallRail creates the contact by itself?
2. How long should a rep get before a caller goes on the report?
3. How many names would a normal week have had since November, in total and per rep?
4. How often would it wrongly list someone who is already being worked?
5. Is weekly right, or should it go out only when there are enough names?
6. Should it also cover form leads still marked New after several days?
7. How does it stay useful without reps waiting for it? For example, show what was cleared since last week and what is still open.
8. Which steps can run by themselves, and which need Allie?

## Sources
- `02 - Areas/Leadership & Strategy/MJ Weekly/2026-12-22 Marketing Management.md`, and the meeting transcript in Granola, 2:36 pm to 2:52 pm
- `02 - Areas/Business Units/Sales/HubSpot — Missed SQL Audit (2026 Leads).md` (rules, call-back list method, known gaps)
- [Customer Call-Back List - December 2026](https://docs.google.com/spreadsheets/d/1Ta2nvVFOMhpu_CBruBeCiAVk_HtWumXB8IvnfjfbAv4/edit), read only
- `~/mtm-missed-connected/`: `brian/` and `dec22/` scripts, to reuse the matching
- `~/Desktop/CallRail Transcripts/` and its call logs, through December 22
- `_Meta/Automations/hubspot-claude-weekly-check.md` (an existing Friday report, and why unattended jobs can only email Allie)
- `_Meta/Automations/marketing-breakage-check-plan.md` (normal call volume, and how fast calls reach HubSpot)
- Claude memory note: HubSpot missed-connected check
- HubSpot portal 44009009, `query_crm_data` only

## How to run it
1. Read the sources. Write down every matching rule and every mistake already corrected.
2. If project 15 has results, reuse its call sorting instead of building a second one.
3. Set the definition. Test it on each week from November 1 to December 22.
4. Check every name in the test weeks against its transcript and HubSpot. Search by phone, second phone, spoken name, company and email.
5. Report how many names each week had and how many were wrong.
6. Build the report from the last full week, with the message to the team.
7. Write the weekly steps, what each costs, and what could run by itself.

## Deliverable
- **Sample report:** a full example from a real week, ready to look at
- **For each caller:** name, phone, call date, what they wanted, what's missing, HubSpot link
- **Order:** by rep, most recent first, with unassigned callers in their own section
- **Team message:** short and friendly, written as help getting callers finished, with the one or two things to do
- **Repeatable tool:** its own folder in `~/` (not the vault), with a plain-language README and one command to run it
- **How-to note:** `03 - Resources/Workflows/`, written so someone else could run it
- **Test results:** names per week and the wrong-name rate

### Artifact
Follow the artifact rules in `00 - Start Here.md`.
- **Top of the page:** how the weekly report works, from call to finished record, and how many names a normal week has
- **Each item that opens:** one rule, test week or decision
- **Filters:** automatic or needs Allie, decided or open
- **Note:** use made-up callers on the page. Real names stay in the report itself.

## Limits
- **Nothing goes to the team until Allie sends it.** Drafts only, and no scheduled sends.
- Don't change HubSpot. Never mark someone Connected | Qualified from this report.
- Don't rank reps, score them or compare their counts. Say "no update found", never "missed" or "didn't follow up".
- Leave credit details, complaints and anything personal from a call off the report.
- **No new transcription without Allie's OK.** Test with existing transcripts. Say what a normal week would cost.
- Don't edit the call-back list, the review sheet or the Sales Performance sheet.
- Read `Copy Voice & Standards.md` before writing the team message.

## Ask Allie (phone)
1. Who gets it? **A)** Brian only at first, then the team **B)** The whole sales team from the start **C)** Each rep gets only their own names. *Default: A for the first two weeks*
2. When does it go out? **A)** Friday morning before the 9:00 am HubSpot block **B)** Friday afternoon **C)** Monday before the sales meeting. *Default: A*
3. What goes in it? **A)** Callers only **B)** Callers plus form leads still marked New. *Default: A, with B shown as an optional section*
4. What if a week has only one or two names? **A)** Send it anyway **B)** Hold them for the next week. *Default: A, with a short note*
5. Format? **A)** Email with the list in it **B)** Google Sheet with a link **C)** Both. *Default: A*

## Done when
- Allie could send the sample report without rewriting it
- Every name in the test weeks has been checked, and the wrong-name rate is stated
- The weekly steps are written, with the time and cost of each
- It is clear what changes once project 15 is running
