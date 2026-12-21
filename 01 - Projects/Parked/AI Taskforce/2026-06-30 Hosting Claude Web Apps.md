---
granola_id: af48f460-bcda-41bd-b47f-67b1edf0dced
title: Hosting Claude Web Apps
type: note
created: 2026-06-30T15:02:08.404Z
updated: 2026-06-30T16:31:16.132Z
attendees:
  - mjleman@mtmbuilt.com
  - nick@mtmbuilt.com
transcript: "[[_Granola Inbox/Transcripts/2026-06-30 Hosting Claude Web Apps-transcript.md]]"
scrubbed_on: 2026-12-21
scrubbed_against: 2026-06-30T16:31:16.132Z
scrubbed_removed: 4
---
### MES Web App Architecture Decisions

- Two-portal structure agreed: main app at mtmmes.com, manager reporting at mtmmes.com/reporting
- Separate passwords for each portal (not a single shared login)
- Kiosk submissions (shop floor labor hours) logged by a small PC-side program
	- Input is not from Acumatica; users log hours directly in the app
	- Current MVP saves to a spreadsheet; will migrate to a proper database
- Acumatica integration is read-only via API (no writes back to Acumatica)

### Cloudflare Deployment

- App bundled and uploaded to Cloudflare Workers & Pages
	- Deployed successfully under “MtmES pages” project
	- Domain (mtmmes.com) to be assigned to the project separately from the app itself
- Database: moving from spreadsheet to Cloudflare D1 (SQL)
	- Starting fresh rather than importing old labor data
	- Scope confirmed: build labor database (D1) + shop floor kiosk integration
- Skipping staging environment; going straight to production
- Iteration path post-launch: app changes redeploy via Cloudflare; database changes handled separately

### Troubleshooting and Next Steps

- Got stuck on Cloudflare account/multi-user access ([[03 - Resources/People/Leadership/MJ Leman|MJ]]’s vs. [[03 - Resources/People/Leadership/Nick Ballard|Nick]]’s account context unclear)
- Logo still needs correct handling (transparent background, text overlay)
- Session ran out of time mid-deployment; still troubleshooting at close
- Two o’clock meeting in the conference room (Texas trip + other topics)
- Need to schedule time to get deployment over the finish line

### Next Steps

- Finish Cloudflare deployment and password configuration
- Resolve multi-account access issue in Cloudflare
- Build D1 labor database and connect shop floor kiosk endpoint

Chat with meeting transcript: https://notes.granola.ai/t/a7846a0b-b2e4-4086-8489-68a65a8c9a7b
