# MTM Brain — Session Handoff
**Date:** May 7, 2026
**Picking up from:** "Automating Obsidian organization for work projects"

---

## What Was Built Today

### Obsidian Vault — MTM Trailers
**Location:** `/Users/allie-mtm/Desktop/MTM Trailers`

Full vault structure created and populated:
- 10 top-level folders (00 Dashboard through 10 Leadership & Strategy)
- 38 People notes with full bios from mtmtrailers.com/about-us
- Notion content imported and organized into correct folders
- Naming convention: `YYYY-MM-DD Title` throughout
- Templater configured with folder-specific templates and auto-titling
- Daily Notes set up: `Cmd + Shift + D` opens today's brain dump note in `00 - Dashboard`

### Granola → Obsidian Sync
- Plugin: **Granola Sync** by Tom Elliot (community plugin, installed)
- Sync interval: every 60 seconds
- Landing folder: `_Granola Inbox`
- Notes format: Individual files, filename `{date} {title}`
- Transcripts: ON (synced to `_Granola Inbox/Transcripts`)
- Private notes: ON

### Claude Code Setup
- Installed: version 2.1.132 at `~/.local/bin/claude`
- Run from vault: `cd "/Users/allie-mtm/Desktop/MTM Trailers"` then `claude`
- **CLAUDE.md** written at vault root — full routing rules, folder structure, naming conventions, Granola processing instructions

### Granola Inbox Processing — COMPLETED
Claude Code ran a full merge of all 62 Granola Inbox notes:
- **42 existing notes enriched** with Granola recap sections (attendees, private notes, Granola ID)
- **21 new files created** and routed to correct department folders
- **4 duplicate pairs removed**
- **2 empty recordings skipped**

### Automated Inbox Processing — RUNNING
A launchd job runs automatically:
- **8:00 AM daily** — catches overnight meetings
- **4:00 PM daily** — end of day sweep before Allie leaves at 4:30

Script location: `~/.local/bin/granola-inbox-sync.sh`
Schedule file: `~/Library/LaunchAgents/com.allie.granola-inbox-sync.plist`

To check logs: `cat ~/Library/Logs/granola-inbox-sync/$(date +%Y-%m-%d).log`
To run manually: `launchctl start com.allie.granola-inbox-sync`
To disable: `launchctl unload ~/Library/LaunchAgents/com.allie.granola-inbox-sync.plist`

---

## Vault Structure

```
MTM Trailers/
├── CLAUDE.md                    ← Claude Code reads this first every session
├── _Granola Inbox/              ← Staging area for new Granola notes
│   └── Transcripts/
├── _Attachments/                ← Images from Granola notes
├── _Templates/                  ← All templates (auto-apply by folder)
├── 00 - Dashboard/              ← Home.md + daily brain dumps
├── 01 - Paid Media Management/  ← Merve (Search), Yeddah (Social), Brainstorms
├── 02 - Copy Library/
├── 04 - Products/               ← Steel, Aluminum, Specs & Weights
├── 05 - Business Units/         ← 4D, Customer Service, MTM Capital, MTM Rentals, Sales, Spirit Committee
├── 06 - Reporting/
├── 07 - Projects/               ← Active, Completed, Uptime Club
├── 08 - Resources/              ← Brand, Audience Notes, Conferences & Events, Swipe File, Workflows
├── 09 - People/                 ← Leadership, Sales, Engineering, Operations, Finance, HR, IT, Service, CS, Purchasing, Vendors
└── 10 - Leadership & Strategy/  ← MJ Weekly
```

---

## Routing Rules (from CLAUDE.md)

| Condition | Route to |
|-----------|----------|
| MJ Leman is attendee | `10 - Leadership & Strategy/MJ Weekly/` |
| Merve is attendee | `01 - Paid Media Management/Paid Search/` |
| Yeddah is attendee | `01 - Paid Media Management/Paid Social/` |
| Sales Team Weekly or Brian Anderson + reps | `05 - Business Units/Sales/Meetings/Sales Weekly - All Team/` |
| Brian Anderson 1:1 | `05 - Business Units/Sales/Meetings/Brian Anderson - Sales Director/` |
| MTM Capital (Christina/Patty/Steve Witte) | `05 - Business Units/MTM Capital/` |
| Ken Malcom / rentals | `05 - Business Units/MTM Rentals/Rentals/` |
| 4D content | `05 - Business Units/4D/` |
| Spirit Committee / Holly / Angel | `05 - Business Units/Spirit Committee/` |
| Conference / external training | `08 - Resources/Conferences & Events/` |
| Uptime Club / ESA / loyalty | `07 - Projects/Uptime Club/` |
| Paid media brainstorm (all buyers) | `01 - Paid Media Management/Paid Media - Brainstorms/` |
| Vendor visit / lunch & learn | `05 - Business Units/Sales/Meetings/Vendor Visits/` |

**Priority note:** If MJ is in a meeting that also covers Rentals or MTM Capital, it still goes in MJ Weekly.

---

## Templates (auto-apply by folder)

| Folder | Template |
|--------|----------|
| 00 - Dashboard | Inbox Entry (auto-date, no prompt) |
| Paid Media Brainstorms | Paid Media Brainstorm (prompts for title) |
| Paid Search / Paid Social | Meeting Note (prompts for title) |
| MJ Weekly | Meeting Note |
| Sales meetings | Meeting Note |
| MTM Capital / Rentals | Meeting Note |
| Projects/Active | Project Note |
| Reporting/Weekly | Weekly Report (auto-date) |
| Products | Product Spec Note |

---

## Open Items / Known Issues

1. **Graph view colors** — script built (`graph_colors.py`) but not yet run. Run it to colorize the graph view by folder.

2. **Mac Mini** — when it arrives, move the launchd job there so it runs 24/7 regardless of laptop being open. Also install Claude Code on the Mac Mini for that machine.

3. **Obsidian Sync** — not yet set up. Do this before Mac Mini arrives so the vault syncs between both machines. Subscribe at obsidian.md/pricing ($4/mo). Use work email. Remote vault name: `MTM Trailers`.

4. **Copy Library** — folder exists but not yet populated. Allie has a Google Sheet with approved ad copy. This needs to be connected or referenced.

5. **02 - Email Marketing** — folder referenced in Templater config but may not exist in vault yet. Verify.

6. **Looker Studio dashboard** — remains a future goal. Not started.

---

## Key Commands

```bash
# Start Claude Code in vault
cd "/Users/allie-mtm/Desktop/MTM Trailers" && claude

# Process Granola inbox manually
launchctl start com.allie.granola-inbox-sync

# Check today's sync log
cat ~/Library/Logs/granola-inbox-sync/$(date +%Y-%m-%d).log

# Run graph colors script
python3 ~/Downloads/graph_colors.py

# Force Granola sync in Obsidian
Cmd + P → "Granola Sync: Run sync"
```

---

## Context for New Claude Code Sessions

When starting a new Claude Code session in the vault, just run `claude` from the vault directory. CLAUDE.md loads automatically and gives full context. To process new inbox notes, say:

> "Process any new notes in _Granola Inbox following CLAUDE.md routing rules"

---

## Next Steps (in priority order)

1. Run `graph_colors.py` to colorize graph view
2. Set up Obsidian Sync before Mac Mini arrives
3. When Mac Mini arrives: install Claude Code, move launchd job there
4. Build out ad copy workflow in Claude Code (generate copy from campaign brief)
5. Build internal email draft workflow (from meeting notes → team update email)
6. Build creative brief workflow (from campaign brief → designer brief)
