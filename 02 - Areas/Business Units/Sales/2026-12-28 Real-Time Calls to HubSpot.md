---
type: project
status: in progress
created: 2026-12-28
area: Sales & HubSpot
tags: [callrail, hubspot, automation, design-note]
---

# Real-Time Calls to HubSpot

Brief: [[15 - Real-Time Calls to HubSpot]]

**Status 12/28:** research done, test version being built in `~/mtm-calls-to-hubspot/`. Nothing is live. Nothing in CallRail or HubSpot has been changed.

## Confirmed so far

### CallRail account (checked 12/28)

| Item | Finding |
|---|---|
| Plan | Call Tracking Intelligence Advanced, $185 a month before extra usage |
| Last invoice | $263.16 on Nov 28, 2026 |
| API calls included | 1,500 a month, 0 used so far this billing period |
| Transcript on a call | None shown on the call opened (Website pool, 12/28). Recording is there |
| Website pool recordings | Working on 12/28 calls |
| Webhooks and API keys | Both listed as available. Nothing was created |

### Timing
- 16 of 16 CallRail calls from 12/23 to 12/28 were logged in HubSpot 5.1 to 6.2 minutes after hang-up.
- CallRail's API documentation: the after-call notice waits for the recording, for up to 20 minutes, then fires anyway. Failed notices are not sent again. https://apidocs.callrail.com/

### One call can make two CallRail records
- A Website pool call passed to a rep shows up once on Website pool and again on the rep's line.
- Nov 1 to Dec 22: 558 records were about 440 real calls.
- About 360 of those ran 30 seconds or longer, about 1,350 minutes in total.
- The tool has to merge these, or one caller gets two summaries and two tasks.

### Rules that shape the build
- CallRail transcripts through its API need Premium Conversation Intelligence since May 21, 2026. https://apidocs.callrail.com/
- HubSpot sets contacts created by an API to non-marketing by default. https://knowledge.hubspot.com/records/default-marketing-statuses-for-created-contacts
- HubSpot only transcribes calls tied to users with a paid Sales or Service seat, and only WAV, FLAC or MP4 audio. CallRail recordings are MP3.
- HubSpot stopped allowing new legacy private apps on Oct 26, 2026. A new connection needs a Service Key (public beta).

## Still to do
- Build and run the test on past calls
- Score it against the reviewed callers
- Costs, go-live stages, sample records, page for Allie
