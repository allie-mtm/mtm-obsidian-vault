---
type: automation
status: active
created: 2026-12-18
last_confirmed: 2026-12-10
tags: [automations, social, video, icloud, launchd]
---

# album-pull: MTM shared album to Social Video Library

**Purpose:** Pulls Allie's social source footage from the iCloud shared album "MTM" onto the Mac as full-quality originals. The folder is the clip source for CapCut draft builds. Started 2026-12-10.

## Where everything lives

| Piece | Path |
|---|---|
| Source | iCloud shared album "MTM" on Allie's iPhone (2 years of social content) |
| Script | `~/mtm-album-pull/pull.py` |
| Commands | `list` and `download DEST` |
| Output | `~/Desktop/Social Video Library/{Videos,Photos}` |
| File naming | `YYYY-MM-DD filename` |
| launchd job | `com.mtm.albumpull` |
| Schedule | Weekdays (Mon to Fri) 6:30am |
| Python | FDA granola venv Python |
| Log | `~/mtm-album-pull/daily.log` |

## How it works

- The album link uses the new photos.icloud.com/shared/album/<key> format, a CloudKit shared collection.
- It serves the full-quality originals, not the old 2048px/720p copies.
- The key is hard-coded in `pull.py`.
- Re-running skips files already in the folder, so it picks up items that finished syncing later.
- A lock keeps overlapping runs from colliding.

## Decisions (Allie)

- No iCloud Photos and no Shared Albums toggle on this Mac. Personal photos and other shared albums stay off it.
- AirDrop is too slow for about 2k items.
- Auto-sync approved 2026-12-10.
- The album's Public Website link stays ON on purpose. The link is not shared with anyone else.
- The Public Website setting also lets anyone with the link add content. Allie chose to keep it on for the auto-sync.
