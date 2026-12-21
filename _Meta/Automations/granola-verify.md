---
type: reference
created: 2026-07-10
---

# granola-verify — transcript accuracy pass

**Purpose:** For each meeting note in `_Granola Inbox/` whose Granola AI
summary (`## Enhanced Notes`) hasn't been checked yet, ask Claude to correct
the summary against the meeting **transcript** (ground truth) and the MTM
glossary. Conservative + fill-gaps: fix only what the transcript contradicts,
fix mis-heard MTM terms, add clearly-supported missed decisions/action items,
never invent, flag uncertainty instead of guessing.

## Where everything lives

| Piece | Path |
|---|---|
| Script | `~/mtm-granola-verify/verify.py` |
| Glossary (canonical MTM terms) | `~/mtm-granola-verify/glossary.md` |
| Python (FDA-granted) | `~/mtm-granola-verify/venv/bin/python` |
| launchd job | `~/Library/LaunchAgents/com.mtm.granolaverify.plist` |
| Logs | `~/mtm-granola-verify/logs/` (`verify.log`, `launchd.*.log`) |
| Vault inbox scanned | `MTM Trailers/_Granola Inbox/` (root only) |
| Originals archived to | `MTM Trailers/_Granola Archive/` |
| Audit trail | `_Granola Archive/Corrections Log.md` |

## Schedule & auth

- **In practice it runs DAILY:** the filer executes this exact script every
  morning (verify-first) before filing anything.
- The standalone launchd job is a **Sunday 07:30 backstop** only — it exists
  so notes still get corrected in a week where the filer itself is broken.
  (Until 2026-07-10 it ran Fridays 8:00 + login, which raced the filer's
  own verify run; retired in favor of the backstop + lock.)
- **Single-instance lock** (`logs/verify.lock`): if two verify runs start at
  once, the second waits (up to 30 min) for the first to finish, then
  proceeds and simply skips what's already verified. No concurrent edits,
  no duplicate Claude spend.
- Calls `claude -p --model claude-opus-4-8` headless — rides the **Claude
  CLI login** (no API key). 600s timeout per note. Opus chosen deliberately:
  accuracy matters more than speed here.

## How it decides what to process

A note is eligible when ALL are true: it sits in the inbox **root** (not
`Transcripts/`, not `_Review/`); has frontmatter and isn't `type: transcript`;
its `verified_against` stamp ≠ its current `updated` value (so a Granola
re-sync automatically re-queues it); has a `## Enhanced Notes` section ≥40
chars; and its `transcript:` wikilink resolves to a real file ≥200 chars.

## What a run does (per note)

1. Build prompt: glossary + Private Notes (context only, never copied) +
   current summary + transcript. Strict delimited output format.
2. Parse corrected markdown + changelog (each change must cite transcript
   evidence) + flags (uncertain items deliberately not changed).
3. **Archive the untouched original** to `_Granola Archive/` (no-clobber).
4. Splice corrected body back in — heading, footer, Private Notes untouched.
5. Stamp frontmatter: `verified_on`, `verified_against`, `verified_changes`.
6. Append entry to `Corrections Log.md` and `logs/verify.log`.

Hard rules baked into the prompt: never touch `## Private Notes`; never
attribute quotes to named people (transcripts only say You/Guest); unchanged
text stays byte-for-byte identical so diffs show only real corrections.

## Manual runs

```bash
cd ~/mtm-granola-verify
venv/bin/python verify.py                    # DRY RUN — plan only, writes nothing
venv/bin/python verify.py --write            # live
venv/bin/python verify.py --limit 1 --write  # one note (sampling)
venv/bin/python verify.py --only "Uptime"    # filename filter
venv/bin/python verify.py --backfill --force # re-verify EVERYTHING (⚠ heavy Opus spend)
```

## Failure modes & quirks

- **Claude auth dies → every note errors.** No API key fallback. The
  health-check spots the `claude failed` pattern and alerts by 8:30 the
  next morning. Fix: run `claude`, log in, confirm Opus access.
- **Scans inbox root only** — a note that leaves the inbox unverified would
  never be verified afterwards. The filer therefore refuses to file anything
  when its verify pass fails (see [[granola-filer]]).
- Exit codes: 0 clean, 1 some notes errored, 2 inbox missing, 3 gave up
  waiting for the lock. One bad note never kills the run.
- Model is pinned to Opus — if the plan/seat ever loses Opus access, runs
  fail outright rather than silently downgrading (post-migration, run
  `~/mtm-migration/postflight.sh` to probe exactly this).
