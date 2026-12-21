# Polk + HubSpot 2yr Blended Ad List (2026-12-11)

**Ask:** one CSV combining every Polk list with emails + all HubSpot contacts created in the last 2 years. Columns: Email, Phone, First Name, Last Name, Country, Zip. Sent to Merve + Yeddah in Marketing - Paid Media chat.

## Sources
| Source | Rows | Notes |
|---|---|---|
| Polk `MTM_Trailer_Dump_2021_2022.xlsx` | 1,266 | Drive › Polk Emails |
| Polk `MTM_Trailer_Dump_2022_2023 Emails.xlsx` | 1,265 | "1 Updated…" copy = same list, no zips (skipped) |
| HubSpot segment **All Contacts - Created Last 2 Years** (list 1466) | 7,416 | Active; createdate last 730 days; excludes 4D imports 11/4/25 + 12/1/25 |

All other Polk files (Polk Leads 2025, 2025 Only, Dashboard, monthly reports) have no emails.

## Rules applied
- Dropped dealers (list 890 "Dealers - All"): 175 HubSpot + 16 Polk
- Dropped CallRail `@call.com` placeholder emails (2,178) and internal @mtmbuilt.com (11)
- Deduped by email; HubSpot values win, Polk fills gaps
- Every row must have all 6 fields
- Country: derived from zip format (HubSpot country field is effectively empty)
- Zip enrichment: missing zips filled from phone area code (2,300 rows) = most common zip for that area code across ~38k Polk registrations + HubSpot, each phone counted once, min 3 phones; 7 area codes hand-corrected (201, 360, 661, 763, 818, 909, 954)

## Result
| Metric | Count |
|---|---|
| Final rows | 5,259 |
| HubSpot only | 4,007 |
| Polk only | 1,247 |
| Both | 5 |
| Dropped for missing info | 1,619 |

- File: Desktop `Polk + HubSpot 2yr Blended List (2026-12-11).csv`
- Segment: https://app.hubspot.com/contacts/44009009/objectLists/1466
