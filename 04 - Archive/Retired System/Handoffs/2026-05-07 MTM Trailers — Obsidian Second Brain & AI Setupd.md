# MTM Trailers — Obsidian Second Brain & AI Setup
## Complete Handoff Document
**Generated:** May 7, 2026  
**Owner:** Allie Mikenas, Marketing Manager  
**Vault:** MTM Trailers  

> **For any new Claude session:** Read this document in full before making any suggestions or changes. Do not guess at vault names, paths, hotkeys, or plugin states — they are documented here. If something is unclear, ask before suggesting.

---

## Table of Contents
1. [Who Allie Is and How She Works](#1-who-allie-is-and-how-she-works)
2. [The Big Picture Vision](#2-the-big-picture-vision)
3. [Critical Technical Details](#3-critical-technical-details)
4. [Vault Folder Structure](#4-vault-folder-structure)
5. [Plugins — Full State](#5-plugins--full-state)
6. [Hotkeys](#6-hotkeys)
7. [Visual Setup](#7-visual-setup)
8. [iPhone Setup](#8-iphone-setup)
9. [Apple Watch — Known Limitation](#9-apple-watch--known-limitation)
10. [Granola → Obsidian Integration](#10-granola--obsidian-integration)
11. [Mac Mini Plan](#11-mac-mini-plan)
12. [Complete Setup Status](#12-complete-setup-status)
13. [Recommended Next Priorities](#13-recommended-next-priorities)
14. [Known Issues and Decisions Made](#14-known-issues-and-decisions-made)
15. [Working Style Rules for Claude](#15-working-style-rules-for-claude)

---

## 1. Who Allie Is and How She Works

Allie is the Marketing Manager at MTM Trailers, a steel and aluminum end dump trailer manufacturer based in Kewanee, IL. MTM also operates MTM Capital (in-house financing) and MTM Rentals, with a Pathway to Ownership Program (separate from renting — requires its own agreement).

**Her role covers:**
- Paid ads: Meta, Google, Bing, LinkedIn, TikTok
- Email marketing via HubSpot
- Reporting (Google Sheets, Looker Studio)
- Content and creative production (Canva, HTML ad creatives)
- Internal cross-department support (sales meeting prep, ops documents)

**Key internal contacts:**
- **MJ Leman** — Owner. Used as voice for owner-to-operator email campaigns.
- **James** — Product Director, plant operations
- **Ken** — Handles rental inquiries and dealer routing
- **Bob, Bryan, Carl, Eduardo** — Sales reps

**Target audience:** Owner-operators, independent haulers, contractors, fleet owners. Blue-collar, operationally minded. Not hobbyists.

**Tools she uses daily:** HubSpot, Canva, Meta Ads Manager, Google Ads, Make.com, Granola (meeting notes), Wispr Flow (voice dictation), Google Sheets, Looker Studio.

---

## 2. The Big Picture Vision

The Obsidian vault is being built as a **personal second brain** with a long-term goal of evolving into a **RAG (Retrieval-Augmented Generation) system** for MTM.

### Phase 1 — Personal brain (now)
Obsidian as Allie's daily knowledge base. Daily notes, campaign briefs, meeting processing, brand rules, people notes, research.

### Phase 2 — Marketing RAG (months 3-4)
Layer a RAG tool (likely AnythingLLM) on top of the vault. Allie queries her own knowledge base — "what CTAs have we used in financing campaigns?" "what did Bryan say about the Wisconsin fleet customer?" The vault answers.

### Phase 3 — Sales-facing RAG (6-12 months, requires org buy-in)
Expand data sources to include HubSpot, build specs, order history. Sales reps can ask questions like "which customers bought trailers with split fenders?" This is a 12-18 month project requiring MJ's buy-in and proper data infrastructure.

### Why Obsidian is the foundation
- Plain Markdown files — every RAG tool reads it natively
- Links between notes create relationships the AI can follow
- Maintained daily as a byproduct of actual work — won't go stale
- Consistent vocabulary and atomic notes = better retrieval quality

**Note on RAG architecture:** This is NOT "training a custom LLM." It's RAG — a retrieval layer that finds relevant context from the vault and passes it to an LLM. The LLM (Claude or local model) is the brain; Obsidian is the memory.

---

## 3. Critical Technical Details

Use these values exactly. Do not guess.

### Vault
| Setting | Value |
|---------|-------|
| Vault name | `MTM Trailers` (with space) |
| URL-encoded name | `MTM%20Trailers` |
| Vault location | `/Users/allie-mtm/Desktop/MTM Trailers` |
| Obsidian Sync plan | Standard ($4/month) |
| Remote vault name | `MTM Trailers` |
| Encryption type | End-to-end encryption |
| Encryption password | Saved separately by Allie — never ask her to share it |
| iCloud Drive | **OFF** — confirmed in System Settings. No conflict with Obsidian Sync. |

### Daily Notes
| Setting | Value |
|---------|-------|
| Hotkey | `Cmd+Shift+D` |
| Plugin powering it | Daily Notes **core plugin** (NOT Templater) |
| Drop location | `00 - Dashboard/Inbox` |
| Date format | `YYYY-MM-DD` |

### Brain Dump / Inbox Notes
| Setting | Value |
|---------|-------|
| Hotkey | `Cmd+Shift+I` |
| Plugin powering it | Templater — **Create new note from template** |
| Template used | `_Templates/Inbox Entry` |
| Drop location | `00 - Dashboard/Inbox` |
| Auto-title | Date/time stamp via Templater — no manual title needed |
| Note type | Separate timestamped note per dump (not one running file) |

---

## 4. Vault Folder Structure

Built via Python script in the "Automating Obsidian organization for work projects" session. Do not suggest restructuring without strong reason.

```
MTM Trailers/
├── _Templates/
│   └── Inbox Entry               Auto-titled date/time stamp template
│
├── 00 - Dashboard/
│   ├── Inbox/                    ← Daily notes AND brain dumps land here
│   └── Home                      Dashboard/home note
│
├── 01 - Paid Media Management/
│   ├── Paid Search/              Merve (media buyer for Google + Bing combined)
│   ├── Paid Social/              Yeddah
│   └── Brainstorms/              Joint paid media sessions
│
├── 02 - Copy Library/
│
├── 03 - Meetings/                ⚠️ NOT YET CREATED — needed for Granola sync
│   ├── Notes/
│   └── Transcripts/
│
├── 04 - Products/
│
├── 05 - Business Units/          MTM Capital, Rentals, etc.
│
├── 06 - Reporting/
│
├── 07 - Projects/
│
├── 08 - Resources/
│   ├── Audience Notes/
│   ├── Brand/
│   ├── Conferences & Events/
│   ├── Swipe File/
│   └── Workflows/
│
├── 09 - People/
│
└── 10 - Leadership & Strategy/
```

**Note on folder 01:** Originally named "01 - Campaigns" by the script. Renamed to "01 - Paid Media Management" to better reflect what's inside — strategy, meetings, and notes about managing paid media, not the campaigns themselves.

**Note on Paid Search:** Google Ads and Microsoft/Bing were originally separate folders but merged into "Paid Search" because Merve handles both.

**Note on 03:** Gap in numbering is intentional — reserved for Granola meetings. Not yet created.

---

## 5. Plugins — Full State

### Core Plugins (enabled)
- **Daily Notes** — powers Cmd+Shift+D daily note creation
- **Templates** — base template support
- **Sync** — Obsidian Sync active
- **Backlinks** — shows all notes linking to current note
- **Quick Switcher** — Cmd+O for fast navigation

### Community Plugins (installed and enabled — desktop)
| Plugin | Purpose |
|--------|---------|
| Advanced URI | Required for iPhone shortcut to append to daily note |
| Minimal Theme Settings | Companion to Minimal theme, unlocks additional controls |
| Style Settings | MTM brand colors applied |
| Templater | Powers Cmd+Shift+I inbox note creation with auto-titling |

### Community Plugins (installed and enabled — iPhone)
| Plugin | Notes |
|--------|-------|
| Advanced URI | Had to be manually enabled — was NOT auto-enabled with sync |

### Pending Plugin Installation (desktop)
| Plugin | How to Install | Purpose |
|--------|---------------|---------|
| BRAT | Community Plugins → Browse → search "BRAT" | Required to install Granola plugin |
| Granola Meetings Simple Sync | Via BRAT → `https://github.com/philfreo/obsidian-granola-plugin` | Auto-sync Granola meetings to vault |
| Calendar | Community Plugins → Browse → search "Calendar" by Liam Cain | Sidebar calendar for daily note navigation |

---

## 6. Hotkeys

| Hotkey | Action | Plugin |
|--------|--------|--------|
| `Cmd+Shift+D` | Open/create today's daily note | Daily Notes (core) |
| `Cmd+Shift+I` | Create new timestamped inbox note | Templater |
| `Cmd+O` | Quick Switcher — fast navigation by file name | Quick Switcher (core) |
| `Cmd+E` | Toggle edit/preview mode | Built-in |

---

## 7. Visual Setup

### Theme
- **Theme:** Minimal (community theme)
- **Mode:** Dark

### Style Settings Configuration (MTM Brand Colors)
| Setting | Value |
|---------|-------|
| Accent color | `#ED2F2A` (MTM Red) |
| Background primary | `#2A2B2E` (Charcoal) |
| Background secondary | `#1e1f22` (slightly darker for sidebar contrast) |
| Normal text | `#FFFFFF` |

### Typography
- **Font:** Montserrat (MTM brand font, needs to be installed on Mac from Google Fonts if not already done)
- Set in Appearance → Text font → type "Montserrat"

---

## 8. iPhone Setup

### Obsidian on iPhone
| Item | Status |
|------|--------|
| App installed | ✅ Yes |
| Synced to remote vault | ✅ Yes — MTM Trailers |
| Advanced URI plugin | ✅ Manually enabled (required — does not auto-enable) |
| Sync direction confirmed | ✅ Tested — phone captures appear on MacBook within ~15 seconds |

### MTM Note Shortcut (iPhone)
A Shortcuts app shortcut that dictates via voice and appends to today's daily note.

**How it works:**
1. Dictate Text → captures voice input
2. URL Encode → encodes dictated text for use in URL
3. URL → builds the Advanced URI with encoded text
4. Open URLs → triggers Obsidian to append to daily note

**Exact URL used:**
```
obsidian://advanced-uri?vault=MTM%20Trailers&daily=true&mode=append&data=[URL Encoded Text]
```

**Status:** ✅ Built, tested, and working. Text appends to `00 - Dashboard/Inbox/[today's date].md`

**Note on Templater raw code:** The Templater date/time code shows as unrendered raw text on iPhone. This is cosmetic only — does not affect functionality or sync.

### Action Button
- Granola remains on the action button for meeting capture
- MTM Note shortcut is available in the Shortcuts app but not assigned to back tap (Allie did not commit to back tap)

---

## 9. Apple Watch — Known Limitation

**The problem:** Apple Watch cannot open iPhone apps via URL scheme. This is a fundamental watchOS limitation, not a configuration error.

**Error message seen:** *"Shortcuts could not open the app for URL scheme obsidian because the app is not installed on device."*

**What was tried and failed:**
1. Standard MTM Note shortcut run from Watch → failed (URL scheme runs on Watch, not iPhone)
2. Two-shortcut approach (Watch calls MTM Note shortcut) → failed (Watch still runs URL scheme locally)
3. Siri on Watch → same error

**Do NOT attempt any URL scheme approach for Apple Watch in future sessions. It will not work.**

### Options That Actually Work

**Option A — Drafts app ($20/year)**
- Purpose-built for this exact use case
- Native Apple Watch app with dictation
- Direct Obsidian integration (appends to daily note)
- Cleanest solution, recommended by Obsidian community
- Allie has not committed to this yet

**Option B — Reminders as intermediary (free)**
- Watch shortcut: Dictate → Add Reminder to list called "Obsidian Queue"
- iPhone Shortcuts Automation: When Obsidian opens → get Reminders from "Obsidian Queue" → for each one → run MTM Note with that text → mark complete
- Slightly indirect but free, no new apps
- Allie has not committed to this yet

**Decision pending.** Ask Allie which option she wants before doing any Watch setup work in future sessions.

---

## 10. Granola → Obsidian Integration

### Current State
Allie uses Granola for all meeting and conversation capture (action button on iPhone triggers Granola for hallway/phone meetings). Meetings currently only live in Granola — not in Obsidian.

**Goal:** Automatic sync of full transcript + AI summary + action items from every Granola meeting into Obsidian, without manual intervention.

### Solution Identified: Granola Meetings Simple Sync
| Detail | Value |
|--------|-------|
| Plugin | Granola Meetings Simple Sync |
| Repository | `https://github.com/philfreo/obsidian-granola-plugin` |
| Install method | Via BRAT (not yet in official community catalog) |
| Last updated | March 2026 |
| Cost | Free |
| Auth method | OAuth (one-time browser login to Granola) |
| Works on | Desktop only — iPhone gets notes automatically via Obsidian Sync |

### Setup Steps (NOT YET STARTED)

**Step 1 — Create the meetings folder**
In Obsidian vault, right-click in sidebar → New folder → `03 - Meetings`. Inside it, create `Notes` and `Transcripts` subfolders.

**Step 2 — Install BRAT**
Settings → Community Plugins → Browse → search "BRAT" → Install → Enable.

**Step 3 — Install Granola plugin via BRAT**
Settings → Community Plugins → BRAT → Add Beta Plugin → paste `https://github.com/philfreo/obsidian-granola-plugin` → Add Plugin → wait for install.

**Step 4 — Enable the plugin**
Settings → Community Plugins → find "Granola Meetings Simple Sync" → toggle ON.

**Step 5 — Configure**
Settings → Granola Meetings Simple Sync → gear icon:
- Notes folder: `03 - Meetings/Notes`
- Transcripts folder: `03 - Meetings/Transcripts`
- Include transcripts: ON
- Include private notes: ON
- Sync interval: 15 minutes
- Sync on startup: ON

**Step 6 — Authenticate**
Plugin will prompt for Granola OAuth login — one-time browser popup. Log in with Granola credentials.

**Step 7 — First sync**
Click "Sync Now" in plugin settings to pull all existing Granola history into vault.

### What Each Meeting Creates

**`03 - Meetings/Notes/2026-05-07 Meeting Title.md`**
```yaml
---
title: Meeting Title
date: 2026-05-07
attendees: [[Bryan]], [[Bob]]
transcript: [[03 - Meetings/Transcripts/2026-05-07 Meeting Title - Transcript]]
---
## Notes
[Private notes from Granola]
## Summary
[Granola AI summary]
## Action Items
[Pulled from Granola]
```

**`03 - Meetings/Transcripts/2026-05-07 Meeting Title - Transcript.md`**
Full verbatim transcript, linked back to the note.

**Important:** Attendee names in frontmatter auto-link to `09 - People` notes, building backlinks over time. This is the second brain working — Bryan's person note accumulates every meeting he's been in as backlinks.

### Granola Processing Habit (manual, daily)
Even with auto-sync, Allie should maintain a daily habit of reviewing Granola notes and adding a 1-2 sentence summary in her daily note with links to the meeting and the people involved. This is where meaning gets captured, not just content.

---

## 11. Mac Mini Plan

### Current Status
Mac mini not yet purchased. Decision is being planned. This is a future setup item, not current.

### Recommended Spec
- **Chip:** M4 Pro
- **RAM:** 24GB (sufficient for initial workload; upgrade to 48GB only if deep local LLM use is confirmed)
- **Storage:** 512GB (expand with external SSD if needed later)
- **Monitor:** Basic 1080p is sufficient for initial use

### Four Planned Modes (to be built gradually — NOT all at once)

**Mode 1 — Heavy AI workstation (start here)**
Run long Claude sessions with large context on the Mac mini. MacBook stays free for normal work. SSH in from MacBook or use Screen Sharing. Start here and stay here for the first 1-2 months.

**Mode 2 — Local LLM host (months 2-4)**
Install Ollama and run local models (Llama 3.1, Qwen 2.5, Mistral). Install Open WebUI for browser-based access. Private, always-on LLM on the local network. No per-token cost. Good for processing customer data without sending to third parties. Need reason to pursue before installing.

**Mode 3 — Automation server (months 4-6)**
Install n8n (self-hosted Make.com alternative) or cron jobs. Run scheduled tasks — weekly sales meeting sheet prep, HubSpot data pulls, reporting automation. Mac mini's 24/7 uptime is the point. Add only when a specific automation demands it.

**Mode 4 — Agent host (months 6+)**
Run Claude Code for supervised agentic tasks. The Mac mini handles long jobs while MacBook stays free. Claude Code is the most mature agentic tool currently available. Start with a real, specific project — don't install speculatively.

### Networking Setup (when Mac mini arrives)
1. macOS setup → name it consistently (e.g. `mtm-mini`)
2. System Settings → Sharing → enable: Screen Sharing, Remote Login, File Sharing
3. Install **Tailscale** on both machines (free for personal use) — creates private encrypted network accessible from anywhere, including trade shows and home
4. Install Obsidian, sign into Sync → vault pulls down automatically
5. Install Claude Desktop, sign in
6. Stop. Use for 2 weeks before installing anything else.

### The Supervision Principle
Allie confirmed she wants supervised autonomy, not fire-and-forget. The Mac mini will be physically next to her at work. For anything touching MTM systems with real consequences (HubSpot writes, ad spend, customer comms), a human review step is always required. Agents are for producing things Allie approves — not executing irreversible actions.

### Long-Term AI Vision: RAG for MTM
The Mac mini is infrastructure for the eventual RAG system described in Section 2. Obsidian vault (built now) becomes the knowledge layer. Structured systems (HubSpot, ERP) provide the customer/build data. A RAG layer bridges them. Sales reps could eventually query customer history; accounting could get synthesized summaries. This is a 12-18 month organizational project, not a Mac mini weekend project. Phase 1 (personal RAG on the vault) is achievable in months 3-4.

---

## 12. Complete Setup Status

### Obsidian Desktop
| Item | Status | Notes |
|------|--------|-------|
| Obsidian installed on MacBook | ✅ Complete | |
| Vault created at correct location | ✅ Complete | `/Users/allie-mtm/Desktop/MTM Trailers` |
| Folder structure built via script | ✅ Complete | See Section 4 |
| Minimal theme installed | ✅ Complete | Dark mode |
| MTM brand colors configured | ✅ Complete | Red, Charcoal, White |
| Style Settings plugin | ✅ Complete | |
| Minimal Theme Settings plugin | ✅ Complete | |
| Templater plugin | ✅ Complete | Cmd+Shift+I for inbox notes |
| Advanced URI plugin | ✅ Complete | |
| Daily Notes core plugin | ✅ Complete | Cmd+Shift+D → `00 - Dashboard/Inbox` |
| Obsidian Sync (Standard) | ✅ Complete | $4/month, E2E encryption |

### iPhone
| Item | Status | Notes |
|------|--------|-------|
| Obsidian app installed | ✅ Complete | |
| Synced to remote vault | ✅ Complete | |
| Advanced URI enabled on iPhone | ✅ Complete | Must be enabled manually — does not auto-sync enabled state |
| MTM Note shortcut built | ✅ Complete | Dictate → appends to daily note |
| Phone → MacBook sync confirmed | ✅ Complete | Tested and working |

### Apple Watch
| Item | Status | Notes |
|------|--------|-------|
| Watch capture | ❌ Not Solved | See Section 9. Do not attempt URL scheme. |

### Granola Integration
| Item | Status | Notes |
|------|--------|-------|
| 03 - Meetings folder creation | ⏳ Pending | First step before plugin setup |
| BRAT plugin installation | ⏳ Pending | |
| Granola Meetings Simple Sync install | ⏳ Pending | Via BRAT |
| Plugin configuration | ⏳ Pending | |
| First Granola sync | ⏳ Pending | |

### Mac Mini
| Item | Status | Notes |
|------|--------|-------|
| Purchase decision | ⏳ Pending | Not yet bought |
| Hardware spec decided | ✅ Decided | M4 Pro, 24GB, 512GB |

### Knowledge Base Content
| Item | Status | Notes |
|------|--------|-------|
| Stub notes (Brand Voice, Trailer Weights, People) | ⏳ Pending | Not started |
| Calendar plugin | ⏳ Pending | Install when ready |
| Daily note habit established | ⏳ In Progress | First test notes created today |

---

## 13. Recommended Next Priorities

In order. Do not skip ahead.

1. **Granola integration** — highest-value remaining item. Follow Section 10 exactly. Start with creating the `03 - Meetings` folder, then BRAT, then plugin.

2. **Apple Watch capture** — ask Allie whether she wants Drafts ($20/year) or the Reminders approach (free), then implement that specific option. Do not attempt anything else.

3. **Stub notes** — create starter notes for:
   - `Brand Voice Rules.md` — banned phrases, audience notes, copy principles
   - `Trailer Weights.md` — paste from the trailer weights PDF
   - `Banned Phrases.md` — "built to last," "works as hard as you do," "clean and straight," "promo," three-word fragments, excessive em dashes, "if you've been waiting for the right time"
   - One note per sales rep: Bob, Bryan, Carl, Eduardo (name, territory, notes)
   - MJ Leman, James, Ken — name, role, working notes
   - Active campaigns — link to campaign-specific notes

4. **Calendar plugin** — install "Calendar" by Liam Cain from Community Plugins. Adds sidebar calendar for navigating daily notes by date. Simple, low-risk, high-utility.

5. **Daily note habit** — Cmd+Shift+D each morning, dump throughout the day, 5-minute end-of-day review to link people and topics. The habit is everything.

6. **Mac mini** — purchase when budget is confirmed. Set up using Section 11 sequence. Start with Mode 1 only.

---

## 14. Known Issues and Decisions Made

**Templater detour (time wasted, do not repeat):**
Templater was initially suggested for daily notes (using "Open insert template modal"), which caused the template to drop wherever the cursor was rather than into the correct folder. Time was wasted fixing this. Daily notes now correctly use the Daily Notes core plugin. Templater is ONLY used for Cmd+Shift+I inbox notes via "Create new note from template."

**Inbox note type — separate notes, not one running file:**
Initially suggested a single running Inbox note that would accumulate entries. Corrected to separate timestamped notes per dump because Claude Code reads individual files more cleanly, and content won't accidentally land in the wrong place.

**Apple Watch URL scheme (time wasted, do not repeat):**
Spent significant time building a Shortcuts workflow for Watch capture that could never work due to a fundamental watchOS limitation. Multiple approaches failed. Do not attempt URL scheme on Watch. Options are Drafts or Reminders only.

**Vault location on Desktop:**
Vault lives at `/Users/allie-mtm/Desktop/MTM Trailers`. iCloud Drive is confirmed OFF so there is no sync conflict. This location is intentional and fine.

**iCloud:**
Allie's MacBook is logged into her personal Apple ID with iCloud. Drive, Photos, Notes, Messages, and Mail are all OFF. Passwords is ON (fine). No conflict with Obsidian Sync. This was verified in System Settings and confirmed by screenshot.

**Obsidian Sync Standard vs Plus:**
Standard chosen ($4/month, 1GB storage). Sufficient for text notes. If attachment use (photos, PDFs via AirDrop) grows heavy, upgrade to Plus ($8/month, 10GB). Monitor storage usage periodically.

**Templater raw code on iPhone:**
The Inbox Entry template includes Templater date/time code (`<% tp.date.now(...) %>`). This renders correctly on desktop but shows as raw unprocessed code on iPhone. Cosmetic only — does not break functionality or sync.

**03 - Meetings gap in folder numbering:**
Intentional. Reserved for Granola meeting notes. Not yet created.

**Paid Media Management naming:**
Script originally created `01 - Campaigns`. Renamed to `01 - Paid Media Management` to reflect what's actually inside — strategy, vendor meetings, and notes, not campaigns themselves.

**Granola stays as meeting capture:**
Granola is NOT being replaced. It remains the primary capture tool for spoken meetings (action button on iPhone). The Granola plugin syncs completed Granola notes INTO Obsidian after the fact. These are complementary, not competing systems.

---

## 15. Working Style Rules for Claude

These are non-negotiable in every session with Allie.

**Research before suggesting.** If a recommendation involves a setup that has a known limitation (e.g., watchOS URL scheme restrictions), that limitation must be disclosed BEFORE walking through any setup steps. Do not build something that cannot work.

**Ask before assuming.** If a setup detail (vault name, folder path, hotkey, plugin state) is unclear, ask. Do not guess.

**Surgical edits only.** When Allie selects preferred copy or approves a specific element, make only the explicitly requested changes. Do not rewrite surrounding content or alter approved lines. This has been called out multiple times.

**Do not cave immediately when pushed back on.** If Allie pushes back, evaluate whether the pushback is correct. If it is, acknowledge the error clearly and correct. Do not immediately abandon a correct recommendation just because she's frustrated.

**Apologies don't give time back.** Acknowledge errors clearly and fix them. Move on. Extended apology is not useful.

**Copy standards (non-negotiable for MTM):**
- No "built to last," "works as hard as you do," "clean and straight"
- Do not refer to offers as "promos"
- No three-word sentence fragments
- No excessive em dashes
- No "if you've been waiting for the right time, this is it"
- No AI-sounding patterns — copy should sound like someone who actually knows trailers
- Email CTAs use buttons, never raw URLs in body text
- Financing/payment claims must be qualified clearly
- Always mention both steel and aluminum where relevant
- Do not reference dump bodies or stock trailer availability in social/ad copy
- Do not position MTM against dealers — MTM sells direct AND through dealers

**MTM brand accuracy:**
- MTM Rentals does NOT automatically lead to Pathway to Ownership — separate intentional program requiring its own agreement
- MTM Capital is in-house financing, separate entity from trailer sales
- Direct relationship with customers is a core positioning point
- "39'" not "40'" for aluminum long frameless trailer

---

*LET'S PULL TOGETHER*