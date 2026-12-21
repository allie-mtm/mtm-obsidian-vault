---
title: Landing Page Performance — Auto-Updated
type: reporting-index
updated_by: mtm-lp-reporter automation
---

# Landing Page Performance (Auto-Updated)

This section holds landing-page performance notes that **update themselves automatically** — no manual updating. Each tracked page gets its own note below, pulling lifetime **views** and **form submissions** straight from HubSpot.

> [!warning] Don't hand-edit the tracked notes
> The per-page notes are overwritten on every run. Anything you type into them is lost on the next refresh. Add your own commentary in the weekly note instead and link back here.

## Tracked pages

- [[0% APR Friends & Family — LP Performance]] — *0% APR & No Payments 'Til Next Summer · Friends & Family*

## How it works

- **Schedule:** weekdays at 7:30 AM, **through Fri Oct 30, 2026** (last weekday before the Oct 31 end date). After that the job removes itself and the note shows final totals.
- **Job:** `~/mtm-lp-reporter/` (LaunchAgent `com.mtm.lpreporter`)
- **Source:** HubSpot content analytics, read through Claude's HubSpot connection — **no API key** (the CMS-analytics API scope is paywalled behind a higher HubSpot tier, so this routes around it).
- **To add a page / extend the end date:** ask Claude — "add &lt;page&gt; to LP reporting" or "run LP reporting through &lt;date&gt;." (Edit `PAGES` / `END_DATE` in `report.py`.)

*This index is maintained by hand; the per-page notes are automated.*
