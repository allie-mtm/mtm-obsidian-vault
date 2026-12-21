---
type: reference
status: done
tags: [hubspot, training, cheat-sheet]
---

# HubSpot CRM Quick Guide

One-page navigation cheat sheet for [[03 - Resources/People/MTM Capital/Patricia Field|Patricia Field]] and Lexie Mendoza (financing team). Built 2026-12-10 alongside their activity-visibility permission fix ([[02 - Areas/Business Units/Sales/HubSpot — User Activity Visibility Permissions]]).

**File:** `HubSpot CRM Quick Guide.pdf` (this folder)

## What it covers
| Section | Points to |
|---|---|
| Deals & pipelines | Search, CRM menu, saved views, filters, pipeline switcher (New Trailer / Used Trailer / Rentals), board/table toggle, New Trailer stages |
| Find financing deals | All filters → Advanced filters → Deal Tags is any of Financing (tag set from Xait Financing Quote? = Yes) |
| Inside a contact | Green A–D markers: Contact owner (rep), Activities tabs, Deals panel, quick actions |
| Getting around | CRM menu, 5 quick tips (incl. @ tagging a rep in notes/comments) |

## Rebuild
- Source: `template.html` + cropped screenshots in this folder.
- Font CSS + logo come from the mtm-brand skill (`brand_assets.py css` / `logo primary`), injected at `/*FONT*/` and `LOGO`.
- Render: headless Chrome `--print-to-pdf`, letter, no margins.
- Screenshots use contact Brian Krumm (owner Bryan Byers) and the New Trailer Sales Pipeline board. Reshoot if HubSpot's UI changes.
- Financing section screenshots: Deal Tags filter panel + a Financing-tagged deal card. Tag details: [[_Meta/Automations/hubspot-financing-deal-tag]].
- Sections separated by red dashed dividers (1px, 4px dash / 4px gap, #ED2F2A), the same pattern as the email divider (cce-dash-divider.png).
