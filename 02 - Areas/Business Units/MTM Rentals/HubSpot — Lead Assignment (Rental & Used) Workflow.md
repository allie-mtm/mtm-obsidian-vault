---
type: reference
status: active
tags: [hubspot, workflow, rentals, used-trailers, lead-routing]
created: 2026-11-20
updated: 2026-11-20
---

# HubSpot — Lead Assignment (Rental & Used) Workflow

**Workflow:** Lead Assignment (Rental & Used) — ID `1797039726`, portal 44009009 (MTM Trailer Mfg). Status: **ON**.
**Link:** https://app.hubspot.com/workflows/44009009/platform/flow/1797039726/edit

## What it does
- **Enrolls contacts when:** Inquiry Type changes to Rental or Used, **or** they submit the *Rental Form* or *We Buy Used* form. Re-enrollment on.
- Skips anyone assigned in the last 24h, branches on whether a contact owner is known, sets owners, then creates a follow-up task ([[Ken Mecum|Ken]]).
- **Four Create task actions:**

| Step | Task title | Branch | Assigned to |
|---|---|---|---|
| #9 | New Rental Inquiry – Follow Up | Owner known → Rental | Secondary contact owner |
| #10 | New Used Trailer Inquiry – Follow Up | Owner known → Used | Secondary contact owner |
| #11 | New Rental Inquiry – Follow Up | Owner unknown → Rental | Contact owner (not confirmed) |
| #12 | New Used Trailer Inquiry – Follow Up | Owner unknown → Used | Contact owner |

## 2026-11-20 — Customer comments added to the tasks
**Change:** In all four task actions, the notes now include the lead's form comment:

> A new Used *(or Rental)* trailer inquiry has been assigned to you.
> Customer comments: *{{ enrolled_object.message }}*
>
> Please review the contact and complete the initial outreach.

**Why:** Leads use the form's **Questions** box to leave info for the sales rep, but it wasn't reaching Ken's task. Example: Mauricio Ortiz (used trailer inquiry, 11/19 evening) left a trade-in note, and his task came through blank. Allie pasted the comment in by hand.

**Key fact:** The form's **"Questions"** box saves to the HubSpot contact property **Message** (internal name `message`). In HubSpot, look for *Message*, not "Questions."

**Notes:**
- The value is pulled **when the task is created**. If a lead resubmits a minute later (Mauricio did, adding "Interested in a 22 footer aluminum trailer"), the later text won't be in the task. Check the contact record.
- If the Questions box is empty, the task just shows "Customer comments:" with nothing after it.
- Existing tasks were not changed; only new ones get the line.
- No live task has been checked yet. The first Rental/Used inquiry after 11/20 is the real test.
- Edited in the workflow editor (revisions 25–28). Verified all four saved bodies afterward.
