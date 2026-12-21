---
granola_id: 3fc32005-984d-485c-98a3-8ff88e89a6c0
title: Review CAD Files to be Uploaded to Warranty/Repair Online Store
type: note
created: 2026-07-23T18:30:56.835Z
updated: 2026-07-24T14:45:35.798Z
attendees:
  - nick@mtmbuilt.com
  - drake.s@mtmbuilt.com
transcript: "[[_Granola Inbox/Transcripts/2026-07-23 Review CAD Files to be Uploaded to Warranty_Repair Online Store-transcript.md]]"
scrubbed_on: 2026-07-25
scrubbed_against: 2026-07-24T14:45:35.798Z
scrubbed_removed: 2
verified_on: 2026-07-25
verified_against: 2026-07-24T14:45:35.798Z
verified_changes: 0
---
## Private Notes

what warranty issues see the most on 

Add uptime club status to the app under warranty claims

## Enhanced Notes

### Warranty Data and Tracking

- No formal digital warranty database exists yet; Drake keeps physical files and some records in Acumatica
- Acumatica warranty data accessible via production order data report, filtering by order type “WR”
	- Also useful: account 25.90 (accrued warranty) captures all warranty spend whether work order or parts
	- Data only goes back to 2025; older records are physical
- Goal: classify warranty issues into four buckets with dollar values attached
	- Product engineering issues
	- Manufacturing/build quality issues
	- Vendor/OEM part issues
	- Customer misuse
- ABS valves flagged as a high-volume warranty item; latch failures also spiking (4-5 in the last week)
	- Joel investigating latch issue: suspects greaseless bushings coming out
- Vanguard hub oil leak case: all four hubs leaking, traced to vendor; call with Vanguard technical rep requested

### Warranty Claims Intake (Uptime Club App)

- Existing claims portal in the Uptime Club app reviewed; not yet in active use by Drake
- Portal captures: customer info, issue description, submission date, approval date, status (open/close), 72-hour response target
	- Image upload tested and confirmed working; Cloudflare auto-backup in place
	- Export function built for users without Cloudflare access
- Plan: Drake to start logging warranty claims in the portal now as a trial to surface gaps and missing fields
	- What warranty issues we’re seeing the most: key question to answer with this data
	- Add Uptime Club member/non-member field to warranty claims in the app
		- For now: note membership status in internal notes field until the field is built out
- Longer-term vision: customer-facing intake form (name, contact, issue, photos) as a lead-form-style entry point on the website
	- Internal version retains full detail; customer version is simplified
	- Tie resolved invoice/order to the claim on close-out

### Parts Store and Engineering Portal

- Parts store (Shopify) pushed to Q4; CAD file upload review deferred accordingly
- Engineering portal demoed: 3D/2D print viewer pulling latest files from Acumatica
	- Shop floor team already using it; measurements/snap tool not yet built but requested
	- Parts catalog view shows part number and price; no proprietary info exposed
- Public-facing version discussed, modeled on John Deere parts catalog
	- 3D viewer potentially shareable publicly; 2D prints should stay gated
	- VIN/serial number lookup to pull exploded views and BOM: identified as long-term goal, ~5 years out
- Non-commonality across trailer years is a current barrier to a full parts catalog
	- Trailers stabilizing in spec, which helps; aluminum proliferation options also mapped in the portal

### AI Workflow and Obsidian Setup

- Granola syncs to Obsidian automatically; Claude then runs a daily pass to improve accuracy and strip personal context from transcripts
- Approved copy from Google Sheets syncs to Obsidian on a Monday/Thursday automation (status-based filter, not full sheet)
- Claude terminals used as parallel “coworkers”: multiple instances running separate workstreams simultaneously
	- Remote control via terminal allows phone alerts when away from desk
- Download logging automation set up: any file downloaded to either machine is recorded in Obsidian as a backup log
- Screen-record-and-replay feature noted as a new Claude release (last 48 hours); flagged as useful for ad account workflows
- Ad account API access (Meta, TikTok, LinkedIn) started but not prioritized; goal is to replace tools like Supermetrics (~$100-150/mo)

### Next Steps

- Start logging warranty claims in the Uptime Club portal (Drake)
- Add Uptime Club member/non-member field to warranty claims app
- Compile base warranty dataset from Acumatica (Drake)

Chat with meeting transcript: https://notes.granola.ai/t/d1f0efa3-da3c-4657-88b7-5fa3c164915e
