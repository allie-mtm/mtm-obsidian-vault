---
type: reference
created: 2026-10-26
tags: [paid-media, tracker, alerts, google-chat]
---

# Paid Media Tracker — Alerts Guide

Two alert systems run in the cron Worker (`mtm-paid-media-tracker-cron`) and post to the **Marketing – Paid Media** Google Chat space. Both run **daily with the weekday 6am sync** and only post when their cadence says to. Full build notes: [[Paid Media Tracker — Build Debrief]].

---

## 1. Performance dip-watch — *per buyer*
Watches each buyer's channels for a sustained drop vs their own recent history.

- **Who it watches / pings:** Paid Search → **Merve**, Paid Social → **Yeddah** (only the responsible buyer is pinged).
- **Metrics:** Leads, SQLs, CPL, SQL CPL, CTR, Spend.
- **Compares:** the **last complete month** vs the **median of the prior 6 months** (self-calibrating — no fixed targets).
- **Triggers (🟡 warn):** Leads ↓≥20% · SQLs ↓≥25% · CPL/SQL-CPL ↑≥25% · CTR ↓≥25% · Spend ↓≥30% (underspend). **🔴 critical** ≈ 2× those.
- **Cadence:** **Monday weekly sweep** + a **~3-day mid-week re-nag** on anything still down + an **immediate post** if something worsens to 🔴. Only complete months are compared, so no day-1-of-month false alarms.

## 2. Leads / SQLs goal-pace — *account total*
Watches whether the month is on track to hit the **goals you set**.

- **Who it watches:** current-month **Leads** and **SQLs** (HubSpot totals) vs the monthly **goal** in the **Goals tab**, pro-rated by day of month.
- **Who it pings:** **both** Merve and Yeddah (the lead/SQL goal is one shared total, not per-buyer).
- **Triggers:** behind pace **>10% = 🟡**, **>25% = 🔴**. Skips the first 4 days of the month (too little data to judge).
- **Cadence (leads are slow, so no time-nag):** pings on the **first slip, any day** (not held for Monday) → re-pings **only on material worsening** (🟡→🔴, or ≥10 points further behind than when it last pinged) → plus **one weekly Monday nudge** while still behind → **closes silently** when back on pace.
- **Requires the month's Leads/SQLs goals to be set** — no goal, no alert.

## 3. Leads / SQLs month-over-month pace — *account total* (added 2026-10-27)
Early warning that the **current month is falling behind last month** — works even with no goal set.

- **Who it watches:** current-month **Leads** and **SQLs** running total (company-wide) vs the **same day-span of last month** (apples-to-apples MTD — e.g. by the 15th, are we at/above where we were on the 15th last month).
- **Who it pings:** **both** Merve and Yeddah (account total, not per-buyer — daily data only exists company-wide).
- **Triggers:** behind last month's pace **>10% = 🟡**, **>25% = 🔴**. Skips the first 4 days of the month.
- **Cadence:** same as goal-pace — first slip any day → re-ping only on material worsening → weekly Monday nudge → closes silently when back on pace.
- **Combined with goal-pace:** if a metric is behind on *both* its goal and vs last month, you get **one** message with both lines (no double-ping).
- Preview in `?run=perfwatch` JSON under **`momPace`**.

---

## How to test (safe, read-only)
Open these in a browser (base = `https://mtm-paid-media-tracker-cron.allie-64a.workers.dev`):

- **Preview everything (no posting):** `…/?run=perfwatch` → returns JSON with **`dips`** (buyer dip-watch), **`goalPace`** (goal alerts) and **`momPace`** (month-over-month pace) — exactly what it sees right now.
- **Leads/SQLs by location (dashboard feature, not an alert):** `…/?run=geo` previews the breakdown; `…/?run=geo&write=1` rebuilds the `leads_geo` table on demand (otherwise it refreshes with the daily 6am sync).
- **Fire for real:** add **`&post=1`** → `…/?run=perfwatch&post=1` posts anything currently *due* to the Chat space.
- **Test a ping:** `…/?run=chattest` → drops a test message that @-mentions both buyers.
- **Check it's live / secrets set:** the base URL `…workers.dev` (no path) shows the build tag + which secrets/vars are set.

## Who gets @-pinged
Set by Worker **Variables** `MERVE_CHAT_ID` / `YEDDAH_CHAT_ID` (their Google Chat user IDs). To re-grab an ID (e.g. a buyer changes), use the Apps Script method noted in the Build Debrief.

## To tune or pause
- **Change thresholds, cadence, or which metrics** → tell Claude; it edits the Worker and you redeploy (Edit code → paste → Deploy).
- **Pause all alerts** → remove the `GCHAT_WEBHOOK_URL` Variable (alerts still compute, just can't post), or ask Claude.
- **Email instead of/along with Chat** → blocked until `mtmbuilt.com` is verified in Resend (buyers use personal Gmail); Chat is the channel for now.

## Deploying an alert change
Cron Worker → **Edit code → Cmd+A → paste the new worker.js → Deploy**. Confirm the build tag on the base URL changed. (A "update your Wrangler config" banner may appear on var changes — ignore it; we deploy via the dashboard, not Wrangler.)
