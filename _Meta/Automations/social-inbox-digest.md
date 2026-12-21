---
type: reference
created: 2026-12-10
---

# social-inbox-digest: daily unanswered comments + DMs

**Purpose:** Each morning, posts the Facebook/Instagram comments and DMs still waiting on a reply to the private Google Chat space **Social Inbox**, @mentioning Allie, so leads aren't missed between Business Suite visits. No post on empty days. Read-only against Meta.

## Where everything lives

| Piece | Path |
|---|---|
| Script | `~/mtm-social-inbox/digest.py` (stdlib only) |
| Meta token (chmod 600) | `~/.mtm-meta-page-token`: system user "MTM Comments Reader", regenerated 2026-12-10 with `pages_messaging` + `instagram_manage_messages` added (shared with [[fb-comments]]) |
| Chat webhook (chmod 600) | `~/.mtm-social-inbox-webhook`: webhook "Social Inbox Digest" in space Social Inbox |
| launchd job | `~/Library/LaunchAgents/com.mtm.socialinbox.plist`: daily 07:00, FDA Python |
| "New" tracking | `~/mtm-social-inbox/state.json` |
| Dismiss form (MTM Drive, MTM-only responders) | Google Form **Social Inbox – Dismiss** → Sheet **Social Inbox – Dismissed (responses)** (`1kzPIKJdNCm4sFxyzkrIQHnME03Yejy9SDBo6vqyDzwM`), shared Viewer with the copy-sync service account |
| Dismiss reader | `~/mtm-social-inbox/read_dismissed.py` (runs under `~/mtm-copy-sync/venv`) |
| Log | `~/mtm-social-inbox/logs/digest.log` (watched by [[health-check]]) |

## What it checks

| Source | Window |
|---|---|
| Comments on Page posts + Instagram posts | posts from the last 45 days |
| Comments on live ads (incl. dark posts) | all currently active ads |
| Messenger DMs | conversations active in the last 14 days |
| Instagram DMs | same, when Meta returns them (see Open items) |

All 8 Pages: Midwest Trailer MFG / MTM Trailers, Four Degree Trailer, Northeast MTM Trailer Sales Bob, Ken-MTM Trailers, Ken Mecum Jr, Carl J. Puetz, Drake Stevens MTM Parts & Service, Aluminum and Steel trailer sales.

## Rules

- **Waiting** = the customer's last message has no real reply from our side after it. Items stay in the digest until answered, up to 14 days.
- **Auto-replies don't count as answers:** Auto reply, Away message, FAQ answers, the 9 "Comment to message" automations, and system notes (Auto-label, "You are responding to a user comment") are recognized by text (`AUTO_PATTERNS` in the script) or by being sent ≤3 seconds after the customer's message.
- If an automation's wording changes, add the new wording to `AUTO_PATTERNS`.
- **Layout:** grouped by Page (main MTM Page first, then A–Z), then 💬 Comments and ✉️ Messages, oldest first. No lead sorting (Allie 12-10).
- Tag-only / emoji / short-praise comments are counted in the footer, not listed.
- 🆕 = first time in the digest.
- **Dismiss:** each item has a Dismiss link → pre-filled form (8-character item ID + Page/type label) → Submit. The digest drops any item whose ID is in the Sheet. A new message or comment from the same person gets a new ID, so it shows up again. To undo a dismiss, delete its row in the Sheet.
- Facebook commenter names don't come back from the API (shown as "Someone"); DM names do.

## Run by hand

- `python3 ~/mtm-social-inbox/digest.py --dry`: print instead of posting (~4 min)
- `python3 ~/mtm-social-inbox/digest.py`: post now

## Open items

- Instagram DMs: NOT covered yet. Cause: Meta app **MTM Ad Reporting** (1553883063186206) is in **Development mode**, so the API sees only 1 old Instagram thread ("Allow access to messages" is already ON). Fix = switch app to Live, which needs a valid Privacy Policy URL (https://www.mtmtrailers.com/privacy-policy/). That's **blocked until Cultivate removes the website's bot/AI-crawler block** (site returns 403 to automated requests). After Live: re-test; Meta may also require Advanced Access (App Review) for instagram_manage_messages.

## History

- 2026-12-10: Dismiss links added (Google Form + Sheet in MTM Drive).
- 2026-12-10: layout changed to by-Page → Comments / Messages (no lead sorting).
- 2026-12-10: built; first digest posted (9 waiting, 4 possible leads).
