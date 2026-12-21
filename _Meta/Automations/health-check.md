---
type: reference
created: 2026-07-10
---

# health-check — the watchdog for the watchdogs

**Purpose:** Before this existed, every automation failed *silently* —
errors only landed in log files nobody reads. The health-check runs each
morning after the other jobs, verifies they ran when expected and finished
clean, and **alerts phone + email on any failure**. Silent when healthy.

**Design rule:** the alerter deliberately does **not** use Claude, because
the most likely failure (a dead Claude CLI login, e.g. after an account change or
forced re-login) would kill a Claude-based alerter too.

## Where everything lives

| Piece | Path |
|---|---|
| Script | `~/mtm-healthcheck/healthcheck.py` (system `python3`, stdlib only) |
| Config (channels, topic, address) | `~/mtm-healthcheck/config.json` |
| launchd job | `~/Library/LaunchAgents/com.mtm.healthcheck.plist` |
| Logs | `~/mtm-healthcheck/logs/healthcheck.log` |

## Schedule

**Daily 08:30** (after the 08:00 Granola jobs) + **at login** — with an
internal guard: it silently skips if it already ran in the last 20 hours,
so login catch-ups don't spam.

## What it checks

1. **granola-filer** completed within the last 26h with 0 errors (and did
   not abort because verify-first failed)
2. **granola-verify** log has no recent ERROR lines
3. **copy-sync** completed within the last 5 days with no errors
4. Every `launchd.err.log` is empty
5. The `claude failed` pattern in any recent Granola log → flagged
   explicitly as a **likely Claude auth/model problem** with the fix
   (`claude` → re-login → confirm Opus)
6. All four `com.mtm.*` launchd jobs are actually loaded

**Recovery-aware (added 2026-07-23):** checks 1, 2, 3 and 5 only treat an
error (or `claude failed`) line as a *live* problem if **no clean run
completed after it**. Once a later run finishes clean (`=== done: … 0
error(s) ===`, or `=== done ===` for sync), the stale error stops alerting.
This kills the nuisance ping where a *transient* hiccup that the next
morning's run already recovered would otherwise re-alert for up to 26h. A
genuinely still-broken job (most recent run ended with errors) still alerts —
see `live_errors()` / `last_clean_completion_ts()` in the script.

**Added 2026-11-10:** `com.mtm.deskvoice` ([[desk-voice]], the weekday hourly desk run) is in the expected-jobs list. Its two logs (`~/mtm-desk-scan/logs/voice.log`, `brief.log`) are checked for ERROR lines and `claude failed`, plus `voice.launchd.err.log`. There is no "last run" age check, because those logs are only written when there was work to do.

## Alert channels

- **Phone push — ntfy.sh.** Topic is in `config.json`. To receive: install
  the **ntfy** app (iOS App Store), Subscribe to topic → enter the topic
  string from config. Anyone who knows the topic string could send you
  notifications, so treat it like a password (it contains a random suffix).
  **Tested working 2026-07-10.**
- **Email — Mail.app via AppleScript** to allie@mtmbuilt.com. **Requires an
  enabled account signed into Mail.app** — allie@mtmbuilt.com (Google) was
  signed in via System Settings → Internet Accounts on 2026-07-10 and
  delivery was confirmed received. The script pre-checks that an enabled
  account exists and reports an honest failure otherwise (the first version
  reported success while Mail — iCloud-only, disabled — silently dropped
  the message; ntfy's email bridge was evaluated as a no-account alternative
  but requires a paid ntfy plan). If this Gmail account is ever removed from
  Mail.app, email alerts stop and only push remains.

## Manual runs

```bash
/usr/bin/python3 ~/mtm-healthcheck/healthcheck.py --force   # full check now
/usr/bin/python3 ~/mtm-healthcheck/healthcheck.py --test    # test both alert channels
```

## Failure modes

- If **both** alert channels fail, the problem list still lands in
  `logs/healthcheck.log` (and the check re-alerts daily until fixed).
- If the health-check itself dies, nothing watches the watchdog — its own
  `launchd.err.log` is the place to look if alerts ever seem suspiciously
  absent for a week.
