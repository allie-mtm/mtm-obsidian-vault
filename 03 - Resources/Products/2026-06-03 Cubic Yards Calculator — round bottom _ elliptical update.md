---
granola_id: 8d75b6fe-6268-4838-a958-8d99599e54b1
title: Cubic Yards Calculator — round bottom / elliptical update
type: note
created: 2026-06-03T19:00:56.786Z
updated: 2026-06-04T13:44:44.986Z
attendees:
  - nick@mtmbuilt.com
transcript: "[[_Granola Inbox/Transcripts/2026-06-03 Cubic Yards Calculator — round bottom _ elliptical update-transcript.md]]"
scrubbed_on: 2026-12-21
scrubbed_against: 2026-06-04T13:44:44.986Z
scrubbed_removed: 1
---
### Cubic Yards Calculator Development

- Adding round bottom and elliptical trailer options to existing calculator
	- Round bottom: true rounded geometry
	- Elliptical: box with rounded bottom corners (20 inch radius)
	- Aluminum box: requires doghouse volume removal
- Interior width specifications confirmed:
	- Round bottom: 102" interior
	- Elliptical: 96" interior
	- Aluminum box: needs verification (93" vs 96" exterior)
- Slope configurations:
	- Slope back: 19 degrees
	- Straight back: vertical
	- Height and length remain user-selectable/editable

### Technical Implementation Details

- Using Claude Opus 4.8 for coding assistance
	- Previous versions (4.6/4.5) had accuracy issues
	- Current version more reliable but requires more convincing
- Calculator structure:
	- 9 total shapes converting to cubic yards
	- Clean headline display: “Tub capacity = [X] cubic yards”
	- Hide raw box volume calculations
- Volume adjustments needed:
	1. Aluminum boxes: 2% volume reduction for doghouse (industry standard)
	2. Elliptical/round bottom: add slope front end calculations
	3. All calculations approximate for customer planning purposes

### Next Steps

- Allie to test calculator preview and identify number discrepancies
- Send functional version via Google Drive (must download to computer to work)
- Schedule follow-up to review accuracy against existing EPA/TEA chart
- Verify aluminum box interior width specifications
- Embed final calculator into HubSpot landing page template

Chat with meeting transcript: https://notes.granola.ai/t/4b8a9ba8-ab46-46f3-97bb-76cfe3641d27
