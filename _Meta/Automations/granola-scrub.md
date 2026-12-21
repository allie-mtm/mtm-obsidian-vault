---
type: reference
created: 2026-07-21
---

# granola-scrub — personal-content scrub pass

**Purpose:** For each meeting note in `_Granola Inbox/`, remove **personal
content** from the Granola AI summary (`## Enhanced Notes`) **and** the linked
transcript, before verify fact-checks it and the filer moves it. Runs FIRST in
the pipeline so verify's ground-truth transcript is already clean and never
re-adds personal material.

## What it removes vs keeps (moderate + leadership gossip)

**Removed:** off-topic personal chatter (food, weekend/family, health, hobbies,
one-off anecdotes); candid remarks about anyone's **private life** (marriage/home
trouble, family, health, personal finances); gossip or candid personal opinions
about **MJ or company leadership/ownership**.

**Kept:** all substantive business content; candid business-**performance** talk
about employees (targets, workload, territory moves); and workplace-conduct /
HR-type context (a deliberate policy line — business-relevant, not idle chatter).

## Why it's safe

- **Never rewrites.** The model returns *exact verbatim quotes* to delete; the
  script deletes only those spans and leaves every other character byte-for-byte
  identical. It cannot paraphrase or alter business content.
- **Fails safe.** A quoted span that can't be located verbatim (exact, then a
  whitespace-tolerant match) is **left in place** and logged under "Quoted but
  NOT found." Uncertainty keeps content, never mangles it.
- **Short undo window.** The untouched original note **and** transcript are copied to
  `~/mtm-granola-private-originals/` (OUTSIDE the vault) before any edit and
  **deleted automatically after 7 days** (at the start of each live run).
- **Never touches** the hand-written `## Private Notes`.

## Where everything lives

| Piece | Path |
|---|---|
| Script | `~/mtm-granola-scrub/scrub.py` |
| Python (reuses verify's FDA-granted venv) | `~/mtm-granola-verify/venv/bin/python` |
| Logs | `~/mtm-granola-scrub/logs/` (`scrub.log`) |
| Vault inbox scanned | `MTM Trailers/_Granola Inbox/` (root only) |
| Untouched originals (note + transcript) | `~/mtm-granola-private-originals/` **(outside vault)** |
| Audit trail (counts only) | `~/mtm-granola-private-originals/Scrub Log.md` **(outside vault)** |

> The originals live outside the vault on purpose: they contain the personal
> content being removed, so they must not be searchable/synced from Obsidian.
>
> **Changed 2026-12-18:** originals are kept 7 days only; the Scrub Log and
> `scrub.log` record counts, never the removed text. The old originals folder
> (298 files) and the quoting Scrub Log were deleted that day.
> Same day: scrub, verify and filer now call Claude with `--no-session-persistence`,
> so no copy of the transcript or the removed remarks is saved in `~/.claude/projects`.
> `--paths-file` (scrub any listed notes, not just the inbox) and `--report`
> (dry-run JSON of proposed removals) were added for the backfill of pre-July notes.
>
> **Backfill done 2026-12-21:** the 123 Granola notes that had never been scrubbed
> were dry-run, reviewed by Allie, and the reviewed removals applied exactly
> (319 remarks across 87 notes; nothing re-judged). Two notes had no summary or
> transcript to scrub: 2026-04-07 Meeting request follow-up, 2026-11-16 Solo reflection thoughts.
>
> **Second pass 2026-12-21:** 49 transcripts the scrub can't reach (45 whose note was
> deleted or merged, 4 whose note uses the older format) and 14 older-format notes
> (no `type: note`) were scrubbed directly: 190 remarks removed across 34 files.
> These files carry `scrubbed_on` themselves; the vault backup accepts a transcript
> that has its own `scrubbed_on`.

## Schedule & auth

- **Runs DAILY as the first step of the filer** (`file_inbox.py --write` runs
  scrub-first → verify-first → file, 08:00 + login). **Not** a standalone
  launchd job.
- If scrub fails, the filer **aborts filing** (`scrub-first failed` in
  `filer.log`) so no note leaves the inbox before personal content is stripped.
  Notes stay put; the next run retries.
- **Single-instance lock** (`logs/scrub.lock`): a second run waits up to 30 min,
  then proceeds and skips what's already scrubbed.
- Calls `claude -p --model claude-opus-4-8` headless — rides the **Claude CLI
  login** (no API key). 600s timeout per note.
- Monitored by the health-check watchdog (recent ERRORs in `scrub.log`, the
  `scrub-first failed` abort marker, empty `launchd.err.log`, and the
  `claude failed` auth pattern).

## How it decides what to process

Eligible when: note sits in the inbox **root**; has frontmatter and isn't
`type: transcript`; its `scrubbed_against` stamp ≠ its current `updated` (a
Granola re-sync re-queues it); and it has either a `## Enhanced Notes` section
or a resolvable transcript with something substantial to scrub.

## What a run does (per note)

1. Ask Claude for the personal spans to delete from the summary and transcript
   (exact-quote JSON; "when unsure, leave it").
2. **Back up the untouched original** note + transcript to
   `~/mtm-granola-private-originals/` (no-clobber; purged after 7 days).
3. Delete each located span verbatim; tidy leftover whitespace only.
4. Stamp frontmatter: `scrubbed_on`, `scrubbed_against`, `scrubbed_removed`.
5. Append one line to `Scrub Log.md`: counts removed / not found. No quoted text.

## Manual runs

```bash
cd ~/mtm-granola-scrub
./run.sh                     # DRY RUN — show what WOULD be removed, writes nothing
./run.sh --write             # live
./run.sh --limit 1           # one note (sampling)
./run.sh --only "Sales"      # filename filter
./run.sh --backfill --force  # re-scrub EVERYTHING (⚠ heavy Opus spend)
```

## Failure modes & quirks

- **Claude auth dies → every note errors** (no API key fallback). The
  health-check spots the `claude failed` pattern and alerts the next morning.
- **Model non-determinism:** span counts can vary slightly between runs (e.g. a
  dry run flagged 6, the live run removed 5). Both are correct; it's judgment,
  not a bug. Re-runs are idempotent via the `scrubbed_against` stamp.
- **Standalone verify backstop (Sunday 07:30) does NOT scrub first.** A note
  that arrived after the last filer run could be verified before it's scrubbed.
  Low risk (the daily filer scrubs everything first) but worth knowing.
- Exit codes: 0 clean, 1 some notes errored, 2 inbox missing, 3 gave up on the
  lock. One bad note never kills the run.

Related: [[granola-verify]], [[granola-filer]].
