# MTM Trailers — Copy Library Google Sheet → Obsidian Sync
## Session Handoff | 2026-06-02

---

## Context

**Who:** Allie Mikenas, Head of Marketing, MTM Trailers (Kewanee, IL)
**Request:** Build a sync script that reads **approved copy** from the Google Sheets copy library and writes it into the Obsidian vault's Copy Library files, then schedule it to run automatically every **Monday & Thursday at 9am**.

**Outcome:** Built, tested end-to-end on live data, and scheduled via macOS `launchd`. Working as of this session. One real row was synced live as the proof (see Verification).

> ⚠️ **The script and its environment live OUTSIDE this vault**, at `~/mtm-copy-sync/`. Nothing about the sync engine is stored in the vault except this handoff. The vault only receives the *output* (appended copy blocks).

---

## What It Does

- **Source sheet:** `1TyV6aJHYkuGpEDyVn0FTe9AYgeMQD0FsmKvxA9EmMqw` (tabs: `Social Copy`, `Search Copy`, `Email Copy`).
- **Routing:**
  | Sheet tab   | Vault file |
  |-------------|------------|
  | Social Copy | `03 - Resources/Copy Library/Meta/Social Copy.md` |
  | Search Copy | `03 - Resources/Copy Library/Google/Search Copy.md` |
  | Email Copy  | `03 - Resources/Copy Library/Email Copy/Email Copy.md` |
- **Rules:** processes only rows where **Status = Approved** AND **Synced At is blank**; finds the matching `## Campaign` (H2) section or creates it at the end of the file; **appends** the block at the end of that section; stamps today's date (`YYYY-MM-DD`) into the row's **Synced At** cell.
- **Date-independent catch-up:** because the filter is just "Approved + blank Synced At," anything missed since the last run is processed in the next single run.

---

## How To Use It (day-to-day)

1. In the sheet, set a row's **Status = `Approved`** and leave **Synced At** blank.
2. It auto-syncs next **Mon/Thu 9am**. (Anything approved since the last run is caught up at once.)
3. Run on demand from Terminal anytime:
   - `~/mtm-copy-sync/run.sh` — live run
   - `~/mtm-copy-sync/run.sh --dry-run` — preview only, writes nothing
4. Logs: `~/mtm-copy-sync/logs/sync.log` (and `launchd.out.log` / `launchd.err.log` for scheduled runs).

---

## What Was Completed (Do Not Redo)

### ✅ Sync script + project at `~/mtm-copy-sync/`
- `sync.py` — the engine (read sheet → format → append → stamp).
- `run.sh` — venv wrapper for **manual** Terminal runs.
- `requirements.txt`, `.gitignore`, `README.md`, `tests/fixtures.json`.
- `venv/` — Python virtualenv with `gspread` + `google-auth` installed.
- `service_account.json` — Google credentials (see below). **Git-ignored; never commit/share.**

### ✅ Google access via service account
- Service account: `copy-sync@mtm-automations-498218.iam.gserviceaccount.com` (project `mtm-automations-498218`, in Allie's Google Cloud).
- **Google Sheets API** and **Google Drive API** enabled. **No billing/cost** — these APIs are free.
- The copy-library sheet is **shared as Editor** with that service-account email (required so the script can write the Synced At stamps).

### ✅ Scheduled via macOS launchd — Mon & Thu 9:00am
- `~/Library/LaunchAgents/com.mtm.copysync.plist`, loaded and verified (exit 0).
- Runs even when Claude/laptop apps are closed; survives reboots; never expires.
- (Chosen over Claude's in-session cron, which only runs while Claude is open and expires after 7 days.)

### ✅ Full Disk Access granted (the hard part — see Gotcha)
- The CommandLineTools Python at
  `/Library/Developer/CommandLineTools/Library/Frameworks/Python3.framework/Versions/3.9/bin/python3.9`
  was granted **Full Disk Access** in System Settings.

---

## Format Decisions Baked Into the Script (so output matches the files)

- **Per-section separators detected, not assumed.** Social/Email blocks are divided by `---`; Search blocks by a blank line; campaign sections everywhere are divided by `---`. The script detects each section's existing style so it doesn't introduce inconsistency.
- **Field labels matched per file:** `**Headline:** … (count)`, `**Body:**` / `**Body only:**` (no headline), `**Description:** … (count)` (Search), combined `**Landing Page:** … | **Creative:** …`, `**Status:** Approved`, `**Note:** …`.
- **Email is the most heuristic** (free-form sheet columns): renders `**Subject A/B:**` or `**Subject (From <Voice>):**`, `**Preview A/B:**`, `**Body (<Block Label> — <Voice>):**`, and the link as a `**CTA Link:** <url>` line (keeps raw URLs out of body prose, per copy rules). **Worth sanity-checking the first real email row** and adjusting if desired.

### Schema reality vs. the original spec
- The **Search tab has NO Body column** (the original request listed one). The script matches the *actual* sheet.
- Social/Search have **duplicate "Count" header cells**, so columns are read **by position**, not by name.
- Each tab contains **extra legacy tables** below the sync table, so the script **locates the header row by matching** (it does not assume row 1) and bounds the table to avoid reading legacy rows.

---

## Safety Properties (already tested)

- **Append-only:** existing blocks are never overwritten or reordered. Verified by diffing against untouched copies of all three files — additions only.
- **Idempotent / duplicate-guard:** if a block is already in the target file (e.g. a prior run wrote it but failed before stamping), it is *not* appended again — the row is just stamped. Re-running changes nothing. This means a stamping failure can never cause duplicates.
- **Skips correctly:** non-Approved rows and rows with a non-blank Synced At are ignored.

---

## ⚠️ Critical Gotcha for Future Sessions — macOS TCC / Full Disk Access

The vault is under `~/Desktop`, which macOS protects (TCC). A background `launchd` job **cannot read/write there** until the Python interpreter has **Full Disk Access**. Two non-obvious rules, both already handled:

1. **Grant FDA to the binary launchd actually runs — and run that binary directly.**
   macOS attributes the permission to the *launched program*. The plist therefore runs `venv/bin/python` **directly**, NOT via `run.sh`. Running through `run.sh` (which is `/bin/zsh`) is **denied even when Python has FDA**, because the launched program is then zsh, not Python. (`run.sh` still works for *manual* runs only because your Terminal already has disk access.)

2. **The FDA path is version-specific.** If Command Line Tools is updated and the `3.9` path changes, the scheduled job will log `PermissionError: [Errno 1] Operation not permitted`. Fix: re-add the new `…/Versions/3.x/bin/python3.x` binary to **System Settings → Privacy & Security → Full Disk Access**.

Quick health check of the scheduled path:
```sh
launchctl start com.mtm.copysync && sleep 4 && cat ~/mtm-copy-sync/logs/launchd.err.log
# empty err log + exit code 0 (launchctl list | grep com.mtm.copysync) = healthy
```

---

## Open / Optional Follow-ups

- **First real email row:** review the rendered layout (see "Email is the most heuristic" above) and request tweaks if the `**Body (…):**` / `**CTA Link:**` conventions aren't ideal.
- **Test block in the vault:** the live proof appended "The Standard Just Changed" under a new `## 7 Year Warranty` section in `Meta/Social Copy.md`. That came from sheet **row 2** (which Allie approved as the test). Keep or delete as desired — deleting the block does NOT un-stamp the sheet.
- **Update-proofing (optional):** to avoid the CLT-version FDA fragility, a standalone Python at a fixed path could host the venv instead of the CommandLineTools Python. Not done — current setup works.
- **More tabs/columns:** if the sheet's structure changes (new tab, renamed columns), update the `TABS` config and the positional field lists at the top of `sync.py`.

---

## Verification State (this session)

- Live read of the sheet via the service account succeeded (auth confirmed).
- **Full live round-trip on real data:** sheet **row 2** ("The Standard Just Changed") → appended to `Meta/Social Copy.md` under a new `## 7 Year Warranty` section, and **Synced At stamped `2026-06-02`** (confirmed by reading the cell back from Google).
- **Idempotency:** an immediate second live run appended **0** blocks and changed **0** files.
- **launchd path:** after the FDA fix, a read-probe returned `READ_OK`, and the real scheduled job ran with **exit code 0** and an **empty error log**.
- Engine logic was also exercised against copies of all three real files with a fixture covering: append-into-existing-section, create-new-section, body-only, duplicate-skip, not-approved-skip, already-synced-skip — all passed, additions-only.

---

## Key Paths (quick reference)

| Thing | Path |
|---|---|
| Project root | `~/mtm-copy-sync/` |
| Script | `~/mtm-copy-sync/sync.py` |
| Manual run | `~/mtm-copy-sync/run.sh [--dry-run]` |
| Credentials | `~/mtm-copy-sync/service_account.json` (git-ignored) |
| Scheduler | `~/Library/LaunchAgents/com.mtm.copysync.plist` |
| Logs | `~/mtm-copy-sync/logs/` |
| Sheet ID | `1TyV6aJHYkuGpEDyVn0FTe9AYgeMQD0FsmKvxA9EmMqw` |
| Service account | `copy-sync@mtm-automations-498218.iam.gserviceaccount.com` |
