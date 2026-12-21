---
type: reference
created: 2026-07-10
---

# copy-sync — approved copy → Copy Library

**Purpose:** Twice a week, pull rows marked **Approved** (and not yet synced)
from the Google Sheets copy library and **append** them as formatted markdown
blocks into the matching Copy Library files, then stamp today's date in the
row's "Synced At" column. Append-only: existing blocks are never overwritten,
reordered, or deleted.

## Where everything lives

| Piece | Path |
|---|---|
| Script | `~/mtm-copy-sync/sync.py` |
| Credentials | `~/mtm-copy-sync/service_account.json` (Google service account key) |
| Python (FDA-granted) | `~/mtm-copy-sync/venv/bin/python` |
| launchd job | `~/Library/LaunchAgents/com.mtm.copysync.plist` |
| Logs | `~/mtm-copy-sync/logs/` (`sync.log`, `launchd.*.log`) |
| Source sheet | Google Sheet `1TyV6aJ…EmMqw` (shared with the service account's email) |

### Tab → vault file routing

| Sheet tab | Vault file |
|---|---|
| Social Copy | `03 - Resources/Copy Library/Meta/Social Copy.md` |
| Search Copy | `03 - Resources/Copy Library/Google/Search Copy.md` |
| Email Copy | `03 - Resources/Copy Library/Email Copy/Email Copy.md` |

### Social Copy tab layout (16 cols, updated 2026-07-23)

The Social Copy tab gained three **Revised** columns — `Revised Headline` (D),
`Revised Body` (G), `Revised Description` (J) — inserted after each original.
Because the script matches the header **exactly**, this silently skipped the
whole tab (logged only as a `WARNING`, so no alert) from 2026-07-20 until the
layout was updated on 2026-07-23. **The sync uses the ORIGINAL columns only** —
the Revised columns are mapped to throwaway field names and ignored. If you
add/rename/reorder columns again, update `SOCIAL_HEADER` + `SOCIAL_FIELDS` in
`sync.py` (they must stay the same length) or the tab will skip again.

## Schedule & auth

- **Mondays + Thursdays 9:00**, plus **at login/boot** (`RunAtLoad`, added
  2026-07-10) so a missed slot with the Mac closed catches up at next login
  instead of waiting days. Safe: a run with nothing new appends nothing.
- **Auth is a Google service-account key file — completely independent of
  Claude.** No AI/model involved anywhere in this script. A Claude account
  change cannot break it.

## What a run does

1. Reads each tab, locating the exact header row (tolerates legacy tables in
   the same tab; stops at a re-declared header or two blank rows).
2. Selects rows where `Status == "Approved"` AND `Synced At` is blank.
3. Formats a block per row (per-tab formatter: social / search / email, with
   char counts, landing page, creative ref, A/B subjects & previews, etc.).
4. Finds the matching `## Campaign` H2 in the target file (case/trim-
   insensitive) or creates the section at end of file; **appends** the block,
   matching the section's existing separator style (`---` vs blank line).
5. Writes each changed file once, then stamps `Synced At = today` on every
   processed row.

**Self-healing:** if a previous run wrote blocks but died before stamping,
the next run detects the block already present via a content signature,
skips the append, and just stamps the row. Duplicates don't accumulate.

## Manual runs

⚠️ **Opposite convention from the Granola scripts: default is LIVE.**

```bash
cd ~/mtm-copy-sync
venv/bin/python sync.py --dry-run     # plan only (use this to test!)
venv/bin/python sync.py               # LIVE: writes vault + stamps sheet
venv/bin/python sync.py --fixture tests/fixture.json --vault /tmp/x  # offline test
```

## Failure modes & quirks

- Target vault file missing → tab is skipped with an error in the log (run
  continues). Sheet tab renamed / header edited → tab skipped with a warning.
- Service-account key revoked/rotated → run exits with a clear error; the
  health-check notices the stale/failed run and alerts.
- The sheet must remain shared (Editor) with the service account's email —
  unsharing it is the most likely accidental breakage.
