---
type: reference
created: 2026-10-22
---

# hubspot-backup — the HubSpot CRM safety net

**Purpose:** As Claude became more integrated into HubSpot (writing Lead Status,
contacts, deals via workflows and the connector), a bad bulk edit or a
misfiring workflow could quietly corrupt or wipe out CRM data with nothing to
restore from. This job takes a **full, independent, daily snapshot** of the CRM
so there is always a clean copy to compare against or re-import from.

**Why it's needed at all:** HubSpot has **no customer-restorable automatic
backup**. Its recycle bin only recovers *single accidental deletes* (~90 days) —
it does **not** cover a bulk edit, a workflow overwriting a property across
thousands of records, or corrupted property *values*. Before this, MTM had
**zero** backup coverage (confirmed 2026-10-22: no backup app, private app, or
recurring export existed in the portal).

## Where everything lives

| Piece | Path |
|---|---|
| Script | `~/mtm-hubspot-backup/backup.py` (system `python3`-compatible, stdlib only) |
| Config | `~/mtm-hubspot-backup/config.json` |
| Service Key (read-only, chmod 600) | `~/mtm-hubspot-backup/.secrets/token` |
| launchd job | `~/Library/LaunchAgents/com.mtm.hubspotbackup.plist` |
| Logs | `~/mtm-hubspot-backup/logs/backup.log` |
| Snapshots — local | `~/HubSpot-Backups/{daily,weekly,monthly}/` |
| Snapshots — offsite | `…/My Drive/HubSpot Backups/{daily,weekly,monthly}/` |
| One-time token setup | `~/mtm-hubspot-backup/SETUP-TOKEN.md` |
| Repo ops notes | `~/mtm-hubspot-backup/README.md` |

## Schedule

**Daily 02:00** via launchd (`StartCalendarInterval`). No `RunAtLoad` — a full
backup shouldn't fire on every login. If the Mac is asleep at 02:00, launchd
runs the missed job automatically on the next wake, so a closed-lid night
self-heals. (The Mac is normally on 24/7; only the display sleeps.)

## What it captures

A full snapshot of prod portal **44009009**, packaged as one compressed archive
`hubspot-backup-YYYY-MM-DD.tar.gz`:

- **`data/<object>.jsonl`** — every record with **all** properties **and**
  associations, full fidelity: contacts, companies, deals, tickets, line_items,
  quotes, notes, calls, emails, meetings, tasks, + any custom objects
  (auto-detected at runtime).
- **`data/{contacts,companies,deals}.csv`** — core columns, for eyeballing /
  native re-import.
- **`schema/<object>.properties.json`** — the property definitions (your custom
  fields), so a snapshot explains its own fields years later.
- **`config/`** — **configuration / setup**, best-effort from the API:
  `owners.json`, `pipelines.json` (deal + ticket stages), `forms.json`,
  `lists.json` (definitions + membership record ids), `workflows.json`
  (**full per-workflow blueprint**: each flow's HubSpot plain-English
  description, enrollment trigger, and ordered action steps — fetched per flow,
  not just the index, so it's the actual rebuild outline).
- **`manifest.json`** — timestamp, portal, per-object counts, config captured,
  config warnings, any errors.

### Data vs. configuration — scope of coverage

The backup captures **all records + property values + associations** (full
fidelity) and, **best-effort, the configuration** above. Config pulls are
*warnings, not failures* — a missing scope skips that one piece and never
blocks the data backup; `--selftest` names any missing config scope.

What is **not** backable via the API (HubSpot exposes no export/restore for it)
and is therefore left to the **third-party tool IT is evaluating**: full
**workflow** export/restore (we save only a read-only *record* of workflow
definitions, not a restorable export), **sequences**, **lead scoring**, **user
permissions**, and most **marketing/CMS content**. The division is deliberate:
this covers everything the API reliably allows *now*, so the third-party
decision is about closing the remaining gap, not starting from zero. Added
2026-10-22 alongside the initial build.

**Workflow capture (2026-10-23):** the backup pulls each workflow's **full
blueprint** — HubSpot's own plain-English description, the enrollment trigger,
and the ordered action steps (fetched per-flow via `/automation/v4/flows/{id}`,
not just the index). Baseline: **107 workflows**. This is a complete rebuild
*outline*; it is still not a restorable export (HubSpot has none), which is why
the third-party tool is being evaluated for true workflow restore. A readable
**Workflow Register** in the vault (built from the captured descriptions) is a
planned fast-follow.

Baseline volume (2026-10-22): ~92k records total (emails 25.6k, calls 22.1k,
contacts 19.3k, companies 8.9k, tasks 6.9k, deals 6.1k, notes 2.8k, meetings
218, quotes 3; no line items or tickets). Expected archive ~50–120 MB zipped.

### Reading every property without URL-length limits

HubSpot objects can have 400+ properties — too many to pass in a URL. So per
object it does a **two-phase pull**: (1) page the list endpoint for ids +
associations only (short URL); (2) `POST /crm/v3/objects/<type>/batch/read`
100 ids at a time with all property names in the request **body**, then merge
the associations back in and stream to JSONL. Works at any property count and
any record volume. Rate-limited to ~8 req/s with 429/5xx backoff.

## Retention (grandfather-father-son)

| Tier | Keeps | Promotion rule |
|---|---|---|
| daily | 14 | every run |
| weekly | 8 | first run of each ISO week |
| monthly | 12 | first run of each calendar month |

Steady-state footprint ≈ **2–4 GB** locally and the same on Drive; it plateaus
there (old archives rotate out). Verified correct with a 70-day simulation.

## Auth

- **Read-only** HubSpot **Service Key** (no write scopes — the job can only ever
  read). We use a Service Key, not a legacy Private App, because that's
  HubSpot's current supported auth on the new developer platform (Legacy Apps
  still work but are unsupported going forward). MTM already uses Service Keys
  for the Claude MTM Dashboard and 4D Quote Builder. The scope `automation`
  is what enables the workflow-blueprint capture. Created once by Allie per
  `SETUP-TOKEN.md`; stored only in `.secrets/token`, never in the script,
  config, logs, or chat. The script treats it as a plain Bearer token, so the
  auth mechanism is swappable.
- Runs on the FDA-granted interpreter `~/mtm-granola-verify/venv/bin/python` so
  the Google Drive (CloudStorage) write isn't blocked by macOS privacy (TCC) —
  the same interpreter the vault-writing jobs use.
- **No AI / not Claude-dependent.** Pure HubSpot API + stdlib. A Claude outage
  or account migration does not affect it.

## Alerting

Same two Claude-independent channels as [[health-check]] (ntfy push +
Mail.app email to allie@mtmbuilt.com):

- **Hard failure** (missing token, missing scope, API unreachable, Drive mirror
  failed) → immediate alert; the snapshot is still saved locally if it got that
  far.
- **Drastic-change early warning** → if a watched object (contacts, companies,
  deals) moves by ≥ `drastic_change_pct` (default **20%**) vs the previous
  snapshot, it alerts "counts changed sharply — possible mass delete / workflow
  issue." This is the canary for a workflow misfiring. Today's backup still
  saves regardless.
- The **health-check watchdog** independently confirms this job ran daily and
  clean (`check_backup()`), and stays silent until the job is actually loaded.

## Commands

```bash
/usr/bin/python3 ~/mtm-hubspot-backup/backup.py --dry-run    # paths/config only
/usr/bin/python3 ~/mtm-hubspot-backup/backup.py --selftest   # prove token+scopes
/usr/bin/python3 ~/mtm-hubspot-backup/backup.py              # real backup now
/usr/bin/python3 ~/mtm-hubspot-backup/backup.py --no-drive   # local only
launchctl list | grep com.mtm.hubspotbackup                  # is it loaded?
```

A healthy run ends: `=== done: 0 error(s) in …s, archive … MB, …, local+drive ===`.

## Restore (short version)

The JSONL is complete and in an open format. For a targeted fix the CSVs
re-import through HubSpot's native **Import** (match on Record ID); associations
are preserved per record in the JSONL. A guided restore helper is planned for
v2. Full restore playbook: extract the archive, read `manifest.json`, pick the
object, re-import the relevant CSV or transform the JSONL.

## Status / history

- **2026-10-22** — Built. Confirmed no prior backup existed in the portal.
  Script, rotation (70-day sim), dry-run all verified. Watchdog integration
  added (silent pre-activation). Confirmed 2026-10-23 that the supported auth is
  a **Service Key** (new developer platform), not a legacy Private App — doc
  corrected. Service Key created (read-only, ID 58386765); self-test clean;
  first real backups ran clean (92,092 records, 103.8 MB, local+drive).
- **2026-10-26 — LIVE.** `com.mtm.hubspotbackup` installed in
  `~/Library/LaunchAgents/` and loaded (daily 02:00); added to the health-check
  `EXPECTED_JOBS`; `check_backup()` now active. Running daily and self-monitored.
- **2026-12-08 — Retry fix.** The 2026-12-07 run crashed on
  `ConnectionResetError` (HubSpot dropped the connection mid-read), so there is
  **no 12-07 archive**; 12-06 and 12-08 are clean. Cause: `api_request()` only
  retried URLError/TimeoutError. It now also retries `ConnectionError`,
  `http.client.IncompleteRead` and `RemoteDisconnected`. The stale
  `logs/launchd.err.log` was cleared; it had kept the morning health alert firing.
  Backup of the old script: `backup.py.bak-2026-12-08`.
- **2026-12-14 — Timeout retry + error log reset.** The 2026-12-09 run crashed
  on `socket.timeout` (a HubSpot read hung past 60s), so there is **no 12-09
  archive**; 12-08 and 12-10 onward are clean. Cause: on Python 3.9,
  `socket.timeout` is not a `TimeoutError`, so it was not retried. It now is.
  Each real run also empties `logs/launchd.err.log` at start, so the health
  check alerts only on new failures (the old traceback had re-alerted daily
  12-10 to 12-14). Backup of the old script: `backup.py.bak-2026-12-14`.

---
*Created 2026-10-22. Update this doc when the schedule, scope, retention, paths,
or auth mechanism changes.*
