---
type: reference
created: 2026-07-10
---

# migration-scripts — Claude Team-plan switch, de-risked

> [!success] Done — MTM is on the Team plan
> Allie's account migrated **2026-07-20**. These scripts are now for **any future account change or `claude` re-login** (e.g. a new hire's setup, or if the CLI login ever drops). The context below is kept as history.

**Context:** MTM is migrating individual Claude subscriptions to an MTM Team
plan (Daniel Klumpp, July 2026). The migration closes the personal account,
which kills the Claude CLI OAuth login that both Granola automations ride —
plus all claude.ai connectors, Skills, and custom instructions ("won't move"
per the migration dialog). These two scripts turn migration day into a
snapshot → migrate → verify checklist. Allie's ask going in: a **Premium
seat** on the Team plan (per-seat usage, Opus access).

## The scripts

| Script | When to run | What it does |
|---|---|---|
| `~/mtm-migration/preflight.sh` | **Right before** clicking "Migrate now" | Zips the vault, records the current account identity, snapshots launchd state, dry-runs all three automations as a baseline, writes `CHECKLIST.md` |
| `~/mtm-migration/postflight.sh` | **After** migrating + re-logging-in `claude` | Shows the new account identity, **probes auth + Opus access** (`claude-opus-4-8` — the model the automations pin), dry-runs everything, confirms launchd jobs, prints PASS/FAIL per item |

Snapshots land in `~/mtm-migration/snapshots/<timestamp>/`
(`latest` symlink points at the newest). Re-run preflight freely — only the
last snapshot before migration matters. Validated end-to-end 2026-07-10.

## Migration-day flow

1. `~/mtm-migration/preflight.sh` → all OK
2. Export anything that lives ONLY in a chat/Cowork project (account closes
   irreversibly; only ~3 chats, 1 project, and Memory migrate)
3. Click **Migrate now**
4. `claude` → log in under the MTM org → confirm **Premium seat**
5. Reconnect connectors: Gmail, Drive, Granola, HubSpot, Adobe, Canva, Figma
6. Re-add Skills + custom instructions; re-enable Remote Control + push
7. `~/mtm-migration/postflight.sh` → everything PASS
8. Backstop: even if something is missed, the [[health-check]] alerts by
   08:30 the next morning

## What migration does NOT touch

The vault, all automation code/venvs/plists, the copy-sync Google service
account, and local Claude memory files — all on disk, all account-independent.
The knowledge layer survives any account; only the **access layer** (logins,
connectors) must be re-wired.
