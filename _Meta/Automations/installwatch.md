---
type: reference
created: 2026-07-23
---

# installwatch — auto-logs what gets installed, per device

**Purpose:** keep the [[Device Setup & Installs Log]] from going stale. Two
mechanisms work together so *anything* installed gets recorded without you
having to remember:

1. **Daily scan (backstop):** snapshots dev/tooling on the machine, diffs vs the
   last snapshot, and logs only what changed. Catches installs done *any* way —
   GUI `.pkg`, `.dmg`, by hand, or by a tool — because it just notices what
   appeared. Silent when nothing changed.
2. **Claude hook (live + the "why"):** when Claude runs an install command, a
   PostToolUse hook logs it on the spot (tagged `⚡ via hook`) and nudges Claude
   to fill in *why* it was installed — the one thing a diff can't know.

Scope = **dev/tooling only** (CLIs, pip/npm/brew/pipx packages, runtimes,
launchd jobs). Everyday apps are intentionally ignored to keep noise down.

## Where everything lives

| Piece | Path |
|---|---|
| Script | `~/mtm-installwatch/installwatch.py` (stdlib only) |
| Hook wrapper | `~/mtm-installwatch/installwatch-hook.sh` |
| Snapshot state (local, **not** synced) | `~/mtm-installwatch/state/snapshot.json` |
| Logs | `~/mtm-installwatch/logs/` |
| Output (per device) | vault `_Meta/Devices/<label> — Install Changelog.md` |
| launchd job (M5) | `~/Library/LaunchAgents/com.mtm.installwatch.plist` — daily 09:00 + login |
| Hook config (M5) | `~/.claude/settings.json` → `hooks.PostToolUse` (matcher `Bash`) |
| launchd job (M4) | `~/Library/LaunchAgents/com.allie.installwatch.plist` — daily 09:00 + login |
| Hook config (M4) | `~/.claude/settings.json` → `hooks.PostToolUse` (matcher `Bash`) |
| FDA binary (M4) | `~/mtm-installwatch/venv/bin/python3` — dedicated `--copies` venv, needs Full Disk Access granted |

## Two gotchas that shaped the design

- **FDA / TCC:** the vault is under `~/Desktop`, which is TCC-protected. A plain
  `/usr/bin/python3` launchd job **cannot write there**. So both the launchd job
  and the hook run through the FDA-attributed venv python
  (`~/mtm-granola-verify/venv/bin/python`) — the same trick the Granola jobs use.
- **Deterministic collectors:** the scan resolves `node`/`npm`/`brew` by
  **absolute path**, not ambient `PATH`, so a launchd run and a shell run produce
  identical inventories (otherwise the diff reports phantom changes).

## No duplicates

When the hook logs a live install it also refreshes the snapshot, so the daily
scan won't re-report the same thing.

## Manual runs

```bash
PY=~/mtm-granola-verify/venv/bin/python
$PY ~/mtm-installwatch/installwatch.py            # scan now, log any changes
$PY ~/mtm-installwatch/installwatch.py --show     # print full current inventory
$PY ~/mtm-installwatch/installwatch.py --baseline # reset snapshot (no diff logged)
```

## M4 setup — done 2026-07-23 (one manual step pending)

Set up on the M4 the same day as the M5. Notes on how the M4 differs:

- **No Homebrew on the M4.** Collectors here = runtimes (node/npm/python3/ruby),
  npm globals, pip packages, `~/.local/bin` CLIs, and launch agents. No brew/pipx.
- **Script authored fresh from this spec** (not copied from the M5 — the folder
  isn't synced). Same behaviour; per-device snapshot + changelog mean the two
  machines never need byte-identical scripts.
- **Dedicated FDA venv.** The M5 reuses its Granola venv python; the M4 has no
  Granola stack, so installwatch got its own `--copies` venv at
  `~/mtm-installwatch/venv/`. The launchd job runs that venv's `python3`.
- **launchd + hook installed and loaded** (`com.allie.installwatch`, and the
  `PostToolUse` Bash hook in `~/.claude/settings.json`). Baseline captured.

**⚠️ Pending manual step:** the daily launchd scan can't write into the
`~/Desktop` vault until macOS grants **Full Disk Access** to
`~/mtm-installwatch/venv/bin/python3` (System Settings → Privacy & Security →
Full Disk Access). Until then the daily scan exits cleanly with an FDA notice in
its log; the **live Claude hook already works** (it runs under Terminal, which
has FDA). *(Related: the M4's `com.allie.granola-inbox-sync` job is failing for
the same TCC reason — its `claude` binary also needs FDA.)*

Related: [[health-check]], [[Device Setup & Installs Log]].
