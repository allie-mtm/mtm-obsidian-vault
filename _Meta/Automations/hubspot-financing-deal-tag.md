---
type: reference
status: active
tags: [automations, hubspot, sales-pipeline, mtm-capital, xait]
created: 2026-12-10
---

# hubspot-financing-deal-tag — "Financing" deal tag from Xait

**Purpose:** Lets the MTM Capital team spot deals where the rep marked financing on the quote. Phase 1 is the tag only; a workflow may follow as MTM Capital gets more integrated with HubSpot.

## How it works

| Piece | Detail |
|---|---|
| Source | Xait CPQ → HubSpot integration "XaitCPQ for MTM" |
| Property | `financing_quote` — label "Financing Quote?" (Yes/No) |
| Live since | 2026-08-31 (Daniel's Wrike task "Xait Field Sync to Hubspot: Financing = TRUE") |
| Xait behavior | Writes No on quote create; flips to Yes if rep marks financing |
| Pipelines fed | New Trailer Sales Pipeline only (Xait doesn't cover 4D, Used, Rentals, Service, Parts) |
| Tag name | Financing |
| Tag color | Aqua `#CDF8F5` |
| Tag rule | Financing Quote? is equal to True |
| Pipeline assignment | All pipelines |
| Scope | All matching deals, open and closed (323 at creation) |
| Created | 2026-12-10 |

Rule-based tag: HubSpot adds it when the flag is Yes and removes it if the flag goes back to No. No workflow involved.

## Where to edit

Settings → Objects → Deals → Pipelines tab → Deal Tags → Financing → Edit.

## Notes

- Uneven Yes rates by rep are expected: many deals use outside lenders or third-party leases, not MTM Capital.
- Deal tag slots: 12 of 50 used after this tag.
