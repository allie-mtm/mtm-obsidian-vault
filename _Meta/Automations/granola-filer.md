---
type: reference
created: 2026-07-10
---

# granola-filer — daily inbox routing

**Purpose:** Every morning, move each meeting note out of `_Granola Inbox/`
into the right vault folder, using the vault's **own routing rules read live
from `CLAUDE.md`**. Posture: **file clear cases, flag the rest** — a note is
either FILED to a department/project folder, moved to `_Review/` with a
sidecar explaining why, or (if empty) left in place. **Nothing is ever
deleted.**

**Recap merge (added 2026-12-18):** if exactly one filed note already has the
same filename (same date + same title), the inbox note is that meeting's recap.
The filer appends it to the filed note under `## Granola Recap` and keeps the
inbox copy in `_Granola Archive/Merged/`. If the filed note already holds that
Granola ID, nothing is appended. Reason: desk-agenda creates the Marketing
Management note before each meeting, so every recap used to collide and sit in
`_Review/` (16 recaps from July to December 2026 were merged by hand on
2026-12-18). Script backup from before the change:
`~/mtm-granola-filer/file_inbox.py.bak-2026-12-18`.

## Where everything lives

| Piece | Path |
|---|---|
| Script | `~/mtm-granola-filer/file_inbox.py` |
| Python (FDA-granted, shared with verify) | `~/mtm-granola-verify/venv/bin/python` |
| launchd job | `~/Library/LaunchAgents/com.mtm.granolafiler.plist` |
| Logs | `~/mtm-granola-filer/logs/` (`filer.log`, `launchd.*.log`) |
| Routing rules source | `MTM Trailers/CLAUDE.md` (`## Routing Rules` section, read live each run) |
| Destinations allowed | `01 - Projects`, `02 - Areas`, `03 - Resources`, `04 - Archive` (real folders only) |
| Flagged notes | `_Granola Inbox/_Review/` + `<note>.review.md` sidecar |
| Audit trail | `_Granola Inbox/Filing Log.md` |

## Schedule & auth

- **Daily 8:00** + **at every login/boot** (`RunAtLoad` catch-up; idempotent —
  only notes still sitting in the inbox root get processed).
- Calls `claude -p --model claude-opus-4-8` headless — rides the **Claude CLI
  login** (no API key). 600s timeout per decision.

## What a run does

1. **Verify-first:** runs `verify.py --write` (the accuracy pass) so notes
   are transcript-corrected *before* they move. **If that pass fails or
   times out, filing is ABORTED for the day** — notes stay in the inbox and
   tomorrow's run retries. This guarantees no note ever leaves the inbox
   unverified (once filed, verify never sees it again). Deliberate manual
   override: `--no-verify-first`. (Behavior added 2026-07-10; previously a
   failed verify pass let unverified notes be filed permanently.)
2. Reads routing rules live from CLAUDE.md and enumerates the real folder
   tree (the model may only pick an existing folder, verbatim).
3. Gathers **duplicate candidates**: already-filed notes sharing the note's
   date, with excerpts, so the model can spot the same meeting filed twice.
4. Per note, Claude returns exactly one decision:
   - **FILE** → moved to the folder (no-clobber renaming if a name collides).
     FILE without a destination is downgraded to REVIEW, never guessed.
   - **REVIEW** → suspected duplicate / ambiguous routing / missing folder →
     moved to `_Review/` with a sidecar note explaining why. Human resolves.
   - **EMPTY** → aborted/empty recording → left in place, logged.
5. Every action appended to `Filing Log.md`.

Priority rule baked into the prompt: **if MJ Leman is an attendee, the note
routes to the MJ Weekly folder** even when it also touches another area.

## Manual runs

```bash
cd ~/mtm-granola-filer
~/mtm-granola-verify/venv/bin/python file_inbox.py            # DRY RUN
~/mtm-granola-verify/venv/bin/python file_inbox.py --write    # live
~/mtm-granola-verify/venv/bin/python file_inbox.py --write --no-verify-first
~/mtm-granola-verify/venv/bin/python file_inbox.py --only "Uptime" --limit 1
```

## Failure modes & quirks

- **Claude auth dies → notes simply pile up in the inbox** (every routing
  call errors; nothing is moved or lost). The health-check alerts by 8:30
  the next morning.
- **Verify-first failure → filing aborts** (see above) — the inbox stalls
  rather than filing unverified notes; the health-check flags the abort.
- Overlap with the Sunday backstop verify run is serialized by verify's
  single-instance lock — see [[granola-verify]].
- Duplicate detection is date-based (`YYYY-MM-DD` in filename) — meetings
  whose filenames carry no date get no dup candidates.
