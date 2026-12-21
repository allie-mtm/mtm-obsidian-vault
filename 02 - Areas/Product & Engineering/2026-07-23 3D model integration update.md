---
granola_id: 2b70fe74-23d3-493e-9938-3f1258f042fc
title: 3D model integration update
type: note
created: 2026-07-23T19:35:20.445Z
updated: 2026-07-23T20:21:30.251Z
attendees: []
transcript: "[[_Granola Inbox/Transcripts/2026-07-23 3D model integration update-transcript.md]]"
scrubbed_on: 2026-07-24
scrubbed_against: 2026-07-23T20:21:30.251Z
scrubbed_removed: 0
---
### 3D Model Viewer in Acumatica

- Goal: embed a 3D model viewer directly in Acumatica, eliminating the need to download files and use an external site
- Approach: self-hosted open-source viewer code on the Acumatica server (no external dependency)
- Progress so far:
	- “View 3D Model” button created
	- Mesh side panel attempted but failed; still in progress
	- Part highlighting and show/hide working, but part picker and part numbers not yet functional
- Key insight: customizing Acumatica is harder than building a standalone app
	- Model lacks access to Acumatica’s base C# code, so relies on web articles and help docs
	- Part picker likely requires spatial/mouse-click awareness, a significant lift
- Plan: switch to Opus, list remaining shortfalls, tackle features incrementally

### Claude Usage and Model Selection

- Usage limits are individual, not shared (shared only on enterprise plan)
- 5-hour usage window starts on first activity; tip: trigger something at 7am to reset over lunch
- Token usage compounds quickly with multiple automations running daily
- Terminal vs. chat interface:
	- Terminal is more token-efficient; same model, same output, just less visual
	- Chat interface is fine for current usage levels
	- Terminal requires telling Claude where image files are (no drag-and-drop)
- Model recommendations:
	- Opus: heavier, complex, detail-oriented work (recommended for this project)
	- Sonnet: quick, conversational, non-critical tasks
	- Extended thinking: set to “extra” as a default; bump up when stuck
- Fable: powerful but burns usage fast; worth using when genuinely stuck

### Prompting Tips and Workflow

- Being too specific can restrict Claude’s response; sometimes opening the prompt up surfaces better perspectives
- If stuck in a loop, spin up a parallel chat with a differently framed question and compare outputs
- Switching models mid-conversation: Claude will re-read context from the top; can also prompt it to summarize where things stand
- File storage: no strong pitfalls flagged; use whatever fits personal workflow (Obsidian, Google Drive, local)
- For images in Terminal: save to a known folder (e.g., downloads) and tell Claude where to look

### SOPs, Handoff Docs, and Automation

- MJ’s approach: create an SOP (human-readable steps) + a reusable markdown prompt at the end
	- Markdown prompt is self-contained; paste into any AI chat to re-run the process
	- PDF is more bloated; markdown is leaner and faster for Claude to parse
- Handoff doc best practice: ask Claude to create a detailed handoff capturing major decisions, failures, and corrections; review it before saving
- Test plan: have Liberty skip one week’s manual run; Allie pastes the prompt into a fresh chat to validate it works end-to-end
- SOPs may need periodic updates as Acumatica and internal systems evolve
- New Claude feature (released this week): Claude can watch you perform a task on screen and generate an automation from it; Allie had done a manual version of this via Cowork + browser extension + dictation

### Next Steps

- **Switch to Opus and list remaining 3D viewer shortfalls** Tackle part picker and part numbers incrementally; Opus better suited for this complexity.
- **Test MJ's SOP markdown prompt end-to-end** Have Liberty skip one manual run; paste the prompt into a fresh chat to validate it works without prior context.
