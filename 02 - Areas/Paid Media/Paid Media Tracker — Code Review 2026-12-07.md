# Paid Media Tracker — Code Review 2026-12-07

Full review of app v80 + cron `2026-12-03b` (server `dist/_worker.js`, front end `dist/js/app.js`, cron `cron-worker/worker.js`). Read-only; nothing changed. Key items re-checked against the code. Status: **awaiting Allie's pick of what to fix.** See [[Paid Media Tracker — Build Debrief]].

## Fix soon — security
1. **Cron `?run=` hooks have no password.** Anyone with the cron URL can see ownerless-SQL contact names/emails (`?run=sqlreview`), spend/budgets, trigger Chat posts that tag Merve/Yeddah, mark SQL nudges as seen, or burn API quota. Fix: `HOOK_KEY` secret, required as `&key=` on every `?run=`. Root page also lists which secrets are set.
2. **Deactivated users stay logged in up to 72h**; password reset doesn't kick old sessions. Fix: reject inactive users on every API call.
3. **Session signing falls back to key `'x'` if SESSION_SECRET is missing** (e.g. a preview environment) → forgeable admin cookie. Fix: fail closed.
4. **Report-asset uploads accept any file type** and serve it on the app domain (HTML/SVG could run script as Allie). Fix: images only + safe headers.

## Fix soon — wrong numbers / false alerts
5. **"Today" is UTC everywhere (app + server).** After ~6pm CT on the last day of a month the app flips to next month: MTD ≈ empty, every channel "behind pace", "no data yet" alerts. Fix: one Central-time "today".
6. **Pace math counts today as a full day** (app pacing + cron goal-pace). Cron: a month exactly on goal shows 🟡 "behind pace" on day 5 every month. Fix: `(day-1)/days`.
7. **Budget pacing on non-month ranges (Last 30/90, custom) is wrong** — spend from the straddled month dropped, but its whole budget counted → "under" everywhere.
8. **Chat alerts are marked "posted" even if the post failed** → a missed ping isn't retried until Monday / it gets worse.
9. **Pages stick on "Loading…" when the API errors** (errors never caught) and fast clicks can paint an old view over the new one.

## Worth fixing
10. Cron may be near Cloudflare's 50-call-per-run limit on the Free plan (CallRail/GA4/Chat posts fail first, silently) — depends on Workers plan.
11. TikTok December spend never finalizes after Jan 1 (only pulls the current year).
12. HubSpot leads pull will hit HubSpot's 10,000-result cap around late 2027 (pull grows from Jan 2026).
13. Pace check-in vs cron reminder can disagree (app quiet, cron still says "no check-in yet").
14. A broken platform sync makes that channel look "paused" → its alerts go silent (health alert still fires).
15. View-as + Close Month shows/submits Allie's own report, not the buyer's.
16. Either buyer can edit any channel's budget; reports can be marked submitted without required sections; HubSpot apply could wipe frozen 2025 months if called with them.
17. Leads save failures are swallowed ("Saved N days" even if some failed); several admin buttons have no error message.
18. Unescaped region/source text from uploaded sheets rendered as HTML.
19. Cron Chat link uses `APP_URL` — confirm it's `https://mtmpaidmedia.com`, not pages.dev (blocked in Turkey).
20. Lead totals for windows spanning 2025→2026 prorate wrong (hits YoY compare from Jan 2027).

## Nits / improvements
- MER subtitle rounds 0.4× to "$0"; the year-summary shortcut never matches (extra queries); dashboard runs ~50–70 D1 queries in series (budgets per month, pacing twice); dead digest/email code in cron.
- Structure: one shared date module (Central today + proration) and one shared module for code duplicated between app and cron (insights, check-ins, HubSpot pull) to stop drift.
