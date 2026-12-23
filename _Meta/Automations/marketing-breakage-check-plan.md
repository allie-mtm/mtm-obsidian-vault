---
type: project
status: proposed, not built
created: 2026-12-23
tags: [automations, monitoring, callrail, hubspot]
---

# Marketing breakage check: baseline and plan

Worth building as a small check, not the full list first proposed. Nothing is built.

## What normal looks like (Sept 28 to Dec 22, 2026)

| Measure | Normal |
|---|---|
| CallRail calls per weekday | Typically 11 to 18, range 5 to 30 outside Thanksgiving |
| CallRail calls per weekend day | About 1; zero is common |
| Calls reaching HubSpot | 99% (558 of 564, April 2 to May 26). Don't use June to December, which was broken |
| Time for a call to reach HubSpot | About 6 minutes after it ends |
| New HubSpot contacts per weekday | Typically 8 to 12, imports left out |
| Trailer Inquiry form | Longest quiet stretch 2 weekdays |
| Get a Quote form | Longest quiet stretch 6 weekdays |
| Workflows | 108 total, 70 on |

- Small phone lines can go weeks without a call, so "no calls" is not a useful alert for them.
- Form figures count only each contact's first and latest submission, so they run low.

## State on December 23, 2026

| Item | Status |
|---|---|
| CallRail to HubSpot | Working since 10:54 am: 6 of 6 calls |
| CallRail connections | All 5 Active |
| Main trailer forms | Arriving, and every lead has an owner |
| Quote auto-close | Working. The December 20 warning came from the 11 deals left open on purpose |
| Mac health check email | Broken: every alert email since at least December 6 failed. Phone push works |
| CallRail contacts with no owner | 87 of 102 |
| Contact Us leads with no owner | 11 of 19 |
| 4D form leads with no owner | 3 (December 3, 8 and 14) |
| 2026 SQLs with no owner | 29 |

## Already covered by the Paid Media Tracker
- Broken ad platform, GA4, HubSpot or CallRail data pulls
- LinkedIn login expiring
- New SQLs with no owner, Mondays
- Lead, cost and spend dips, by month

## Proposed first version
1. **Calls, daily:** match every CallRail call to a HubSpot call by phone and time, reported by line
2. **CallRail settings, daily:** alert if a filter changes or a connection stops being Active
3. **Monday message:** counts, such as "71 of 71 calls matched", plus leads with no owner. "Couldn't check" never reads as healthy
4. **Form test:** submit a test lead after every form edit and once a month
5. **Change log:** date, who, what, and the test that proved it works

**Left out:** daily no-owner or no-source alerts, quiet-line alerts, tracking drift, text checks.

## To confirm before building
- CallRail's key can read filters and connection status (its documentation says this is available)
- Cloudflare plan, because the free plan limits each run
- Whether website form entries can be read (Gravity Forms key)

Related: [[health-check]] · [[hubspot-quote-autoclose]] · [[HubSpot — Missed SQL Audit (2026 Leads)]]
