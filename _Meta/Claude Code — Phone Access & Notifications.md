---
type: setup-note
created: 2026-06-29
tags: [claude-code, setup, notifications]
---

# Claude Code — Phone Access & Notifications

Set up 2026-06-29 so I get pinged when Claude Code needs me and can reply from my phone when away from the desk.

## What's turned on

- **Always-on Remote Control** — every Claude Code session is automatically reachable from my phone. Set via `/config` → *Enable Remote Control for all sessions*.
- **Push notifications** — `/config` → *Push when Claude decides* + *Push when actions required*. Claude pings my phone when a long task finishes or it needs a decision/approval.
- **Claude mobile app** signed in as allie@mtmbuilt.com (same account as the Mac).

**Why:** So I'm not stuck staring at the terminal — I can walk away, get a phone push when Claude needs something, and reply right from the app.

## How it works day to day

1. Start any session on the Mac normally (`claude`). Remote Control is auto-on.
2. On the phone: Claude app → **Code** tab → tap the session (green dot = Mac is online & live).
3. From the phone I can: send messages, approve/deny tool use, view files.
4. Push notification arrives when Claude finishes or needs me → tap in and reply.

## Good to know / gotchas

- The session **runs on the Mac** — keep the terminal open and the Mac awake + online. Sleep or ~10+ min network loss = session times out.
- Interactive pickers (`/resume`, `/plugin`) only work on the desktop, not the phone.
- If a push doesn't arrive: check notifications are allowed for the Claude app in phone Settings, and no Focus mode is muting it.
- Requires Claude Code v2.1.110+ (I'm on 2.1.195) and a Pro/Max/Team plan.

## Commands reference

| Task | Command |
|------|---------|
| Open a session to phone (one-off) | `/remote-control` or `/rc` |
| Download the mobile app (QR) | `/mobile` |
| Settings (remote control + push) | `/config` |
| Check version | `claude --version` |

Related: see the shareable team one-pager exported alongside this note.
