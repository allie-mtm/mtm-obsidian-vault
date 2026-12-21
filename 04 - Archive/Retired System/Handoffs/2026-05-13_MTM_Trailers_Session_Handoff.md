# MTM Brain — Session Handoff

**Date:** May 13, 2026
**Session focus:** Meeting workflow, template clarification, Inbox Entry as primary capture, cheat sheet updated
**Pick up from:** Carry-forward items below — automation rebuild and /processinbox workflow are the next priorities

---

## What Was Completed This Session

- ✅ Established full meeting workflow — before/during/after with Meeting Note template + Granola linking
- ✅ Clarified Meeting Note template usage: MJ Weekly always gets a prep note; other meetings only when Allie has updates to present
- ✅ Confirmed manual linking process: Related section → type `[[` → find matching Granola note → confirm link → fill Notes/Decisions/Action Items → flip status `raw → processed`
- ✅ Clarified all four templates and when to use each (see below)
- ✅ Established Inbox Entry (`Cmd+Shift+I`) as primary capture tool — replaces daily note as default
- ✅ Updated cheat sheet to v4 light — landscape letter, white background, MTM brand colors, print-ready

---

## Meeting Workflow (Current Process)

**Before**
Right-click correct folder → New note → name it → `Cmd+P → Templater → Meeting Note` → fill Context with updates and agenda

**During**
Granola captures automatically via action button on iPhone

**After**
Open Meeting Note → Related → `[[` → find Granola note → confirm link → fill Notes, Decisions, Action Items → flip status `raw → processed`

---

## Template Reference

| Template | When to Use | Lives In |
|---|---|---|
| **Meeting Note** | Any meeting where you have updates to prep or want structured notes | Correct area folder (e.g. `02 - Areas/Leadership & Strategy/MJ Weekly/`) |
| **Inbox Entry** | Any thought, task, follow-up, or random capture throughout the day — primary tool | `00 - Daily/` (auto-timestamped) |
| **Atomic Note** | Single idea worth keeping permanently — positioning thinking, a concept, a decision principle | `03 - Resources/` |
| **Project** | Anything with a goal, outcome, and deadline — active campaigns, initiatives | `01 - Projects/` |
| **Daily Note** (`Cmd+Shift+D`) | Optional full-day scratch pad — less structured than Inbox Entry | `00 - Daily/` |

---

## Current Vault State

```
MTM Trailers/
├── CLAUDE.md
├── CRITICAL_FACTS.md
├── Welcome.md
├── .claude/
├── _Attachments/
├── _Claude/
│   ├── Handoffs/
│   ├── Prompt Library/
│   └── Workflows/
├── _Granola Inbox/
│   └── Transcripts/
├── _Meta/
├── _Templates/
│   ├── Atomic Note
│   ├── Inbox Entry        ← primary capture tool (Cmd+Shift+I)
│   ├── Meeting Note       ← used for prepped meetings
│   └── Project
├── 00 - Daily/
├── 01 - Projects/
├── 02 - Areas/
│   ├── Business Units/
│   ├── Leadership & Strategy/
│   │   └── MJ Weekly/     ← all MJ 1:1 notes live here
│   └── Paid Media/
├── 03 - Resources/
└── 04 - Archive/
```

---

## Known Issues / Technical Flags

- **Old meeting notes use different frontmatter** than new template — old notes use `date` field, new notes use `created`. Not an issue for manual linking now but will cause Dataview query inconsistency later. Needs one-time normalization before building query layer.
- **Automation is paused** — scheduled 8am/4pm Claude Code routing jobs are off while workflows are being rebuilt. Granola notes currently land in `_Granola Inbox/` and stay there until manually linked or processed.

---

## Carry Forward — Next Working Session

| Item | Notes |
|---|---|
| `/processinbox` workflow | Manual trigger first — Claude Code reads `_Granola Inbox/`, matches notes to meetings, links automatically. This is the key automation to build next. |
| Dataview query for meeting linking | Add to Meeting Note template — surfaces same-day Granola notes automatically. Requires JavaScript queries enabled in Dataview settings (was off as of last screenshot). Wait until manual process feels solid first. |
| Normalize old meeting note frontmatter | One-time find-and-replace: `date` → `created` across old notes in `02 - Areas/`. Do before building Dataview layer. |
| `_Meta/README.md` | Master agent orientation file — describes every folder, note type, naming convention. Still unbuilt. |
| `.gitignore` → add `.obsidian/workspace.json` | Caused branch switch conflict in prior session. Still needs to be added. |
| Granola enrichment workflow | Auto (GitHub Action) vs manual (`/processinbox`). Manual first per prior session recommendation. |
| Copy delivery workflow | Per-campaign structure still undesigned. Confirm with Merve and Yeddah how they consume copy before building. |

---

## Key Decisions Made This Session

- **Inbox Entry is primary capture** — not daily note. Daily note is optional and secondary.
- **Meeting Note template usage** — MJ Weekly always gets one. Other meetings only when Allie has updates to present.
- **Manual linking is current process** — Granola note linked in Related section after the meeting. Automation layer comes later once manual process feels right.
- **Cheat sheet is a living document** — saved as `MTM_How_It_Works_v4_light.html`. Light mode, landscape letter, MTM brand colors. Reprint whenever process updates.
- **Linked notes over same-note merging** — Granola note stays in `_Granola Inbox/` as raw record; Meeting Note is the structured version. They link to each other.

---

## Cheat Sheet Version History

| Version | Notes |
|---|---|
| v1 | Original — old process, dark mode, landscape |
| v2 | Updated for new setup — dark mode, landscape |
| v3 | Automation paused, meeting flow updated — dark mode, landscape |
| v4 light | **Current** — light mode, landscape letter, print-ready, Inbox Entry as primary capture |

---

*Generated May 13, 2026 · MTM Trailers Working Session*
