---
type: reference
status: active
tags: [hubspot, workflow, sales, lead-routing, territories]
created: 2026-12-21
updated: 2026-12-21
---

# HubSpot — Lead Assignment Workflow

**Workflow:** Lead Assignment — ID `1797044337`, portal 44009009. Status: **ON**.
**Link:** https://app.hubspot.com/workflows/44009009/platform/flow/1797044337/edit

## How routing works
- Enrolls on new-trailer form submissions (Gravity Forms Trailer Inquiry, Demand Gen forms and others)
- If the contact has no owner, step 4 branches on **State/Region** (`state`, two-letter codes)
- A state in no branch falls to **None met**, which assigns the contact to Allie. That is why unassigned-state alerts reach Allie
- Tasks go to queue 12103186 "Inbound Leads Follow-Up"

## Territory branches (as of 2026-12-21)

| Branch | Owner | States |
|---|---|---|
| North/Northwest Territory | Carl Puetz | MN WY OR MT WA CO SD WI ND NE OH ID MI UT |
| Northeast Territory | Bob Nason | DE NY VA PA CT MA RI MD ME NH NJ VT WV DC |
| Eduardo's Territory | Eduardo Benitez | TX IN KS NM |
| Bryan's Territory | Bryan Byers | MO MS FL AL KY SC AR LA NC IA AZ TN **GA** OK CA **NV** |
| None met | Allie Mikenas | everything else |

## States in no branch (fall to Allie)
- IL: on purpose. Allie assigns Illinois leads by hand (Chicago vs. rest of state)
- AK, HI, plus any blank or misspelled state

## Change log
- **2026-12-21:** Added **GA** to Bryan's Territory. Georgia contacts were falling to None met and alerting Allie. Applies to new enrollments only; past GA contacts keep their current owner.
- **2026-12-21:** Added **NV** to Bryan's Territory. Nevada leads go to Bryan Byers for now. Illinois stays out of the branches on purpose.

## Planned changes
- **Nevada → Eduardo Benitez.** The plan is to move NV into Eduardo's territory. When it's official, move NV from Bryan's Territory to Eduardo's Territory in step 4.

Related: [[HubSpot — Lead Assignment (Rental & Used) Workflow]], [[Build a Trailer Lead Routing (Xait to HubSpot)]]
