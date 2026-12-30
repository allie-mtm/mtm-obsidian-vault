---
type: project
status: waiting
tags: [hubspot, xait, workflow, lead-routing, sales, configurator]
created: 2026-12-30
updated: 2026-12-30
---

# Build a Trailer Lead Routing (Xait to HubSpot)

**Goal:** website Build a Trailer quotes match or create their contact, go to the right rep, and create the follow-up task without hand work.

**Status:** Waiting on IT. Ticket submitted 2026-12-30. Do not build until IT replies.

## Pick up here

1. Read IT's reply. Is the email syncing to the deal, or is there a cost or a blocker?
2. Check that a new configurator deal has **Website Configurator Email** filled in.
3. Answer the open questions below.
4. Build the workflow switched OFF, test it on one deal, then get Allie's OK to switch over.

If IT can't do the sync, use the fallback plan below.

## The problem

- Configurator deals reach HubSpot with no contact and no email.
- Allie looks each one up in Xait, then matches or creates the contact by hand.
- The email exists in Xait as `QuoteContactEmail` (Quote Detail). It is not mapped to HubSpot.
- The Lead Assignment workflow can't catch these. It enrolls contacts on form submissions, and these arrive as deals.
- Volume: about two a week.

## What was asked of IT

- Sync `QuoteContactEmail` to the deal property `website_configurator_email`
- Find out why Xait stopped creating contacts, and whether it can be turned back on
- Find out what it takes to move the integration from Bill Barlas's login to an MTM login
- Keep Bill's HubSpot and Xait users active until then, so the sync doesn't break
- Confirm any vendor cost with Allie first. MTM no longer really works with Quick2Bid because of cost

## Done

- 2026-12-30: created deal property **Website Configurator Email** (`website_configurator_email`, single-line text). Empty on all deals.

## Workflow to build

Deal-based. It replaces "Re-assign website configurator deals to Allie".

1. **Trigger:** Website Configurator Email is known. A trigger on first name can fire before the email arrives.
2. **Wait** about 10 minutes, in case Xait attaches a contact itself.
3. **Match** an existing contact by email and link it to the deal.
4. **Create** the contact if there is no match: name, email, phone, state, lead source "Web Configurator".
5. **Assign:** an existing contact's owner gets the deal. Otherwise use the state map in [[HubSpot — Lead Assignment Workflow]]. IL, blank and unmapped states go to Allie.
6. **Task** for the rep with trailer, price and phone. Queue 12103186 "Inbound Leads Follow-Up".
7. **Loop guard:** skip the task if the contact got one in the last 24 hours.

### Check while building

- Can a deal workflow create a contact and link it to the enrolled deal? HubSpot's help pages say workflows can create contacts, but this is not confirmed in our builder.
- HubSpot matching is exact and case-sensitive. Test an email typed with capitals.
- Do not match on phone. Numbers are stored in several formats.
- At switch-over, turn off workflow 1679892748 so it doesn't reassign deals to Allie.

## Open questions for Allie

- Should an existing contact's owner win over the state territory? Proposed: yes.

## Fallback if IT can't sync the email

1. Allie gets a task with a direct link to the Xait quote.
2. She pastes the email into Website Configurator Email.
3. The same workflow does the rest.

- Quote link pattern: `https://mtm.xaitcpq.net/quote/show/` + the deal's `xait_reference`
- Possible later step: a scheduled job on Allie's Mac that fills in the email
- The website can't capture the email. The configurator is a Xait window embedded in the page
- Another option is a short form before the configurator, but people would enter their details twice

## Reference

### HubSpot

| Item | Detail |
|---|---|
| Deals to Allie workflow | [1679892748](https://app.hubspot.com/workflows/44009009/platform/flow/1679892748/edit), ON. Trigger: Website Configurator First Name is known |
| Contacts to Allie workflow | "Re-assign website configurator Contacts to Allie", ON. Moves website leads owned by Bill Barlas to Allie |
| Lead Assignment workflow | [1797044337](https://app.hubspot.com/workflows/44009009/platform/flow/1797044337/edit), ON |
| Fields that already sync | `website_configurator_first_name`, `_last_name`, `_phone_number`, `_state_region`, `_preferred_language` |
| Integration name | XaitCPQ - Authentication from Xait |

### When Xait created contacts itself

| Period | Contacts created by Xait |
|---|---|
| Sept 2025 to Feb 16, 2026 | Yes |
| Feb 17 to June 29, 2026 | No |
| June 30 to Aug 5, 2026 | Yes |
| Aug 6, 2026 on | No |

The cause of the August stop is unknown.

### Duplicate deal loops

- Xait re-sent the same quote about every 5 minutes on Feb 25, June 9 and June 16, 2026.
- The February loop made 100 deals for one lead.
- Bill Barlas fixed the February and June 9 loops by turning off "Web Quote = 1" on the quote in Xait.
- The June 9 one was an older revision of an up-revised quote.
- No email confirms the root cause was fixed.

## Leads to handle by hand

Status as of 2026-12-30.

- [ ] **Earl Allen**, TX, $70,335.08. Xait quote Q18514, [HubSpot deal](https://app.hubspot.com/contacts/44009009/record/0-3/70338274934). Needs a new contact; goes to Eduardo Benitez. Email is on the Xait quote.
- [ ] **Homer Castor**, AR, $65,800.24, came in Oct 20. [HubSpot deal](https://app.hubspot.com/contacts/44009009/record/0-3/66515024758). No contact and still assigned to Allie. Arkansas is Bryan Byers.

Related: [[HubSpot — Lead Assignment Workflow]], [[hubspot-financing-deal-tag]]
