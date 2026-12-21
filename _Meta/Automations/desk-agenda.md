---
type: reference
created: 2026-11-04
tags: [automation, launchd, desk, mj-weekly]
---

# desk-agenda — desk "Discuss with MJ" items → upcoming Marketing Management note

**Purpose:** every morning, anything on the [[MTM Marketing Request Desk — Build Debrief|MTM Marketing Request Desk]] marked **Discuss with MJ** goes into the **upcoming** MJ Weekly *Marketing Management* note, each as its own `##` section, and the desk item is marked "In M/D note" (due date set to the meeting if it had none).

| Piece | Path |
|---|---|
| Script | `~/mtm-desk-agenda/agenda.py` (`--dry-run` shows what it would add, writes nothing) |
| Python (FDA-granted, shared) | `~/mtm-granola-verify/venv/bin/python` |
| launchd job | `~/Library/LaunchAgents/com.mtm.deskagenda.plist` (daily **7:00** + at login, safe to repeat). **Loaded 2026-11-04**, first live run clean |
| Logs | `~/mtm-desk-agenda/logs/agenda.log` (ends `=== done: N error(s) ===`) |
| Desk access | same Keychain key as `/desk` (service `mtm-marketing-request-desk`) |

## Rules (same as the Marketing Management station)
- **Calendar decides the note**, not the weekday: Google Calendar "Marketing Management", organizer MJ, first confirmed instance starting after now (Chicago). Only this lookup uses Claude (headless `claude -p` + Calendar connector), only when something is waiting, retried 3× (the connector occasionally hiccups).
- Note missing → created with the standard frontmatter. A future-dated note with no matching meeting (meeting moved) → **renamed**, not duplicated. Past notes never touched.
- Never duplicates: skips writing if the note already has a `## ` heading with the same title or the item's `(#N)` desk line, but still marks it on the desk.
- Only **MJ** is automatic. Other "Discuss with" names are tracked on the desk only.

## Gotcha
The desk sits behind Cloudflare, which **blocks Python's default User-Agent (error 1010)**. The script sends `mtm-desk-agenda/1.0`. Any future Python script that calls the desk needs its own User-Agent too.

## Health
Watched by [[health-check]] (stays quiet until the job is loaded): daily completion within 30h, ERROR lines, non-empty `launchd.err.log`, and `claude failed` (= Claude sign-in problem; run `claude auth login`).

## After the meeting
In the Marketing Management station, tell Claude the outcome; it updates the note section **and** the desk item (note + status). See the station's `CLAUDE.md`.
