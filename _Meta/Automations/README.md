---
type: reference
created: 2026-07-10
---

# Automations Reference

The vault is maintained by scheduled automations running on Allie's Mac
(`launchd` user agents — no cron). This folder documents each one: what it
does, when it runs, how it authenticates, and how to check on it.

One doc per automation:

- [[granola-scrub]] — removes personal content from inbox notes + transcripts (daily via the filer, runs first)
- [[granola-verify]] — corrects Granola AI meeting summaries against transcripts (daily via the filer; Sunday backstop)
- [[granola-filer]] — routes corrected inbox notes into the vault per CLAUDE.md rules (daily 8:00 + login)
- [[copy-sync]] — appends approved Google Sheets copy rows into the Copy Library (Mon/Thu 9:00 + login)
- [[health-check]] — watchdog: alerts phone + email if any of the above breaks (daily 8:30 + login)
- [[installwatch]] — auto-logs what gets installed on each device (daily 9:00 + login, plus a live Claude hook)
- [[hubspot-backup]] — full daily snapshot of the HubSpot CRM, local + Google Drive, rotated (daily 2:00)
- [[vault-backup]] — commits + pushes the whole vault to private GitHub repo allie-mtm/mtm-obsidian-vault (every 30 min, office Mac)
- [[vault-health]] — rewrites `_Meta/Vault Health Report.md` (1st of each month, office Mac); changes nothing else
- [[album-pull]] — pulls originals from the shared iCloud album "MTM" into the Social Video Library (weekdays 6:30 AM, office Mac)
- [[fb-comments]] — pulls all Facebook/Instagram/ad comments into a CSV in Drive and on the Desktop (monthly, 1st at 6:30)
- [[social-inbox-digest]] — posts unanswered Facebook/Instagram comments + DMs (all 8 Pages) to the Google Chat space Social Inbox (daily 7:00; silent when nothing waiting)
- [[hubspot-quote-autoclose]] — HubSpot workflow that closes Quote Sent deals at 60 days as "Quote Expired", plus its 120-day watchdog (lives in HubSpot, not on the Mac)
- [[hubspot-marketing-lead-source]] — HubSpot master workflow that sets Marketing Lead Source from true first touch (replaced 13 old workflows on 2026-11-20), plus contact→deal sync (lives in HubSpot, not on the Mac)
- [[hubspot-claude-weekly-check]] — Claude cloud routine, Fridays 4 PM CT: emails Allie what Ken's Claude automation did in HubSpot (flags only real problems) plus a per-person log of every other user's Claude writes (runs in Claude's cloud, not on the Mac; not watched by health-check)
- [[desk-scan]] — daily 8:45: meeting notes + Gmail → desk Suggestions inbox ("did I miss anything?")
- [[desk-voice]] — weekdays hourly 7:15–18:15: fills fields on requests spoken into the desk from Allie's phone, and writes the Trello briefs she asks Claude for
- [[desk-agenda]] — daily 7:00: desk items marked "Discuss with MJ" → upcoming Marketing Management note (calendar picks the note), marked on the desk
- [[migration-scripts]] — preflight/postflight checks for a Claude account change or re-login (MTM has been on the Team plan since 2026-07-20)

## System map

| Automation | Schedule | Auth | Model | Claude-dependent? | Code |
|---|---|---|---|---|---|
| granola-scrub | Daily inside the filer (runs first, before verify) | Claude CLI login (OAuth) | claude-opus-4-8 | **Yes** | `~/mtm-granola-scrub/scrub.py` |
| granola-verify | Sun 7:30 (backstop; also runs daily inside the filer) | Claude CLI login (OAuth) | claude-opus-4-8 | **Yes** | `~/mtm-granola-verify/verify.py` |
| granola-filer | Daily 8:00 + at login | Claude CLI login (OAuth) | claude-opus-4-8 | **Yes** | `~/mtm-granola-filer/file_inbox.py` |
| copy-sync | Mon + Thu 9:00 + at login | Google service account key | (none — no AI) | **No** | `~/mtm-copy-sync/sync.py` |
| health-check | Daily 8:30 + at login | none (deliberately) | (none — no AI) | **No** | `~/mtm-healthcheck/healthcheck.py` |
| installwatch | Daily 9:00 + login + live Bash hook | none (FDA binary) | (none — no AI) | **No** | `~/mtm-installwatch/installwatch.py` |
| hubspot-backup | Daily 2:00 | HubSpot read-only Service Key | (none — no AI) | **No** | `~/mtm-hubspot-backup/backup.py` |
| vault-backup | Every 30 min + at login | GitHub deploy key (this repo only) | (none — no AI) | **No** | `~/mtm-vault-backup/backup.py` |
| vault-health | 1st of the month, 8:15 AM | (none) | (none — no AI) | **No** | `~/mtm-healthcheck/vault_health.py` |
| fb-comments | Monthly, 1st at 6:30 | Meta system-user token (read-only use) | (none — no AI) | **No** | `~/mtm-fb-comments/pull.py` |
| social-inbox-digest | Daily 7:00 | Meta system-user token + Chat webhook | (none — no AI) | **No** | `~/mtm-social-inbox/digest.py` |

Flow on a typical morning: Granola syncs meeting notes into `_Granola Inbox/`
→ at 8:00 the **filer** first runs **scrub** (personal content stripped from
notes + transcripts), then **verify** (summaries corrected against the now-clean
transcripts), then moves each note to the right department/project folder
(or `_Review/` if unsure) → at 8:30 the **health-check** confirms everything
ran clean, and pings phone + email if not. Twice a week, **copy-sync** pulls
newly-approved ad/email copy from the Google Sheet into the Copy Library.

If scrub or verify fails, the filer aborts filing so no note leaves the inbox
before it's been scrubbed and verified.

## Shared conventions

- **Scheduling:** launchd plists in `~/Library/LaunchAgents/` —
  `com.mtm.granolaverify`, `com.mtm.granolafiler`, `com.mtm.copysync`,
  `com.mtm.healthcheck`. Check they're loaded: `launchctl list | grep com.mtm`
- **Full Disk Access:** macOS grants FDA to the *launched binary*, so each
  vault-touching plist runs its venv `python` directly (never via a shell
  wrapper). The two Granola jobs share one FDA-granted interpreter:
  `~/mtm-granola-verify/venv/bin/python`.
- **Claude invocation:** headless `claude -p --model <m> --output-format text`.
  Since 2026-11-16 every Claude job (desk-scan, desk-agenda, desk-voice,
  granola-verify, granola-filer) runs a **pinned copy** at
  `~/mtm-automation-bin/claude`, set via `CLAUDE_BIN` in each plist, with
  `DISABLE_AUTOUPDATER=1`.
  - **Why:** macOS Full Disk Access is tied to the binary's path. Claude's
    auto-updater installs each version at a new path
    (`~/.local/share/claude/versions/X`), so after the 11/13 update to 2.1.325
    the jobs lost disk access. desk-scan then hung until its 45-min timeout on
    11/14 and 11/15.
  - **Refresh on purpose:** run `~/mtm-automation-bin/refresh-claude.sh`. If
    macOS asks for disk access, click Allow. The previous copy is kept as
    `claude.prev` for rollback.
  - **First refresh, 2026-12-18 (2.1.325 to 2.1.352):** disk access survived. macOS did not prompt, a scheduler test read a vault note with the new copy, and the filer ran with 0 errors.
  - **Health check:** `pinned-claude` alerts if the pinned copy is missing, if
    a job points back at `~/.local/bin/claude`, or if the pinned copy is 30+
    days behind.
  - **Plist backups:** `~/mtm-automation-bin/plist-backups/`.
  This rides the Claude **login session** — there is no API key anywhere.
  If the Claude account changes (e.g. plan migration), both Granola jobs
  fail until `claude` is re-logged-in — and the health-check alerts about
  it the next morning. copy-sync is unaffected.
- **Dry-run conventions differ (careful):** the Granola pair defaults to
  DRY-RUN and needs `--write` to act; copy-sync defaults to LIVE and needs
  `--dry-run` to test.
- **Failure alerting:** the health-check watches all jobs' logs and alerts
  via ntfy phone push + Mail.app email — both intentionally independent of
  Claude auth. See [[health-check]].
- **Safety posture everywhere:** originals archived before edits, moves are
  no-clobber, nothing is ever deleted automatically, audit trails in the
  vault (`Corrections Log.md`, `Filing Log.md`). Exception: **scrub** keeps its
  untouched originals + `Scrub Log.md` in `~/mtm-granola-private-originals/`
  (outside the vault) because they quote the removed personal content.

## Quick health check

```bash
launchctl list | grep com.mtm                        # 5 jobs loaded?
/usr/bin/python3 ~/mtm-healthcheck/healthcheck.py --force   # full check right now
tail -5 ~/mtm-granola-filer/logs/filer.log           # last filer run
tail -5 ~/mtm-copy-sync/logs/sync.log                # last sync run
```

A healthy run ends with `=== done: ... 0 error(s) ===` (Granola) or
`=== done ===` (sync); the health-check prints/logs `all healthy`.

---
*Created 2026-07-10 from a full audit of the scripts, plists, and logs
(and updated the same day when the lock, backstop schedule, verify-first
abort, and health-check were added). Update these docs when a schedule,
path, or auth mechanism changes.*
