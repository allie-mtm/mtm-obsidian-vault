---
type: reference
created: 2026-11-24
---

# vault-backup — the vault's GitHub backup

**Purpose:** A second, independent copy of the whole vault with full version history, on top of Obsidian Sync. Every 30 minutes, any changes are committed and pushed to the private GitHub repo **`allie-mtm/mtm-obsidian-vault`**.

**Why this Mac:** It used to run through the Obsidian Git plugin on the carry laptop, which only backed up while that laptop was open. On 2026-11-24 the backup moved to the office Mac, which is on 24/7, and the plugin on the carry laptop was turned off. **Only one machine should push to the repo.**

## Where everything lives

| Piece | Path |
|---|---|
| Script | `~/mtm-vault-backup/backup.py` |
| launchd job | `~/Library/LaunchAgents/com.mtm.vaultbackup.plist` (every 30 min + at login) |
| Interpreter | `~/mtm-granola-verify/venv/bin/python` (has Full Disk Access, needed to read the Desktop vault) |
| Log | `~/mtm-vault-backup/backup.log` (`ok` every run; `ERROR` on failure) |
| GitHub key | `~/.ssh/mtm_vault_deploy_2026-12`, a **deploy key on this one repo only** (write access, titled "Office Mac vault backup"); `~/.ssh/config` host alias `github-vault` |
| Git folder | `~/Desktop/MTM Trailers/.git` (Obsidian Sync doesn't sync dot-folders) |

## History reset (2026-12-21)

The repo's history was cleared to remove old unscrubbed Granola notes. The GitHub repo was deleted and recreated, and history restarts from a single snapshot of the cleaned vault on 2026-12-21. Nothing before that date can be rolled back from GitHub. The old deploy key stayed tied to the deleted repo, so a new one was made.

## What's in and out

- **Ignored** (repo `.gitignore`): `.obsidian/workspace.state`, `.DS_Store`, and the 2026-05-27 Allie/MJ lunch note.
- **Unscrubbed Granola notes are held back** (since 2026-12-18): files in `_Granola Inbox/` with a `granola_id` are left out of the commit until the scrub job has cleaned them (note has `scrubbed_on`; a transcript goes in once its note does). The log notes `held back N unscrubbed Granola file(s)`. Before this, new notes were backed up before the daily scrub ran, so older commits still hold the removed remarks.
- **Held back on this Mac** (`.git/info/exclude`): `_Meta/Automations/*.csv` (HubSpot record exports). Allie said to leave these out (2026-11-24).
- **Plugin files** (`.obsidian/plugins/*`, `community-plugins.json`) stay in the repo as last pushed from the carry laptop, but this Mac doesn't track changes to them (git `skip-worktree`). This Mac doesn't have those plugins installed, so they aren't deleted from the repo.

## Obsidian Sync gap (found 2026-11-24)

Obsidian Sync was **not** carrying non-note files (.docx, .xlsx, .html, .csv, .rtf) between laptops. Each laptop had files the other didn't. On setup, the 4 that existed only on the carry laptop were restored here from GitHub. Until "Sync other file types" is turned on in Obsidian Sync, Office/HTML files created on the carry laptop won't reach GitHub.

## Checking on it

- Health check (daily 8:30) alerts if there's been no successful backup in 6 hours, an `ERROR` since the last success, or a non-empty `launchd.err.log`.
- Manual run: `launchctl kickstart -k gui/$(id -u)/com.mtm.vaultbackup`, then check `tail ~/mtm-vault-backup/backup.log`.
- History: github.com/allie-mtm/mtm-obsidian-vault/commits
