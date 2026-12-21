---
type: reference
created: 2026-11-17
---

# fb-comments — Facebook & Instagram comment pull

**Purpose:** Pulls every comment on MTM's Facebook Pages, linked Instagram
accounts and ad posts (including dark posts) through the Meta Graph API, so
comments no longer have to be gathered by hand in Business Suite. Read-only
against Meta.

## Where everything lives

| Piece | Path |
|---|---|
| Script | `~/mtm-fb-comments/pull.py` (stdlib only) |
| Token (chmod 600) | `~/.mtm-meta-page-token` — system user "MTM Comments Reader" (Employee) via MTM Ad Reporting App |
| launchd job | `~/Library/LaunchAgents/com.mtm.fbcomments.plist` — monthly, 1st at 06:30, FDA Python |
| Output — Drive | shared drive `Sales & Marketing/MTM Marketing /AEO GEO Measurement Tool/Facebook Comments/MTM Facebook & Instagram Comments.csv` (written through the Drive desktop mount, rebuilt each run) |
| Output — Desktop copy | `~/Desktop/MTM Facebook & Instagram Comments.csv` (rebuilt each run) |
| Output — master | `~/mtm-fb-comments/data/comments.csv` and `store.json` (keyed by comment id) |
| Run history | `~/mtm-fb-comments/data/runs.log` |
| Logs | `~/mtm-fb-comments/logs/launchd.{out,err}.log` |

## What it covers

- 8 Pages: Midwest Trailer MFG / MTM Trailers, Four Degree Trailer, Northeast MTM
  Trailer Sales Bob, Ken-MTM Trailers, Ken Mecum Jr, Carl J. Puetz, Drake Stevens
  MTM Parts & Service, Aluminum and Steel trailer sales — plus their linked
  Instagram accounts and ad account `act_752892361757485`.
- **Monthly run** (`pull.py`, changed from daily on 2026-11-18 at Allie's request): posts from the last 90 days, plus ads that are
  active or were changed in the last 90 days. About 5 minutes.
- **Full history** (`pull.py --full`): every post and every ad creative. About
  3 hours 20 minutes. First run 2026-11-17: 3,382 comments, 2016-07 onward.

## Known limits (2026-11-17)

- Facebook does not return commenter names with this token; only the Page's own
  replies carry a name. Instagram usernames come through.
- A new comment on a post older than 90 days that is not a current ad is only
  picked up by a `--full` run.
- Ad posts on Page id `737909079398213` are skipped: that Page is not assigned
  to the system user.
- In the full pull, 63 Facebook ad posts and 1,638 Instagram ad posts could not
  be read (cause not investigated).
- Not yet in the health-check watchdog.
- **Merged 2026-11-18:** names, categories and "MTM replied?" flags from the older `MTM_Facebook_Comments` sheet (Business Suite export, 754 rows, main Page, Dec 2024–Oct 2026) are stored on the matching comments in `store.json` and survive every run. Four comments only the export had are in `data/export_only.json` and are appended to the CSV. `pull.py --csv-only` rebuilds the CSV without calling Meta. Backup of the pre-merge data: `data/store.before-merge.json`.
- The older sheet's Summary and Notes tabs were not carried over; the sheet was moved to the Drive trash on 2026-11-18 at Allie's request.
