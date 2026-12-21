---
type: reference
status: active
tags: [automations, hubspot, sales-pipeline]
created: 2026-10-26
---

# hubspot-quote-autoclose — the 60-day Quote Expired closer + its watchdog

**Purpose:** Keeps the New Trailer Sales Pipeline honest. Any deal that has sat
in **Quote Sent** for 60 days gets moved to **Closed Lost** with Closed Lost
Reason **"Quote Expired."** Without it, dead quotes pile up in Quote Sent and
distort the pipeline.

This one is a **HubSpot workflow**, not a script on the Mac. Nothing local runs
it, and the vault [[health-check]] does not watch it. Its watchdog lives inside
HubSpot (see below).

## Where everything lives

| Piece | Where |
|---|---|
| Auto-close workflow | HubSpot → Automations → **"Auto Close Lost – Quote Expired (60 Days in Quote Sent)"**, flow id `1693654853`, portal `44009009` |
| Watchdog list | Active deals list **"WATCHDOG – Quote Sent aging 120+ days (auto-close monitor)"** |
| Watchdog alert | Workflow **"WATCHDOG – Quote Sent 120+ days ALERT (auto-close monitor)"**, flow id `1888429198`. Emails Allie when a deal crosses 120 days in Quote Sent |
| Cleanup audit files | 2026-09-28: Google Drive ("MTM Quote-Sent Auto-Close Cleanup — 251 deals…"). 2026-10-26: `MTM Quote-Sent Auto-Close Cleanup - 127 deals 2026-10-26.csv` (copy next to this note, original on Desktop) |

## How the workflow works (as of 2026-10-26)

1. **Trigger:** deal stage is Quote Sent **and** date entered Quote Sent is more
   than 45 days ago. Re-enrollment is on. HubSpot re-checks this nightly, so
   deals get added around 12:03 AM each night once they pass 45 days.
2. **Delay:** until 60 days after the date the deal entered Quote Sent.
3. **Branch "Quote Sent = 60 days":** date entered Quote Sent is more than
   **59** days ago **and** the deal is still in Quote Sent.
   - Yes → set stage to Closed Lost → set Closed Lost Reason to Quote Expired.
   - No ("None met") → end. Covers deals that moved on during the delay.

## Healthy vs broken

- **Healthy:** "Quote Expired" closes show up every few days, and almost nothing
  stays in Quote Sent past 60 days except deals reps are actively working.
- **Broken:** Quote Sent deals older than 60 days keep piling up, and the
  watchdog alert emails start arriving. **An email from the watchdog means the
  closer has stopped working.**
- **Expected trickle:** deals we deliberately left open during a cleanup (see
  below) will still cross 120 days and fire the alert. That's expected, not a
  new failure.

**How to check by hand:** open the workflow → Performance history → Enrollment
history. Set a date range, click a deal, and read its run log. "Continuing on
the 'None met' branch" for a deal that's still in Quote Sent means the branch is
wrong again.

## Known gotchas

1. **Off-by-one in the branch.** HubSpot reads "more than 60 days ago" as
   *before the start of the day 60 days back.* The delay releases a deal at
   exactly 60 days, so a "more than 60" check always fails at that moment.
   **Keep the branch one day under the delay (59 vs 60).** If you ever change
   the delay length, change the branch to match.
2. **Deals that fall through never come back.** A deal that ends on "None met"
   still matches the trigger, and re-enrollment only fires when the trigger
   flips from false to true. Time passing doesn't count, so a stranded deal
   stays stuck forever. **Backlogs have to be cleared by hand** (bulk close, or
   manual re-enroll with the workflow's Enroll button). Waiting doesn't fix it.
3. **Watchdog emails depend on notification settings.** The alert is a HubSpot
   internal notification. It only arrives if workflow notifications are on
   (Settings → Notifications → Workflows).
4. **Bulk closes through the HubSpot connector cap at 10 deals per call.** The
   HubSpot UI bulk edit (Deals index) works for larger sets. Closed Lost Reason
   is required whenever the stage is set to Closed Lost.

## History

- **~Oct 2025 → mid-2026:** workflow silently closed almost nothing (enrollment
  stranding, gotcha 2).
- **2026-08-14:** workflow rebuilt.
- **2026-09-22:** bulk-closed **1,411** stranded deals (entered Quote Sent
  before 2026-05-22) through the Deals index bulk edit. Removed the workflow's
  failing "expires in 15 days" internal email step. Quote Sent went from 1,992
  to 583. Watchdog list + alert workflow built.
- **2026-09-28:** watchdog was firing daily. Bulk-closed **251** deals more than
  60 days old. **Protected 30** contacted in the last 30 days.
- **2026-10-15:** scheduled cloud check ran.
- **2026-10-26 — root cause found and fixed.** Alerts were still coming in.
  HubSpot data showed **zero** "Quote Expired" closes since 9/28. Old deals
  weren't the only problem; 68 deals that entered *after* the Aug 14 rebuild
  were also stuck. Enrollment was fine (71 deals sitting in the delay), but the
  run log for ISBTrucking23RB showed it enrolled 9/29, finished the delay 10/13,
  then took **"None met"** and ended. That's gotcha 1: the branch said "more
  than 60 days ago." **Changed it to "more than 59 days ago"** and confirmed the
  change saved. On Allie's OK, bulk-closed **127** fall-through deals (entered
  Quote Sent before 8/27, no contact since 9/26 or never contacted) as Closed
  Lost / Quote Expired. 13 batches, 0 failures. **Protected 34** contacted in
  the last 30 days. Audit CSV saved (see table above).
- **2026-10-28 (scheduled):** one-time cloud routine
  `trig_016Lk4PpoLn1yY4yQGuXZd4d` runs at 9:00 AM CDT. It's read-only and sends
  Allie a WORKING / STILL BROKEN verdict: did the workflow close deals on its own
  from 10/27 on, and are any deals that entered on or after 8/27 stuck past 60
  days? Manage it at https://claude.ai/code/routines/trig_016Lk4PpoLn1yY4yQGuXZd4d.
  *Result: pending, add here once it runs.*
- **2026-11-30 health check (Allie asked "is it broken?"):** NOT broken. Quote
  Expired closes are landing every week since the fix (weeks of 11/2, 11/9,
  11/16, 11/23). Zero deals that entered Quote Sent on/after 8/27 are stuck past
  60 days. Only 32 deals sit in Quote Sent >60 days, all entered 5/26–8/25 = the
  protected group from 10/26 (34→32). 12 of them are past 120 days (entered
  before 8/2), which is why the watchdog keeps emailing; ~9 more (entered 8/3–8/7)
  cross 120 in the first week of December. Several protected deals now have no
  contact since late Sept / early Oct, so they're stale and could be closed by
  the reps or bulk-closed on Allie's OK.
- **2026-11-30 cleanup (round 4, Allie's OK):** bulk-closed **15** protected
  deals with no contact in 30+ days (last contact before 10/31) as Closed Lost /
  Quote Expired via manage_crm_objects (2 batches, 0 failures). Verified: Quote
  Sent >60d is now 32→17, all 17 contacted 11/2 or later (still protected). 6 of
  those 17 are past 120 days, so a few watchdog alerts will continue until reps
  close them. Audit/reversal CSV on Desktop: "MTM Quote-Sent Auto-Close Cleanup -
  15 deals 2026-11-30.csv".

## Open items

- The **protected deals** (34 on 10/26, 17 left after 11/30) won't be closed by the workflow (they already fell
  through). Reps need to close them by hand once they're done with them. They'll
  keep firing the 120-day watchdog until then.
- **Future idea:** bring back the deleted "expires in 15 days" heads-up as a
  HubSpot **task** for the deal owner instead of an email.

Related: [[Decision Log]] · [[README]] · [[hubspot-backup]]

## 2026-12-18 — Round 5 (watchdog alerts)
- 17 deals >60 days in Quote Sent, all from the protected pre-8/27 group; zero post-fix deals stuck, so the workflow is still working
- Closed 6 with no activity in 30+ days → Closed Lost / Quote Expired: Perry26RBQF, Gomez23RBV011, Gomez23RBV031, TR - GMB 30STFFQuad, Road Tech 23STQF, Dragoneti 36ALFFTri
- 11 stay open (rep activity since 12/1, incl. Universal 23STQF note 12/1); small alert trickle continues until reps close them
