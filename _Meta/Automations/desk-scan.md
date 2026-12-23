---
type: reference
created: 2026-11-04
tags: [automation, launchd, desk, gmail, granola]
---

# desk-scan — "did I miss anything?" → desk Suggestions inbox

**Purpose:** every morning, read Allie's meeting notes and email and send anything that looks like a request that isn't already on the [[MTM Marketing Request Desk — Build Debrief|MTM Marketing Request Desk]] to its **Suggestions** tab. Allie clicks **Add** (opens a prefilled new request to check) or **Dismiss** (never comes back). Nothing lands on the board by itself.

| Piece | Path |
|---|---|
| Script | `~/mtm-desk-scan/scan.py` (`--dry-run`, `--days N`, `--only notes|email`) |
| Python (FDA-granted, shared) | `~/mtm-granola-verify/venv/bin/python` |
| launchd job | `~/Library/LaunchAgents/com.mtm.deskscan.plist`, daily **8:45** (after the 8:00 Granola chain). **Loaded 2026-11-04**; 2-week first pass run that day. No run-at-login: a missed day is covered next run, since it reads "since last run" |
| State | `~/mtm-desk-scan/state.json` (last run + which note versions were read) |
| Logs | `~/mtm-desk-scan/logs/scan.log` (ends `=== done: N error(s) ===`) |
| Desk access | same Keychain key as `/desk`; sends a custom User-Agent (Cloudflare blocks Python's default) |

## What it reads (Allie 2026-11-04: "everything and everyone should count")
- **Meeting notes in the vault:** any note with `type: meeting` or `granola_id` in `01 - Projects`, `02 - Areas`, `_Granola Inbox` that's new or changed since last run. Uses the **scrubbed + verified** vault copies, never raw transcripts. Sections the [[desk-agenda]] job wrote are skipped (already desk items).
- **14-day limit on notes (added 2026-12-23):** a note is skipped when its *meeting date* is more than 14 days old, even if it was just edited. The date comes from the filename, then the frontmatter, then the file's creation date.
	- Why: the 12/18 vault audit and 12/21 scrub edited old notes, and the scan sent 35 old asks to Suggestions.
	- Tradeoff: a new to-do typed into a note older than 14 days is not picked up.
	- If the job has not run for more than 14 days, it reaches back to its last run. `--days N` also reaches back further.
	- Setting: `MAX_NOTE_AGE_DAYS` in `scan.py`. Previous version: `scan.v2.bak`.
- **Gmail:** everything received since last run, inside and outside MTM, minus Promotions/Social tabs. Claude triages by subject/snippet and opens anything that might be an ask.
- Counts asks from anyone **and Allie's own commitments**.
- **First run looked back 14 days.**

## Research (added 2026-11-05)
For each suggestion Claude also searches the vault (Grep/Read, `--add-dir` the vault) and Gmail for the type's checklist answers + due date, and returns `details` + `sources`. Code drops any value without a source or that's a non-answer ("not specified", "TBD"…). Background goes to `_context` → the request's Notes. Runs are slower (a few minutes per batch); daily volume is small.

## How it avoids repeats
Claude sees every desk request and every earlier suggestion (incl. dismissed) and skips the same ask; the desk also rejects same source + same title. Dismissed = never back.

## Cost/speed
One headless Claude call per batch of notes (~40 KB) and per 3-day email window. Daily run ≈ a few minutes. Rides the Claude sign-in on this Mac (same as the Granola jobs).

## Health
Watched by [[health-check]] once loaded: daily completion within 30h, ERROR lines, `launchd.err.log`, and `claude failed` (sign-in problem → `claude auth login`).

## Morning folder-permission alert (resolved 2026-11-10)
This is the only job where Claude itself opens the vault on the Desktop (`--add-dir` + Read/Grep/Glob), so macOS asked Allie for Desktop access most mornings, likely again after each Claude Code update (the run on 11/10 sat 37 minutes waiting on it). Fix chosen by Allie: **Full Disk Access for `claude`** (System Settings → Privacy & Security → Full Disk Access), switched on 2026-11-10. Not yet proven across a Claude update. Fallback if the alert returns: have the job's Python copy the vault notes into `~/mtm-desk-scan/` and point Claude at the copy.

## Pending decision
Phone notification when new suggestions arrive: Allie decides 11/5 (reminder routine `trig_015o48GkHQ6EtQTpi8HtKFYj`). Not built yet.
