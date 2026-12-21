---
type: reference
created: 2026-12-18
---

# vault-health — monthly vault health report

**Purpose:** Catch vault drift early. On the 1st of each month it makes the safe repairs itself, rewrites `_Meta/Vault Health Report.md`, and sends one phone push if anything still needs a decision.

## What it repairs on its own

| Repair | Limit |
|---|---|
| Broken link | Only when exactly one note in the vault has that name |
| Empty folder | Never a top- or second-level folder, and never inside `_Granola Inbox`, `_Templates`, `_Attachments` or `00 - Daily` |
| Claude memory index over its limit | Shortens long lines, keeps a full copy beside the memory folder, moves the detail into each memory file |

Every repair is listed in the report under "Fixed automatically this run". No AI is involved.

## Phone push

- Same channel as the daily automation alerts (ntfy, settings in `~/mtm-healthcheck/config.json`).
- Sent only when something needs a decision: quiet projects, links it could not repair, stale core files, a review backlog.
- To act on it, tell Claude: "go through the vault health report".

## What it checks

| Check | Flags when |
|---|---|
| Meeting notes in `_Granola Inbox/_Review` | More than 5 waiting |
| Broken links to a vault path | Any |
| Active projects gone quiet | No edits in 60+ days |
| Always-loaded files (`CRITICAL_FACTS.md`, `Copy Voice & Standards.md`, `CLAUDE.md`) | No edits in 60+ days |
| Empty folders | Any |
| Claude memory index size | Over 24.4 KB (entries past that do not load in new chats) |

## Where everything lives

| Piece | Path |
|---|---|
| Script | `~/mtm-healthcheck/vault_health.py` |
| launchd job | `~/Library/LaunchAgents/com.mtm.vaulthealth.plist` (1st of the month, 8:15 AM) |
| Interpreter | `~/mtm-granola-verify/venv/bin/python` (has Full Disk Access) |
| Log | `~/mtm-healthcheck/logs/vault_health.log` |
| Report | `_Meta/Vault Health Report.md` |

## Notes

- The daily health check (`health-check.md`) confirms this job is loaded.
- Run it any time: `~/mtm-granola-verify/venv/bin/python ~/mtm-healthcheck/vault_health.py`
- Add `--no-push` to run it without the phone push.
