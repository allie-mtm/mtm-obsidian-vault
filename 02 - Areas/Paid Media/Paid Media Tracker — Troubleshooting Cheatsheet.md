---
type: reference
tags: [paid-media, app, tracker, troubleshooting]
created: 2026-10-05
---

# Paid Media Tracker — Troubleshooting Cheatsheet

Quick fixes for the common things that go sideways with the tracker's auto-syncs. You diagnose by opening URLs in a browser — every URL below is written out in full to copy-paste directly. The `?run=` checks are **read-only**; nothing changes unless you append `&write=1`.

## 1. Start here — health check
Open this on its own. It lists the current build and every live connection ("Secrets seen"). Anything marked **MISSING** is the fault.

```
https://mtm-paid-media-tracker-cron.allie-64a.workers.dev/
```

## 2. Check a connection (read-only)
Open the one you need. **Data returned** = healthy (often just early in the month). **An error** = see section 3. To force a fresh pull, add `&write=1` to the end.

| Platform | URL |
|---|---|
| HubSpot leads | `https://mtm-paid-media-tracker-cron.allie-64a.workers.dev/?run=sync` |
| Meta | `https://mtm-paid-media-tracker-cron.allie-64a.workers.dev/?run=meta` |
| Google Ads | `https://mtm-paid-media-tracker-cron.allie-64a.workers.dev/?run=gads` |
| Microsoft / Bing | `https://mtm-paid-media-tracker-cron.allie-64a.workers.dev/?run=ms` |
| LinkedIn | `https://mtm-paid-media-tracker-cron.allie-64a.workers.dev/?run=linkedin` |
| TikTok | `https://mtm-paid-media-tracker-cron.allie-64a.workers.dev/?run=tiktok` |
| Organic traffic (GA4) | `https://mtm-paid-media-tracker-cron.allie-64a.workers.dev/?run=ga` |

## 3. Fix a lapsed token (platform shows "expired" / 401)
Open the link, approve, copy the new token → update that platform's token secret on the Worker → **redeploy** to apply it.

| Platform | Re-auth URL | Secret to update |
|---|---|---|
| **LinkedIn** (expires ~55 days) | `https://mtm-paid-media-tracker-cron.allie-64a.workers.dev/?li=auth` | `LI_ACCESS_TOKEN` |
| Google / Organic | `https://mtm-paid-media-tracker-cron.allie-64a.workers.dev/?gads=auth` | `GADS_REFRESH_TOKEN` |
| Microsoft / Bing | `https://mtm-paid-media-tracker-cron.allie-64a.workers.dev/?ms=auth` | `MS_REFRESH_TOKEN` |

*(Meta, HubSpot, and TikTok tokens are long-lived and rarely need this. Google/Microsoft auto-refresh — LinkedIn is the one that genuinely lapses.)*

## 4. Common situations
- **"No [month] data yet" alert** → run that platform's check (section 2). Data back = ignore (early-month). Error = section 3.
- **A secret shows MISSING after you changed one** → redeploy the Worker (Edit code → Deploy). Secrets don't bind until a redeploy.
- **Numbers look stale** → check the dashboard "Last updated" stamps, then force a pull with `&write=1`.
- **Deploy an app update** → drag `mtm-media-tracker-v<N>.zip` into the Pages project → Create deployment → hard-refresh (⌘⇧R) → the footer shows the live version.

## What runs on its own
Every platform auto-syncs **weekdays 6:00 AM Central**; the overdue-report digest emails **Tuesday 8:00 AM**. Only **LinkedIn's token** needs periodic human attention (~every 55 days).

---
*Source: app `~/Desktop/mtm-media-tracker/`, cron `cron-worker/worker.js`. Full build detail → [[Paid Media Tracker — Build Debrief]].*
