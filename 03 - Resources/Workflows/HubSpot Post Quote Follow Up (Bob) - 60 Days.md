---
type: workflow
status: on-hold
created: 2026-12-18
last_confirmed: 2026-11-19
tags: [hubspot, workflow, sales, bob-nason, post-quote]
---

# HubSpot Post Quote Follow Up (Bob) - 60 Days

**Purpose:** Sends Bob Nason's follow-up email 60 days after a deal enters Quote Sent. Built 2026-11-18 as a clone of Eduardo's workflow.

**Status:** ON HOLD since 2026-11-19. Workflow is OFF. Email is unpublished.

## IDs

| Piece | Value |
|---|---|
| Workflow | "Post Quote Follow Up (Bob) - 60 Days" |
| Workflow ID | 1929658714 |
| Workflow state | OFF |
| Cloned from | "Post Quote Follow Up (Eduardo) - 60 Days", wf 1852798258 |
| Quote Sent stage (New Trailer) | 123366458 |
| Deal owner, Bob | 75813536 |
| Email | "Post Quote Follow Up From Bob" |
| Email content ID | 227885273453 |
| Email object ID | 607838069625 |
| Email state | AUTOMATED_DRAFT (unpublished) |
| Email subject | Quick Question on the Trailer Quote |
| Signature phone | 617-533-0725 (CallRail) |

## How it works

### Trigger

- Date entered Quote Sent (New Trailer, stage 123366458) is known.
- AND deal owner is Bob (75813536).

### Delay

- Wait until 60 days after the Date entered Quote Sent.

### Exclusion branch

Branch name: "Excluded - Won, Lost (reasons), Dealers". A deal is excluded when any of these is true:

- Closed Won (New Trailer).
- Closed Lost with one of these reasons: Financing|Unqualified, Chose Alt Quote, Competitor Price/Features, Bought Used, Quality Concerns.
- Associated contact Dealer = Dealer.
- Associated contact Dealer Customer = Yes.

All other deals: send the email to all associated contacts.

### Signed Order deals

- Signed Order deals are intentionally NOT excluded.
- Reason (Allie): people ghost after signing, so this is a touch point. After 60 days a signed order is in default.

## Email

- Copy is Bob's own, verbatim, with two changes.
- The placeholder became "build slots, pricing and lead times".
- The typed "Bob Nason / MTM Trailers" under "Thank you," was dropped because the signature card shows it.
- Signature uses CallRail number 617-533-0725 (Allie's call).
- Address fixed to Kentville.

## On hold (2026-11-19)

- Allie paused the whole project until Bob thinks through his process and the automation logic.
- No changes to the workflow or the email until Allie brings it back.
- Bob's answers may reshape the logic, not just add exclusions.

## Open items (pinned 2026-11-18)

- Bob approves the email and the workflow. Bob may add more exclusions.
- Bob picks the backlog range. Allie wants about 3 to 4 months, not the whole backlog.
- To apply the backlog range: add the trigger condition "Date entered Quote Sent is after [cutoff]", then enroll existing deals at turn-on.
- Publish the email and turn on the workflow only after Allie says go.
- An older automated email exists, titled "Post Quote Follow Up From Brian Anderson - Bob'…" (Feb 16, 2026). It was flagged and left untouched.

### Backlog counts as of 2026-11-18 (including Signed Order)

| Range | Deals |
|---|---|
| 3 months | 55 |
| 4 months | 80 |
| 6 months | 154 |
| Already queued (under 60 days) | 86 more |
| Whole backlog | about 759 (not to be used) |
