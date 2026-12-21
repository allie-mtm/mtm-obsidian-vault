---
granola_id: b77d3f54-c342-4487-8d17-c64b8f569086
title: AI Taskforce
type: note
created: 2026-06-30T16:31:17.998Z
updated: 2026-06-30T18:57:03.570Z
attendees:
  - mjleman@mtmbuilt.com
  - nick@mtmbuilt.com
  - daniel@mtmbuilt.com
transcript: "[[_Granola Inbox/Transcripts/2026-06-30 AI Taskforce-transcript.md]]"
scrubbed_on: 2026-12-21
scrubbed_against: 2026-06-30T18:57:03.570Z
scrubbed_removed: 0
---
### AI Task Force: Goals and Focus

- Task force confirmed: [[03 - Resources/People/Marketing/Allie Mikenas|Allie]], [[03 - Resources/People/Leadership/Nick Ballard|Nick]], Daniel, possibly Dan added
	- Most staff use AI casually (ChatGPT for research, spreadsheets); this group operates at a deeper level
- Primary goal: productivity gains over building new things
	- Focus must tie directly to compass goals and OKRs
	- Risk of rabbit holes: exciting projects that don’t move the needle
- Concrete productivity examples in play:
	- [[03 - Resources/People/Leadership/Steve Witte|Steve]]: spreadsheet automation saving ~1-2 hrs/month, building his own skills
	- [[03 - Resources/People/Finance/Brookelynn Berry|Brooklyn]]: anomaly awareness so issues don’t escalate to Steve or Allie
	- [[03 - Resources/People/Leadership/Larry Gajeski|Larry]]: adjusted MSRP automation in Acumatica
	- Nick’s engineers: macros/scripts for repetitive tasks (e.g. SolidWorks PDF migration)
	- [[03 - Resources/People/Engineering & Product/Jim Streitmatter|Jim]]: Q3 goal would not have been hit without Claude-assisted work

### Security Guardrails and Documentation

- Reading data vs. writing to systems: very different risk profiles
	- Claude’s access is gated by the user’s own permissions (HubSpot: no delete; Acumatica varies by role)
	- Browser extension (Claude Code) acts as the user, so access level matters
- Recurring/scheduled tasks need approval before running independently
	- Any automated task should have the prompt and process documented
	- Risk flagged: tasks running on local machines break if person is on vacation or leaves
- Proposed: activity logs for any Claude-driven actions in systems like Acumatica
	- “Nick.claude” dedicated account idea floated as one way to track activity; still under consideration
- Allie’s current system as a model:
	- Obsidian as a personal knowledge base: prompt library, script logs, automation records
	- Claude auto-logs everything into Obsidian under the right structure
	- LLM-agnostic by design: Obsidian linked to Codex too, so switching models doesn’t lose context
- Shared Google Drive “Claude” folder already created (Forms company-wide):
	- MTM brand assets + branding guidelines + usage instructions
	- Claude notifications doc: how to sync Claude Code and get phone alerts when away from computer
	- Suggested as the standard for others to adopt (markdown files in Drive vs. Obsidian)

### Rollout: Champions, Guardrails, and Onboarding

- Department champions model: one champion per department, responsible for their team’s usage
	- Champion (likely department head) stays in tune with what their team is doing in systems
	- Demo or lunch-and-learn proposed to show real productivity wins, not just hype
		- Monthly lunch-and-learn open to the whole company
		- Keep demos tied to actual compass goals, not general excitement
- “No AI slop” policy: don’t send AI-generated content unless you’ve read, edited, and made it yours
- Onboarding idea: a base Claude markdown file every new user downloads on day one
	- Contains: branding assets, security guardrails, basic rules
	- Departments then layer on their own department-specific Claude context file
	- File can include a prompt to auto-log anything created to a shared location
- Allie’s voice-to-email automation shared as an example of high-leverage personal productivity
	- Dictates in the car, auto-processes via Claude into draft emails and documents overnight

### Next Steps

- Schedule a weekly AI Task Force meeting (Allie)
- Build a base Claude onboarding markdown file
- Document all recurring/scheduled Claude tasks with prompts and process notes
- Plan a lunch-and-learn demo

Chat with meeting transcript: https://notes.granola.ai/t/9b485460-7f2c-458b-bc40-42cd849efe62
