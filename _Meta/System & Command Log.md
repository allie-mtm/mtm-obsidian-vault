---
type: reference
created: 2026-06-29
---

# System & Command Log

A deliberate logbook of **meaningful, long-term terminal commands** run across my Macs — scripts I create, settings I change, and setup commands I want to remember later. *Not* a record of every `ls` and `cd`.

The whole point is the **Why** — so a command makes sense months from now.

## How to add an entry

From any terminal:

- `logthat "why I did this"` — logs the command I **just ran**, plus my note.
- `logcmd "the command" "why I did this"` — logs an exact command + note.

Entries append below, newest at the bottom. Each is tagged with the machine it ran on, so logs from all my computers land here together (synced via Obsidian Sync).

---

<!-- entries appended below -->

## 2026-06-29 10:15 — Allie’s MacBook Pro
**Where:** `~`  
**Why:** Set up the Obsidian system & command logger (logcmd / logthat). This is the first entry — confirms the logger works.

```
source ~/.zshrc
```

## 2026-06-29 10:35 — Allie’s MacBook Pro
**Where:** `~`  
**Why:** Stop this MacBook from ever sleeping (permanent power setting). Wanted it to stay awake 24/7 for long syncs/uploads and overnight jobs. Needs `sudo`; run it in the real Terminal app (the `!` prompt can't take a sudo password). Display still sleeps after 10 min — that's only the screen, the Mac stays running.

```
sudo pmset -a sleep 0 disablesleep 1
```

**Before this change:** `sleep 1` (slept after 1 min), `disablesleep 0`, `displaysleep 10`.
**To UNDO (go back to normal sleep):**

```
sudo pmset -a sleep 1 disablesleep 0
```

**Check current setting anytime:** `pmset -g | grep sleep`

## 2026-07-09 15:12 — Allie’s MacBook Pro
**Where:** `~/mtm-granola-filer`
**Why:** Built the **Granola Inbox auto-filer** — the missing "organize" half of the Granola pipeline (verify already existed). Reads the vault's own routing rules live from `CLAUDE.md` and, via `claude -p`, moves each new inbox note to its department folder. Safety posture "file clear cases, flag the rest": suspected duplicates / ambiguous routing go to `_Granola Inbox/_Review/` with a sidecar reason — never deleted, never auto-merged. Runs verify-first so notes are transcript-corrected before they move. Scheduled daily 08:00 + RunAtLoad (Mac is often closed at 8am). Same FDA venv binary as mtm-granola-verify. Decisions logged to `_Granola Inbox/Filing Log.md`.

```
cp ~/mtm-granola-filer/com.mtm.granolafiler.plist ~/Library/LaunchAgents/
launchctl load -w ~/Library/LaunchAgents/com.mtm.granolafiler.plist
```

**To pause:** `launchctl unload ~/Library/LaunchAgents/com.mtm.granolafiler.plist`
**Run by hand:** `cd ~/mtm-granola-filer && ./run.sh` (dry run) or `./run.sh --write`

## 2026-07-10 15:30 — Allie's MacBook Pro
**Where:** `~/mtm-healthcheck`, `~/mtm-migration`, `~/Library/LaunchAgents`
**Why:** Hardened all automations ahead of the Claude **Team-plan migration** (Daniel's 7/10 email — the personal account will close, killing the Claude CLI login both Granola jobs depend on). Five changes, all documented in the vault at `_Meta/Automations/`:
1. **Health-check watchdog** (`~/mtm-healthcheck`, daily 08:30 + login) — every automation used to fail *silently*; now any failure alerts my phone (ntfy app, topic in `config.json`) + email via Mail.app. Deliberately does NOT use Claude — if Claude auth is what broke, a Claude-based alerter would be dead too. Both channels tested working.
2. **Single-instance lock in verify.py** — the standalone verify job and the filer's verify-first pass used to race (two simultaneous runs at Friday 8am / every login = duplicate Opus spend, interleaved writes). Second run now waits its turn.
3. **Standalone verify job: Friday 08:00 → Sunday 07:30 backstop, RunAtLoad off** — the daily filer already verifies every morning, so the Friday run was redundant *and* the race source. Kept weekly as a backstop in case the filer itself breaks.
4. **Filer now ABORTS filing when verify-first fails** — previously it filed unverified notes, and since verify only scans the inbox root, they'd stay unverified forever. Now the inbox stalls (safe) and the health-check alerts.
5. **copy-sync RunAtLoad on** — a Mon/Thu 9am slot missed with the lid closed now catches up at next login instead of waiting days.

Also built **migration scripts**: `~/mtm-migration/preflight.sh` (run right before migrating: vault zip + account snapshot + baseline dry-runs + checklist) and `postflight.sh` (run after re-login: probes Claude auth **and Opus access**, dry-runs everything, PASS/FAIL table). Validated end-to-end today.

```
launchctl load -w ~/Library/LaunchAgents/com.mtm.healthcheck.plist
```

**Health check now:** `/usr/bin/python3 ~/mtm-healthcheck/healthcheck.py --force`
**Test alerts:** `... --test` · **To pause:** `launchctl unload ~/Library/LaunchAgents/com.mtm.healthcheck.plist`
**Migration day:** `~/mtm-migration/preflight.sh` → migrate → `claude` re-login → `postflight.sh`

## 2026-07-21 15:55 — Allie’s MacBook Pro
**Where:** `~/mtm-granola-scrub`
**Why:** Built a new automation that strips PERSONAL content (off-topic chatter, private-life remarks, gossip about MJ/leadership) out of Granola meeting notes AND transcripts. Safety model: the model only returns exact verbatim quotes to delete — the script deletes just those spans and leaves everything else byte-for-byte identical (never rewrites); any span it can't find is left in place. Untouched originals (note + transcript) are copied to `~/mtm-granola-private-originals/` (OUTSIDE the vault) before any edit, with an audit trail in `Scrub Log.md` there. It runs FIRST in the daily filer chain (scrub → verify → file); if it fails the filer aborts filing. Backfilled the 5 inbox notes: 18 spans removed, 0 errors. Docs in vault `_Meta/Automations/granola-scrub.md`.

```
cd ~/mtm-granola-scrub && ./run.sh --write
```

## 2026-07-23 08:42 — Allie’s MacBook Pro
**Where:** `~/mtm-healthcheck`
**Why:** Made the health-check **recovery-aware** to stop a nuisance false alarm. On 2026-07-22 the filer hit a one-time `claude failed (rc=1)` on the Sales Team Weekly note; the 2026-07-23 08:02 run re-filed it cleanly (0 errors), but at 08:30 the watchdog still pinged my phone because it flagged any error/`claude failed` line within the last 26h regardless of whether a later run had already recovered it (its "LIKELY AUTH/MODEL PROBLEM" text is a canned guess, not a live auth test — my login was fine). Fix: added `last_clean_completion_ts()` + `live_errors()` — an error only counts as a live problem if NO clean run (`=== done: … 0 error(s) ===`, or `=== done ===` for sync) completed after it. A genuinely still-broken job (latest run ended dirty) still alerts; verified with both a recovered-case and still-broken-case test. Applied to checks 1/2/3/5. Docs updated in `_Meta/Automations/health-check.md`.

```
/usr/bin/python3 ~/mtm-healthcheck/healthcheck.py --force
```

**Verify anytime:** a clean morning logs `all healthy` (exit 0); it only pings phone+email on a still-live problem.

## 2026-07-23 08:55 — Allie’s MacBook Pro
**Where:** `~/mtm-copy-sync`
**Why:** Fixed copy-sync silently skipping the **Social Copy** tab. On 2026-07-20 three new columns were added to that tab — `Revised Headline` (D), `Revised Body` (G), `Revised Description` (J) — which broke the script's exact-match header check, so the whole tab was skipped every run (logged only as a WARNING → no health-check alert). That left 32 Approved social rows unsynced/unstamped, which is why the sheet showed no syncs. Updated `SOCIAL_HEADER` + `SOCIAL_FIELDS` to the new 16-column layout; per Allie's call the sync uses the ORIGINAL columns only (the Revised columns map to throwaway field names and are ignored; headline char-count now computes from the original text). Verified with a dry-run: Social Copy detected, 32 blocks to append, 1 duplicate self-healed. Left the live write to the scheduled Thu 09:00 run. Docs updated in `_Meta/Automations/copy-sync.md`.

```
cd ~/mtm-copy-sync && venv/bin/python sync.py --dry-run
```

**Gotcha:** the header is matched exactly — if the sheet's columns change again, update `SOCIAL_HEADER`/`SOCIAL_FIELDS` (same length) or the tab skips silently.

## 2026-07-23 09:15 — Allie’s MacBook Pro
**Where:** `~/Desktop/MTM Trailers/_Meta`
**Why:** Meta cleanup — removed set-up-but-never-adopted notes. Allie never referenced the Bases dashboard, and Home.md was an empty duplicate "command center." Moved `Dashboard.md`, `Vault Dashboard.base`, `Home.md`, and the `MTM Visual Style.md` swatch page to the macOS Trash (recoverable, not hard-deleted). KEPT the `mtm-brand.css` snippet enabled so the vault stays on-brand; the fresh/aging/stale aging-callout system remains defined but unused (no forced workflow). Rationale captured in `_Meta/Decision Log.md`.

```
mv "Dashboard.md" "Vault Dashboard.base" "Home.md" "MTM Visual Style.md" ~/.Trash/
```

**To undo:** restore from Finder → Trash (each file individually, before the Trash is emptied).

## 2026-08-13 15:30 — Allie's MacBook Pro
**Where:** `~/Desktop/mtm-media-tracker` + Cloudflare (MTM account)
**Why:** Built and shipped the **Paid Media Tracker** app (v1→v38 over Aug 10–13) replacing the shared-sheet paid-media workflow. Full detail in [[Paid Media Tracker — Build Debrief]]. Long-term conventions worth remembering: every update = bump `BUILD` in `dist/_worker.js` + new `mtm-media-tracker-v<N>.zip` (keep old zips — v38 restored the Reconcile code from the v32 zip after an edit accidentally deleted it); DB changes ship as `migration-v<N>.sql` pasted in the D1 console (**D1 aborts a batch at the first error** — verify later statements actually ran); Cloudflare cron numeric weekdays ≠ standard cron (use `TUE` not `2`).

```
cd ~/Desktop/mtm-media-tracker/dist && zip -r ../mtm-media-tracker-v<N>.zip . -x ".*"
```

**Gotcha:** the live version is always the footer's "Build v<N>" — trust that over memory of what was deployed.

## 2026-10-09 08:41 — Allie's MacBook Pro
**Where:** `~/mtm-lp-reporter/` + LaunchAgent `com.mtm.lpreporter` + vault `02 - Areas/Reporting/Landing Page Performance/`
**Why:** Built the **LP Performance Auto-Reporter** so Allie never hand-updates landing-page stats. Weekdays 7:30 AM (through **Fri Oct 30 2026**, per a requested Oct-31 end date; the job self-removes after), it writes lifetime **views + submissions + conversion** for the *0% APR Friends & Family* LP (HubSpot contentId `222196897721`) into `0% APR Friends & Family — LP Performance.md`; the Oct 14 MJ-Weekly note links to it.

Two gotchas that shaped the design:
1. **No standalone HubSpot key possible.** HubSpot deprecated private apps → Service Keys, but the CMS-analytics scope (`cms.performance.read` / `cms-analytics-api-access`) needed for page views is **paywalled behind a higher CMS Hub tier** — greyed out even for a Super Admin, in both key types. So the job reads through **Claude's HubSpot connection** instead (`claude -p` headless + `--allowedTools mcp__claude_ai_HubSpot__get_content_analytics_report`); `report.py` then writes the note deterministically.
2. **macOS TCC blocks launchd writes to `~/Desktop`.** The job must run under a Python binary that already has Full Disk Access — reused `/Users/mtm-allie/mtm-granola-verify/venv/bin/python` (the Granola filer's interpreter). `/usr/bin/python3` fails with `PermissionError: Operation not permitted` on the vault.

**To extend/add pages:** edit `END_DATE` / `PAGES` in `~/mtm-lp-reporter/report.py`.

## 2026-10-21 09:25 — Allie's MacBook Pro
**Where:** `~/mtm-ai-dept/` (git repo) + vault `01 - Projects/Active/Website GA4 & CRO/Review Queue/`
**Why:** Built the **AI content department**: a Claude Code project whose only job is to make GEO content deliverables good before Allie sees them, by having agents challenge each other (two writers → editor → five critics → rebuttal → judge, ≤3 rounds) and attaching a review record. Not automation: nothing is scheduled; Allie triggers each loop.

```
mkdir -p ~/mtm-ai-dept && cd ~/mtm-ai-dept && git init
# rulebook CLAUDE.md · .claude/agents/*.md (10 roles) · rubrics/ · ledger/allie-feedback.md
# .claude/settings.json = deny list on every live-change tool (HubSpot manage_*, Drive writes, Gmail non-draft, Calendar, browser clicks, rm/mv/curl/git push…)
# .claude/hooks/fence.sh = PreToolUse: blocks Write/Edit outside out/ runs/ ledger/ + the vault project folder; blocks mutating shell; STOP file blocks everything
# workflows/topic-proposal.js = the loop (run via Claude Code's Workflow tool)
# scripts/run-log.sh <slug> = post-run log + git commit (written by the script, not an agent)
# scripts/mirror-to-vault.sh <folder> = copy out/<folder> → vault Review Queue
```

Trusted the folder for headless runs: `~/.claude.json → projects["/Users/mtm-allie/mtm-ai-dept"].hasTrustDialogAccepted = true` (otherwise `claude -p` ignores the project allow-list).

**Gotchas:** (1) the fence only applies to sessions started in this folder (or `claude -p` from it); runs happen from here on purpose. (2) `sed -i.bak` slipped the first regex (needed a trailing space); fixed. (3) macOS has no `timeout` command; don't wrap `claude -p` in it. (4) Headless runs count against the Claude plan like any session.

## 2026-10-22 14:30 — Allie's MacBook Pro
**Where:** `~/mtm-hubspot-backup/` + LaunchAgent `com.mtm.hubspotbackup` (pending) + health-check integration + snapshots in `~/HubSpot-Backups/` and `…/My Drive/HubSpot Backups/`
**Why:** Built the **HubSpot CRM backup** — HubSpot has no customer-restorable automatic backup (the recycle bin only covers single deletes, not a bad bulk edit or a workflow overwriting a property across thousands of records), and as Claude writes more into the CRM, MTM had **zero** backup coverage. First verified no backup already existed in the portal (checked Private/Legacy Apps, all 25 Connected Apps, no recurring export). Daily 02:00 full snapshot of prod portal 44009009 → JSONL (all properties + associations) + CSVs + schema + manifest, zipped, kept local **and** mirrored to Google Drive, rotated 14 daily / 8 weekly / 12 monthly. Full detail in [[hubspot-backup]].

Design notes worth remembering:
1. **Two-phase pull beats the URL-length wall.** HubSpot objects have 400+ properties — can't list them in a GET URL. So: page the list endpoint for ids+associations only, then `POST /batch/read` 100 ids at a time with all property names in the **body**. Handles any property count / volume.
2. **Read-only key, clipboard→file.** A read-only HubSpot **Service Key** (no write scopes) — NOT a legacy Private App; Service Keys are HubSpot's current supported auth on the new developer platform (confirmed 2026-10-23 in the portal; MTM already uses them for the Claude Dashboard + 4D Quote Builder). Stored only in `~/mtm-hubspot-backup/.secrets/token` (chmod 600) via `pbpaste > …` so it never touches the chat, script, config, or logs. Allie creates it (`SETUP-TOKEN.md`); `automation` scope enables workflow-blueprint capture; `--selftest` names any missing scope.
3. **Reused the FDA interpreter** `~/mtm-granola-verify/venv/bin/python` so the Google Drive (CloudStorage) write isn't blocked by macOS TCC — same trick as the LP reporter.
4. **stdlib only** (no pip) so a launchd job can't break on a missing package; alerts via the existing ntfy+email channels; the health-check `check_backup()` guards it but stays silent until the plist is loaded.

```
/usr/bin/python3 ~/mtm-hubspot-backup/backup.py --selftest   # prove token+scopes
/usr/bin/python3 ~/mtm-hubspot-backup/backup.py              # real backup
```

**Activated 2026-10-26:** read-only Service Key created (ID 58386765); self-test clean; first real backups ran clean (92,092 records, 103.8 MB, local+drive, 0 errors); workflow capture upgraded to full per-flow blueprints (desc + trigger + steps; 107 flows); `com.mtm.hubspotbackup` installed in `~/Library/LaunchAgents/` + loaded (daily 02:00) + added to the health-check `EXPECTED_JOBS`. **LIVE + self-monitored.** Runtime ≈27 min (lists-membership pull dominates). To pause: `launchctl unload ~/Library/LaunchAgents/com.mtm.hubspotbackup.plist`.

## 2026-10-23 08:03 — Allie's MacBook Pro
**Where:** `~/.claude/settings.local.json` (Claude Code allow-list for sessions started in `~`)
**Why:** Cleared a Claude Code warning about a leftover allow rule (`awk '/16:33:34.*Granola verify start/…' verify.log`, saved during the July Granola verify backfill). Its `*` made it a wildcard. While in there, removed **176 dead one-off rules** (543 → 367): old filenames, versioned zips, past-session scratchpad paths, one-time `rm`/`mv`/`cp`, headless-Chrome screenshots.

Kept on purpose: every rule mentioning `~/mtm-*` automation folders, `run.sh`, `launchctl`, venvs or `claude -p`; all web-domain/connector/skill rules; broad rules (`python3 *`, `curl *`, `osascript *`). The automations don't read this file anyway: the Granola scrub/verify/filer jobs only send text to Claude and get text back, and the LP reporter passes its own `--allowedTools`.

**Backup / undo:** if something I use regularly starts prompting for permission, approve it once, or restore the whole list:
```
cp ~/.claude/settings.local.json.bak-20261023 ~/.claude/settings.local.json
```

## 2026-11-04 09:25 — Allie's MacBook Pro
**Where:** `~/Stations`, `~/Desktop/Claude Stations`, `~/.claude`
**Why:** Set up **Claude Stations** — per-job Claude Code chat hubs so the two most-reopened chats (Marketing Management notes, Paid Media Tracker) stop getting lost in the 72-session home-folder `/resume` pile, and so long chats stop silently deteriorating (the biggest one had been context-summarized 5× over 12 days). Each station = a folder with a `CLAUDE.md` job description (chats launched from it are scoped to it) + a Desktop double-click icon that runs a health check (summarized ≥2× / ≥7 days / ≥50 MB → asks resume vs new) then `claude --continue`. Memory stays shared via a symlink from each station's `~/.claude/projects/<station>/memory` to the home-folder memory (tested from a fresh chat). Added a global status line (`~/.claude/statusline.sh`, wired in `settings.json`; backup `settings.json.bak-20261104`) showing context % + times summarized. Marketing Management station picks the note from the Google Calendar event (first instance whose START is after now, Chicago time) — never the weekday. Full doc: [[Claude Stations]].

```
mkdir -p ~/Stations/marketing-management ~/Stations/_bin "~/Desktop/Claude Stations"
ln -s "~/Desktop/MTM Trailers" ~/Stations/marketing-management/vault      # CLAUDE.md imports @vault/CLAUDE.md
for p in -Users-mtm-allie-Stations-marketing-management -Users-mtm-allie-Desktop-mtm-media-tracker; do
  mkdir -p ~/.claude/projects/$p && ln -s ../-Users-mtm-allie/memory ~/.claude/projects/$p/memory; done
chmod +x ~/Stations/_bin/station-launch.sh "~/Desktop/Claude Stations/"*.command ~/.claude/statusline.sh
# settings.json: "statusLine": {"type":"command","command":"~/.claude/statusline.sh","padding":0}
```

## 2026-11-04 09:40 — Allie's MacBook Pro
**Where:** `~/Stations/_bin`, `~/Desktop/Claude Stations`
**Why:** Custom Finder icons for the Claude Stations folder + both launchers so they're distinguishable from generic folders/scripts. No PyObjC or `fileicon` on this Mac, so used a 10-line Swift script (`NSWorkspace.setIcon`) that ships with the Command Line Tools. Icon art rendered from HTML with headless Chrome (real MTM Icon.svg for the folder, not a redraw). Sources kept in `~/Stations/_icons/`.

```
swift ~/Stations/_bin/seticon.swift ~/Stations/_icons/folder.png  "~/Desktop/Claude Stations"
swift ~/Stations/_bin/seticon.swift ~/Stations/_icons/mm.png      "~/Desktop/Claude Stations/Marketing Management.command"
swift ~/Stations/_bin/seticon.swift ~/Stations/_icons/tracker.png "~/Desktop/Claude Stations/Media Tracker.command"
```

## 2026-11-04 10:30 — Allie's MacBook Pro
**Where:** `~/Desktop` → `~/Documents/Desktop Archive/2026-11-04/`
**Why:** Desktop cleanup — 78 items down to 8 folders. Moved (never deleted) 70 items into typed subfolders (Screenshots / Campaign folders / Docs & drafts / Images & mockups / Data & exports / Code & notes) plus a **REVIEW/** folder for anything possibly still live (Oct 22–27 Lead-YoY + Meta drafts, the four `mtm-0apr-*` build folders, tracker v63 deploy files, Sales Performance staged copies, direct-mail send list, Remote Access Commands). Index in that folder's `README.txt`. Left in place because paths are hardcoded: vault, Claude Stations, mtm-media-tracker, mtm-4d-quote-builder, uptime-club-cloudflare, MTM Brand - Claude Reference (+ active Spec Sheets Pilot and 4D-demo-landing). Switched the Desktop from *Sort by Name* to *None* so icons can be pinned, then placed vault + Claude Stations bottom-left (x≈340–480, clear of the Stage Manager strip) and the six source folders in a top-right column via Finder AppleScript. *Follow-up:* the AppleScript positions didn't match what Allie saw (Stage Manager strip + external display), so she placed the icons by hand — the layout is hers from here; never reposition Desktop icons programmatically again.

```
mv -n ~/Desktop/<item> "~/Documents/Desktop Archive/2026-11-04/<type>/"   # ×70
osascript -e 'tell application "Finder" to set arrangement of icon view options of window of desktop to not arranged'
osascript -e 'tell application "Finder" to set position of folder "MTM Trailers" of desktop to {90, 990}'   # etc.
```

## 2026-11-04 12:00 — Allie's MacBook Pro
**Where:** `~/Desktop/mtm-marketing-request-desk`, `~/.claude/skills/desk/`, Keychain (`mtm-marketing-request-desk`)
**Why:** Built the **MTM Marketing Request Desk** v1 (Cloudflare Pages + D1, same pattern as the other apps) and a global **`/desk`** Claude Code skill so requests from meetings, emails and conversations land in one place with missing details flagged. Trigger is `/desk` on purpose: "log this" already means update the vault, and `logthat`/`logcmd` are this logbook. The access key lives in the Mac Keychain (set by `Connect Claude to the Desk.command`), never a plain file. Detail: [[MTM Marketing Request Desk — Build Debrief]].

```
python3 tools/build.py v1                      # → mtm-marketing-request-desk-v1.zip (Allie deploys per DEPLOY.md)
~/.claude/skills/desk/desk.sh meta|list|get|add|update|note   # what /desk calls
security find-generic-password -s mtm-marketing-request-desk -a desk-key -w   # where the key lives
```

## 2026-11-04 10:55 — Allie's MacBook Pro
**Where:** Stage Manager prefs (`com.apple.WindowManager`)
**Why:** Desktop icons looked "unsorted" because Stage Manager was hiding desktop items until the wallpaper is clicked, and the icons live on the MacBook (main) screen while the terminals are on the external ViewSonic. Allie chose: keep icons on the MacBook screen, always show them. Same as System Settings → Desktop & Dock → Stage Manager → *Show desktop items* ON.

```
defaults write com.apple.WindowManager HideDesktop -bool false
defaults write com.apple.WindowManager StandardHideDesktopIcons -bool false
```

## 2026-11-04 14:00 — Allie's MacBook Pro
**Where:** `~/mtm-desk-agenda`, `~/Library/LaunchAgents/com.mtm.deskagenda.plist`, `~/mtm-healthcheck/healthcheck.py` (backup `.bak-20261104-deskagenda`), `~/Stations/marketing-management/CLAUDE.md`
**Why:** Desk items marked "Discuss with MJ" now flow into the upcoming Marketing Management note every morning, so anything captured from the phone or `/desk` is on MJ's agenda without a second step. Calendar picks the note (same rule as the station). Only the calendar lookup uses Claude. Health-check watches it once loaded. Detail: [[desk-agenda]].

```
~/mtm-granola-verify/venv/bin/python ~/mtm-desk-agenda/agenda.py --dry-run   # preview
launchctl load ~/Library/LaunchAgents/com.mtm.deskagenda.plist              # switched on after the desk v2 deploy
```

## 2026-11-04 14:30 — Allie's MacBook Pro
**Where:** `~/mtm-desk-scan`, `~/Library/LaunchAgents/com.mtm.deskscan.plist`, `~/mtm-healthcheck/healthcheck.py`
**Why:** "Did I miss anything?" backstop for the desk. Each morning Claude reads new/changed meeting notes (scrubbed vault copies) and Gmail, and sends possible requests to the desk's Suggestions inbox for Allie to Add or Dismiss. Runs at 8:45 after the Granola chain. Detail: [[desk-scan]].

```
~/mtm-granola-verify/venv/bin/python ~/mtm-desk-scan/scan.py --dry-run --days 3   # preview
launchctl load ~/Library/LaunchAgents/com.mtm.deskscan.plist                      # switched on after desk v3 deploy
```


## 2026-11-04 14:25 — Allie's MacBook Pro
**Where:** claude.ai cloud routine `trig_01AoEKSVMWSUwMMm9LZkgBVx` (edited through Claude Code's routines API, no local files) + cloud environment "Default"
**Why:** Expanded the Friday "Ken's HubSpot automation" check into a report on **everyone's** Claude activity in HubSpot. Claude writes are identified by HubSpot's "HubSpot connector for Claude" app (id 16228553) and per-person connector user ids (Ken 93788518; Allie 91640090, excluded). Flag policy relaxed at Allie's request: activity log first, RED only for things that are really off (closed-stage moves, primary-owner/amount changes, etc.); secondary-owner changes and editing other reps' contacts are normal. Retired the "never touch Erin Montgomery / Dave Ryan" rule (came from Ken's own manual-integration days). Email goes via Resend using the env's network secret + allowed domain (set 2026-10-26). Detail: [[hubspot-claude-weekly-check]].

```
# in Claude Code: /schedule → list / update routine trig_01AoEKSVMWSUwMMm9LZkgBVx
# routine page: https://claude.ai/code/routines/trig_01AoEKSVMWSUwMMm9LZkgBVx
# confirm who has Claude connected: HubSpot → Settings → Connected apps → "HubSpot connector for Claude" → +N more
```

## 2026-11-16 12:55 — Allie's MacBook Pro
**Where:** `~/Stations/_bin/station-launch.sh`, `~/Stations/_bin/make-profiles.swift`, `~/Stations/_profiles/`, Terminal → Settings → Profiles
**Why:** Per-station Terminal window colors so Allie can bounce between open station windows by color (her picks, after a first all-dark set looked like one shade: mint Marketing Management, brick-red Media Tracker, construction-yellow 4D Quote Builder, teal Request Desk, purple Warranty Center, charcoal Spec Sheets — high contrast, no two alike). Six `.terminal` profiles were cloned from *Clear Dark* and imported; the launcher now finds its own tab by `tty` and switches it to the profile named after the station, and sets the window title. Detail + table: [[Claude Stations]].

```
swift ~/Stations/_bin/make-profiles.swift          # regenerates ~/Stations/_profiles/*.terminal (edit hex list at top)
open ~/Stations/_profiles/"Media Tracker.terminal"   # imports into Terminal (close the window it opens)
# re-import gotcha: an existing profile of the same name is kept and the new one lands as "Name 1" — delete the old, rename "Name 1" back:
osascript -e 'tell application "Terminal" to delete settings set "Media Tracker"' -e 'tell application "Terminal" to set name of settings set "Media Tracker 1" to "Media Tracker"'
```
