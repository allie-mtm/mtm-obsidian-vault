---
type: project
status: ready
created: 2026-12-23
outcome: A clean audience count and an email draft ready for Allie's January 4 work block
deadline: 2026-12-30
area: Email & HubSpot
tags: [project-brief, hubspot, email, list-cleanup]
---

# 12 - Re-Permission Email

## Goal
Have the "Still want to hear from MTM Trailers?" email ready to review, with a verified list of who gets it.

**Decision it supports:** who stays a marketing contact before the February 1 HubSpot billing date.

**Allie's work block:** Monday, January 4 at 9:00am. This needs to be ready by December 30, since Allie is off December 31.

## What we know
- **Planned audience:** about 3,032 marketing contacts in "Unengaged contacts-1" (list 126) who are not customers, were created more than a year ago, and have had no rep contact or site visit in 12 months
- **List 126:** 11 or more sends with no open, or 16 or more sends
- **After the email:** anyone who doesn't respond is set to non-marketing before February 1
- **Exclusions:** Master Marketing Exclusions (list 1014)
- Workflow 1718905192 already sets list 126 members to non-marketing at the next renewal. Check whether it is on and how it affects this plan before anything else.
- Marketing Request Desk: request #29

## Questions to answer
1. What is the exact count today after every filter and exclusion?
2. How many are marketable, not opted out and not bounced?
3. Does the existing workflow make some of this unnecessary, or get in its way?
4. What counts as "yes, keep me": a click, a form, a reply? Opens aren't reliable.
5. What does mailing a cold list risk for our sender reputation, and should it go in batches?
6. How much would the cleanup save at renewal?

## Sources
- `02 - Areas/Paid Media/HubSpot — Master Marketing Exclusions.md` (read the cleanup section and the workflow tables)
- HubSpot portal 44009009: lists 126 and 1014, workflow 1718905192, `query_crm_data` for counts
- `Copy Voice & Standards.md`
- Claude memory notes: ChatGPT writes the copy, email builds, coded template tags, and the welcome email style
- Public: HubSpot help pages on marketing contacts, renewal timing and re-engagement emails

## How to run it
1. Rebuild the audience step by step and show the count after each filter.
2. Spot-check 20 contacts by opening their records. Look for customers, open deals and recent rep activity.
3. Confirm in HubSpot's own documentation when a change to non-marketing takes effect.
4. Prepare the copy brief: one job, one button, plain subject line. Then follow the usual copy process.
5. Write the send plan: batches, days, how "yes" is recorded, the date non-responders change, and how to undo it.
6. After Allie approves the copy, build the email in HubSpot as a draft with no recipients.

## Deliverable
- **Plan note:** `02 - Areas/Paid Media/`, dated, with the audience table and send plan
- **Copy:** two subject line options and one body, for approval
- **HubSpot draft:** only after Allie approves the copy

### Artifact
Follow the artifact rules in `00 - Start Here.md`.
- **Top of the page:** the audience shrinking at each filter to the final count
- **Each item that opens:** one filter, decision or send step
- **Filters:** step, needs approval or ready
- **Note:** Counts only. No contact names or emails.

## Limits
- Don't send, schedule or add recipients.
- Don't change any contact's marketing status, list or workflow.
- Customers, dealers and people talking to a rep stay out.
- No discount or promo as bait.

## Ask Allie (phone)
1. What should count as staying? **A)** Clicking the button **B)** Clicking or visiting the site **C)** Any open. *Default: A*
2. How many emails? **A)** One **B)** One plus a reminder a week later. *Default: B*
3. Who is it from? **A)** MTM Trailers **B)** You **C)** Brian. *Default: A*

## Done when
- The audience count is verified and spot-checked
- The workflow question is answered
- Allie can open the note January 4 and approve in a few minutes
