---
type: reference
created: 2026-11-10
tags: [automation, launchd, desk, voice]
---

# desk-voice — hourly desk run: sort spoken requests + write Trello briefs

**Purpose:** requests Allie speaks on her phone (quick-add **Tap to talk** or the **Desk this** Siri shortcut) land on the [[MTM Marketing Request Desk — Build Debrief|MTM Marketing Request Desk]] exactly as spoken, marked "added via voice". This job reads the words and fills **Requested by, Type, Due date and Discuss with**.

| Piece | Path |
|---|---|
| Script | `~/mtm-desk-scan/desk_hourly.py` runs `voice_sort.py` then `trello_brief.py` (each takes `--dry-run`) |
| Python (FDA-granted, shared) | `~/mtm-granola-verify/venv/bin/python` |
| launchd job | `~/Library/LaunchAgents/com.mtm.deskvoice.plist`, **Monday–Friday, hourly at :15 from 7:15 to 18:15**. Loaded 2026-11-10 |
| State | `~/mtm-desk-scan/voice-state.json` (which requests are already sorted) |
| Logs | `~/mtm-desk-scan/logs/voice.log` (written only when there was something to sort; ends `=== done: N error(s) ===`) |
| Desk access | same Keychain key as `/desk`; sends a custom User-Agent |

## Rules
- Fills **blank fields only**; never changes the title or anything Allie set.
- Only what the words state. Nothing guessed; a missing field stays blank.
- Each filled field is marked **"Claude filled this from: voice"**.
- Never opens the vault or Gmail, so it needs no folder permission.
- Gives up on a request after 3 failed tries.

## Trello briefs (added 2026-11-10, desk v8)
When Allie presses **Send to Trello → Have Claude write the brief** on a request, the same hourly run picks it up: Claude searches the vault (needs Full Disk Access for `claude`, switched on 2026-11-10), writes a short brief for Merve / Yeddah and hands it to the desk, which creates the Trello card and moves the request to Waiting on someone. Log `logs/brief.log`, failed-try counts in `brief-state.json` (gives up after 3). The Trello key is only in Cloudflare, never on this Mac.

## Cost/speed
Runs under the Claude sign-in on this Mac (Team plan), chosen over a paid API key (Allie, 2026-11-10). Most runs end in under a second without calling Claude; a sorting run takes about 10 seconds. Requests spoken on a weekend are sorted Monday 7:15.

## Health
Watched by [[health-check]]: job loaded, ERROR lines in `voice.log`, `voice.launchd.err.log`, and `claude failed` (sign-in problem).
