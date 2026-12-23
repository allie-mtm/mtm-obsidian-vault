---
type: reference
created: 2026-11-04
tags: [meta, claude, stations, terminal, workflow]
---

# Claude Stations

**Problem solved:** every Claude Code chat used to start from the home folder, so `/resume` showed one giant pile (72 chats by Nov 2026) and the most-used ones kept getting lost. Long-running chats also deteriorated — the biggest one had been context-summarized 5× over 12 days.

**A station** = a folder with a `CLAUDE.md` job description + a double-click launcher. Chats started from that folder are scoped to it (`/resume` and `claude --continue` only see that station's chats), the station file reloads the full job every time, and memory is shared across all stations. The vault stays the brain — stations write to it, they don't replace it.

## Launchers (Desktop → `Claude Stations` folder)

| Icon | Station folder | Job |
|---|---|---|
| **Marketing Management.command** | `~/Stations/marketing-management/` | Keeps the **upcoming** MJ Weekly *Marketing Management* note current — add items, pull from an email (Gmail) or a meeting (Granola), create the note if it doesn't exist. |
| **Media Tracker.command** | `~/Desktop/mtm-media-tracker/` | Iterating on the Paid Media Tracker app (source folder *is* the station). |
| **Spec Sheets.command** | `~/mtm-spec-sheets/` | Turn an engineering drawing (dropped in `intake/`) into a branded 1-page sales spec sheet. Engine + `/specsheet` skill; draft → review → final; every value sourced to the drawing (provenance report), nothing guessed. |
| **MTM Marketing Request Desk.command** | `~/Desktop/mtm-marketing-request-desk/` | Work on the MTM Marketing Request Desk app (source folder *is* the station): features, fixes, zip + SQL deploy handoffs, the desk-voice hourly run (spoken requests + Trello briefs), the desk-agenda (7:00) and desk-scan (8:45) jobs, and big desk passes. Added 2026-11-10. |
| **MTM Warranty Center.command** | `~/Desktop/mtm-warranty-center/` | Work on Drake's MTM Warranty Center app (source folder *is* the station): features, fixes, smoke tests, zip deploy handoffs, HubSpot Warranty pipeline + Acumatica packets/imports, Drake's SOP + Cheat Sheet. Added 2026-11-11. |
| **4D Quote Builder.command** | `~/Desktop/mtm-4d-quote-builder/` | Work on the 4D Quote Builder (source folder *is* the station): features, fixes, price/option data, HubSpot sync, the in-app Feedback list, zip deploy handoffs. Added 2026-11-11. |
| **Mac Link M5.command** | `~/Stations/mac-link/` | Talks to the Claude on the M4 laptop (session name **Mac Link M4**). Say "tell my other computer to..." Added 2026-12-16. |

### Inventory Week Projects (temporary, added 2026-12-23)

Eight one-project stations in `Desktop/Claude Stations/Inventory Week Projects/`: 01, 02, 03, 05, 13, 14, 15 and 16. Open one and say **start**, on the Mac or from the phone.

- Station folders: `~/Stations/inventory-week/<number>-<name>/`. Each `CLAUDE.md` points to its brief in the vault: [[00 - Start Here]]
- They use the `link` launch option, so each shows on the phone under its project name and only one window opens per project
- Default Terminal color; icons are `~/Stations/_icons/iw-*.png`
- **When the projects are done:** remove the launcher folder, `~/Stations/inventory-week/` and the matching lines in `~/.claude/statusline.sh`

Double-click → Terminal opens in the station → health check → auto-resumes the last chat (or starts fresh if there's none).

## How "the" Marketing Management note is chosen

- Source of truth = the Google Calendar event **"Marketing Management"** (organizer MJ). Instances move around (Mon/Thu mornings happen), so the station reads the calendar every time — never the weekday.
- **Upcoming = first instance whose START is after now** (Chicago time). Once a meeting has started, new items go to the *next* one.
- Note = `02 - Areas/Leadership & Strategy/MJ Weekly/YYYY-MM-DD Marketing Management.md`, dated by the instance's actual start date. Created with the standard frontmatter if missing. If a future-dated note exists whose date no longer matches the calendar (meeting moved), it's renamed, not duplicated.
- Each item = its own `##` section at the bottom (house rule); never a grouped to-do list; existing sections untouched; `status: raw` until Allie finalizes.

## Deterioration guard (two layers)

1. **Launcher health check** (before resuming). Reads the station's latest chat log and prints: started date, message count, times summarized, size. Flags and asks *resume / new* if any of: **summarized ≥ 2×**, **≥ 7 days old**, **≥ 50 MB**. Otherwise resumes silently. Thresholds live at the top of `~/Stations/_bin/station-launch.sh`.
2. **Status line** (bottom of every Claude window, all chats, not just stations): `📍 Station │ model │ ctx NN% │ summarized N×`. Green < 60% context, yellow ≥ 60%, red ≥ 80% with "⚠ start a fresh chat soon". Script: `~/.claude/statusline.sh`, wired via `statusLine` in `~/.claude/settings.json`.
3. Each station's `CLAUDE.md` also tells Claude: if your context opens with a summary, re-read this file and say so once.

Starting fresh costs nothing — the station file + vault hold the state, not the chat.

## File map

```
~/Stations/
  _bin/station-launch.sh              launcher + health check (shared)
  _bin/seticon.swift                  sets a custom Finder icon on a file/folder
  _bin/make-profiles.swift            builds the per-station Terminal color profiles
  _profiles/<Station>.terminal        the color profiles (import by opening the file)
  _icons/*.png + *.html               icon art (sources + rendered 1024px PNGs)
  marketing-management/CLAUDE.md      station job
  marketing-management/vault → ~/Desktop/MTM Trailers   (symlink; CLAUDE.md imports @vault/CLAUDE.md so vault rules load too)
~/Desktop/mtm-media-tracker/CLAUDE.md station job (lives with the app source)
~/Desktop/mtm-warranty-center/CLAUDE.md   station job (app source; vault symlink + @vault/CLAUDE.md import)
~/Desktop/mtm-4d-quote-builder/CLAUDE.md  station job (app source; vault symlink + @vault/CLAUDE.md import)
~/Desktop/mtm-marketing-request-desk/CLAUDE.md   station job (lives with the app source; vault → ~/Desktop/MTM Trailers symlink + @vault/CLAUDE.md import)
~/Desktop/Claude Stations/*.command   the icons
~/.claude/statusline.sh               status line
~/.claude/settings.json               statusLine entry (backup: settings.json.bak-20261104)
~/.claude/projects/<station>/memory → ../-Users-mtm-allie/memory   (shared memory symlink, per station)
```

## Icons

Custom Finder icons so the folder and each station read at a glance: folder = MTM "M" mark on brand red with a `>_` terminal badge; Marketing Management = charcoal tile, calendar with red header + "MM"; Media Tracker = charcoal tile, bar chart with one red bar; MTM Marketing Request Desk = charcoal tile, kanban board with red header + red "+" badge (`desk.html`/`desk.png`); MTM Warranty Center = charcoal tile, white shield with red top + check (`warranty.*`); 4D Quote Builder = charcoal tile, quote sheet with red "4D" header, price lines + total bar (`quote4d.*`). Sources (HTML → headless Chrome → 1024px PNG) live in `~/Stations/_icons/`; applied with `swift ~/Stations/_bin/seticon.swift <png> <target>` (no extra tools needed). If Finder shows a stale icon, relaunch Finder (⌥-right-click the Dock icon → Relaunch). New station = make a tile in the same style and run `seticon.swift` on its `.command`.

## Window colors (added 2026-11-16)

Each station opens in its own Terminal color profile so open stations tell apart at a glance (Allie bounces between several terminal windows and picks them by color). Allie picked these herself after a first all-dark set read as the same shade — the rule is **high contrast, no two alike**, and ask her before changing a color. The window title is set to the station name too.

| Station | Background | Text |
|---|---|---|
| Marketing Management | mint `#DDF3E4` | dark green |
| Media Tracker | brick red `#8A1F1A` | white |
| 4D Quote Builder | construction yellow `#F2C230` | charcoal |
| MTM Marketing Request Desk | teal `#0F6B6B` | white |
| MTM Warranty Center | purple `#5B2D8E` | white |
| Spec Sheets | charcoal `#1E2328` | white, MTM-red bold |
| Mac Link M5 | hot pink `#C2186B` | white |

How it works: the profiles are cloned from *Clear Dark* by `swift ~/Stations/_bin/make-profiles.swift` (edit the list at the top to change a color), written to `~/Stations/_profiles/<Station>.terminal`, and imported by `open`-ing the file (Terminal adds it under Settings → Profiles and opens a window with it — close that window). **Gotcha:** if a profile with that name already exists, Terminal imports the new one as "Name 1" instead of replacing — delete the old one first (Settings → Profiles → “−”, or AppleScript `delete settings set "Name"`) and rename "Name 1" back. At launch, `station-launch.sh` finds its own tab by `tty` and switches it to the profile named exactly like the station — so the profile name must match the launcher's station name. Tweaks are fine in Terminal → Settings → Profiles (changes stick). Profiles only apply in Terminal.app; a station opened elsewhere just skips the recolor.

## Mac Link (added 2026-12-16)

Two Claude Code sessions on different Macs can message each other through Remote Control.

| Mac | Station / session name |
|---|---|
| M5 (main Claude Code + automation) | **Mac Link M5** |
| M4 (daily laptop) | **Mac Link M4** (built 2026-12-16, same folder layout) |

- Both Macs need to be awake and online, with the station open and signed in to the same Claude account.
- The launcher's third argument, `link`, sets the fixed session name and turns Remote Control on. It also allows only one window at a time; a second double-click brings the open one forward.
- Each Claude sees only the messages, not the other Mac's chat or files. Share files through the vault or Google Drive.
- A message from the other Mac is not Allie's approval.
- Script backups from before this change: `~/Stations/_bin/backup-20261216/`.

## Adding a station

1. `mkdir ~/Stations/<name>` and write its `CLAUDE.md` (job, paths, rules, the chat-health paragraph). Add `vault → ~/Desktop/MTM Trailers` symlink + `@vault/CLAUDE.md` import if it works in the vault.
2. Link memory: `mkdir -p ~/.claude/projects/-Users-mtm-allie-Stations-<name> && ln -s ../-Users-mtm-allie/memory ~/.claude/projects/-Users-mtm-allie-Stations-<name>/memory` (project dir name = folder path with `/` → `-`; avoid spaces in the folder name).
3. New `.command` in `Desktop/Claude Stations/` calling `station-launch.sh "<folder>" "<Name>"`, then `chmod +x`.
4. Add a line to the status line's `case` block so the station name shows, and a row to the table above + [[Vibecoded Apps & Tools]].
5. Color: add the station + a new tint to the list in `make-profiles.swift`, run it, `open ~/Stations/_profiles/<Station>.terminal` to import, and add a row to the Window colors table.

## Known limits / gotchas

- `claude --continue` resumes the most recent *interactive* chat; headless `claude -p` runs in a station folder would confuse the health check — don't run those there.
- The launcher is Terminal.app only (that's how Allie works). From the phone, Remote Control + the station's `CLAUDE.md` still apply if the session was started from the station folder.
- Claude sign-in renewals: when `claude auth login` is needed, every station stops at the login prompt — not a station bug. The sign-in is **per Mac, not per chat** — run `claude auth login` once in any Terminal window and every station, open chat and Remote Control pick it up. (Current sign-in expires 2026-11-10 → 11-13; the second MacBook needs its own login.) Unattended launchd jobs use their own `claude setup-token` and are unaffected.
- Desktop icon layout is Allie's (placed by hand 2026-11-04) — don't reposition Desktop icons with AppleScript.
- Undo everything: delete `~/Stations/`, `Desktop/Claude Stations/`, `~/Desktop/mtm-media-tracker/CLAUDE.md`, the two `~/.claude/projects/-Users-mtm-allie-*` station dirs, and restore `~/.claude/settings.json.bak-20261104`. Color profiles: Terminal → Settings → Profiles → select the station profile → “−”.
