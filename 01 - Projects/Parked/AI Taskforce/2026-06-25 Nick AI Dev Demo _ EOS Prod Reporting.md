---
granola_id: fc01ebf8-e6b1-4f7b-a5d4-ad8be9ca9b13
title: Nick AI Dev Demo | EOS Prod Reporting
type: note
created: 2026-06-25T15:46:03.984Z
updated: 2026-06-25T16:11:48.067Z
attendees:
  - mjleman@mtmbuilt.com
  - nick@mtmbuilt.com
  - daniel@mtmbuilt.com
  - daniel.m@mtmbuilt.com
transcript: "[[_Granola Inbox/Transcripts/2026-06-25 Nick AI Dev Demo _ EOS Prod Reporting-transcript.md]]"
scrubbed_on: 2026-12-21
scrubbed_against: 2026-06-25T16:11:48.067Z
scrubbed_removed: 0
---
### Background and Motivation

- [[03 - Resources/People/Leadership/Nick Ballard|Nick]] built an AI-generated interactive web app using Claude, starting from five disconnected labor-reporting spreadsheets
- Went from zero to working prototype in two days, unplanned for Q2
- Goal: replace 4-5 fragmented spreadsheets across paint, finishing, tub, subs, fab, and chassis with a single plant-wide labor reporting system
- Three-layer architecture:
	- Single source of truth (database, currently Excel; full DB not yet built)
	- Web-based operator kiosk for logging time
	- Manager/supervisor reporting dashboard

### Operator Kiosk Interface

- Operators log in with employee ID, select work area (blind subs, chassis, warehouse, paint, mix model, etc.)
- Spanish language toggle available
- Hover tooltips on all buttons for guidance
- Time logging modes:
	- Start/stop job in real time
	- Retroactive time block entry (e.g., log a lost hour from earlier in the shift)
- Tracks productive work vs. downtime, flagged as value-added, necessary non-value-added, or rework
- Progressive bar chart shows operator’s logged hours vs. target (default 10 hrs, adjustable for half-days/overtime)
- Operators can also flag safety or quality issues directly from the interface
- Work order/unit/part number entry includes an Acumatica validation check
	- Need to define how to handle unit-level work where no part number exists (e.g., assembly work)

### Manager Reporting Dashboard

- Supervisors can view rolled-up plant-wide data or filter by work center/area
- Shows lost time, quality issues, safety flags, and operator reporting compliance
- Supervisors can also enter their own notes/observations
- Real-time alerting flagged as a key need:
	- [[03 - Resources/People/Leadership/Mark Lankford|Mark]] wants proactive nudges when equipment is down (e.g., welder down 15 hours, not just 15 minutes)
	- Mechanism for escalating to maintenance not yet designed

### Hosting and Production Deployment

- Currently runs locally on Nick’s machine; not yet in a production environment
- Options discussed:
	- Host on company server or existing platform (Nexus mentioned)
	- WordPress/HubSpot used for simpler tools but likely not right for an enterprise app
- Consensus: hosting is solvable; no need to figure it all out before piloting
- Near-term option: deploy locally on a kiosk machine in one work area to test with real operators before solving hosting

### Pilot Strategy and Longer-Term Vision

- Strong appetite to move forward; Mark described it as better than a prior enterprise system
- Suggested pilot: tub line (existing process, QA gap, no current labor reporting)
- Phased feature additions discussed:
	- Quality checklist (Nick already built one for aluminum line)
	- ERP integration (Acumatica) as a longer-term goal, not a blocker
- Standalone tool for 2-3 years is a valid interim state vs. tight ERP integration
- Broader takeaway: AI-assisted vibe coding dramatically lowers the cost and time to prototype enterprise tools

### Next Steps

- Resolve hosting and deployment path for production use (Nick)
- Pilot the app on the tub line as a local deployment (Nick)
- Design the supervisor alert and escalation mechanic
- Add unit/work-order flexibility to the work entry screen (Nick)

Chat with meeting transcript: https://notes.granola.ai/t/05b358aa-5cf0-42d3-865b-1f2eca94ddf2
