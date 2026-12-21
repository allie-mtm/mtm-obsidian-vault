---
type: reference
status: active
tags: [automations, hubspot, attribution, paid-media]
created: 2026-11-20
---

# hubspot-marketing-lead-source: one master workflow for Marketing Lead Source

**Purpose:** Sets the contact property **Marketing Lead Source**
(`marketing_lead_source`) from each lead's **true first touch**. The
[[Paid Media Tracker — Build Debrief|Paid Media Tracker]] reads this property
for paid attribution by source.

This is a set of **HubSpot workflows**, not a script on the Mac. Nothing local
runs them, and [[health-check]] does not watch them.

## Why it was rebuilt (Nov 19–20, 2026)

- Bing/Microsoft leads were being credited to Google. Microsoft Ads URLs carry
  `hsa_net=adwords`, Google's account id (`hsa_acc=1568902609`) and the same
  campaign names as Google, so HubSpot's "Paid Search" can't tell them apart.
- **13 separate workflows** were writing this one field: Original Traffic
  Source based, static-list based (lists 822–826) and "All X Contacts" dynamic
  list based (lists 855–859). They overwrote each other. A Bing ad URL hit both
  the Google and the Microsoft lists, and every Bing call was mapped to *Paid*,
  even Bing Organic ones.
- Audit file: `HubSpot Bing Attribution Audit 2026-11-19.csv` (copy next to this note).
  On 11-19, 32 contacts were hand-corrected to Microsoft (30 Paid, 2 Organic).

## Where everything lives (portal `44009009`)

| Piece | Workflow | State |
|---|---|---|
| **MASTER: Set Marketing Lead Source (first touch)** | `1930878866` | **ON** since 2026-11-20 |
| **Sync Marketing Lead Source changes from Contact to Deal** | `1931081552` | **ON** since 2026-11-20 |
| Copy Marketing Lead Source to Deal (original) | `1688082552` | ON, unchanged. Fills blank deal values, e.g. new deals |
| Sales Lead Source workflows | `1683949865`, `1684025715` | ON, unchanged |
| The 13 old Marketing Lead Source workflows | `1683991684`, `1684053567`, `1684002716`, `1806160003`, `1806160019`, `1806157162`, `1806115509`, `1806154666`, `1806202373`, `1806153132`, `1806155853`, `1806123157`, `1806123166` | **OFF** (not deleted) |

## How the master works

1. **Trigger:** create date after 11/19/2026 **and** Marketing Lead Source is
   unknown. Re-enrollment is off.
2. **15-minute delay**, so CallRail and form data can land first.
3. **If/then branches, first match wins:**
   - Already has a value → skip. This protects manual edits.
   - **First Page Seen** click IDs / UTMs → Microsoft (msclkid, utm_source=bing),
     Google, Meta, TikTok, LinkedIn.
   - **CallRail Source**, matched on the *exact* names: Bing Organic, Bing Ads,
     Google Organic, Google Ads, Facebook/Instagram Organic, Facebook Ads /
     MTM Facebook, tiktok / TikTok Ads, linkedin / LinkedIn Ads.
   - **HubSpot Original Traffic Source** as the fallback: Organic + Bing drill-down
     → Organic Microsoft; Organic → Organic Google; Paid Search → Paid Google;
     Paid Social → Paid Meta.

**Manual edits are safe.** The master only touches contacts whose value is
blank, and it never re-enrolls them. If you change a contact's value by hand,
the sync workflow copies the new value to **all** of that contact's deals,
overwriting their current deal value.

## Historical fix (2026-11-20)

Review file: `Marketing Lead Source Historical Fix - REVIEW 2026-11-20.csv` (copy next to this note; original on Desktop)
(623 rows, in groups A–D).

- **Group A, applied:** 154 contacts that had a blank value were filled
  (141 Meta, 10 Google, 2 LinkedIn, 1 TikTok). I verified the counts, and the
  sync workflow copied the values to their deals.
- **Group B (380, set by the old workflows) and Group C (32, old Bing Organic
  calls labeled Paid Microsoft): left as-is on purpose.** Allie: there were
  reasons they were set up that way. Do not re-propose them.
- **Group D (57):** Allie's own manual edits. Skipped.

## Known gotchas

1. **CallRail Source sometimes holds a later visit's URL.** Never
   substring-match it on bing/google/facebook. Use the exact source names only.
2. **New contacts follow the first-touch rules,** which differ from the old
   setup in places. Example: a CallRail "Google Organic" call is now Organic
   Google, not Paid Google. If any of the old reasons should apply to new leads,
   change the master's branches.
3. **The HubSpot "Test" button executes the actions for real.** Don't use it on
   real contacts.
4. **Turning a workflow off happens instantly,** with no confirmation dialog.

## Microsoft Ads tracking templates fixed (2026-11-20, Allie approved)

Account: Microsoft Advertising "Midwest Trailer…" (G10773MN), account id `189168838`.

- **Before:** the templates were copied from Google (by a Google Ads import).
  They carried `hsa_acc=1568902609` (Google's account), a hard-coded Google
  campaign ID in `hsa_cam`, `hsa_ad={creative}` (a Google-only tag) and
  `hsa_net=adwords`.
- **Changed** the account-level template plus the **13 campaigns that had their
  own template**: Master-CMO General Areas, General Areas PROMO, Areas
  BOB/BOB #2/BOB #3/CARL, CMO Conquest, CMO East Coast, CMO Sales Interest, and
  the 4 Performance Max campaigns (BOB/BRIAN/CARL/EDUARDO).
  - Now: `hsa_acc={AccountId}`, `hsa_cam={CampaignId}`, `hsa_ad={AdId}`,
    `hsa_net=bing`.
  - utm_source, utm_medium, utm_term and utm_campaign were left unchanged.
  - I re-read each one after a reload and all were correct.
- **The other 6 campaigns** have no template of their own, so they use the
  account template: APR promo, Audience Static April Promo, Audience Static
  Free Fuel, the 2 YouTube conversion tests, DemandGen-October.
- **Not checked:** ad group- and ad-level templates, which would override the
  campaign template.
  - To confirm: once Bing campaigns run again, new Bing contacts' first page
    seen URL should show `hsa_net=bing`.
- **Known leftovers:**
  - `utm_campaign` is still hard-coded and wrong on several campaigns. For
    example, all the BOB/CARL ones say "General Areas".
  - A Google Ads **"Auto Import – G10773MN"** scheduled import exists. It appears
    paused, with no import history. **If it's turned back on, it could copy the
    Google templates back over this fix.**
