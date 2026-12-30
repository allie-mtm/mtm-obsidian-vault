---
type: project
status: waiting on Allie
created: 2026-12-23
outcome: 2026 marketing results for MJ, centered on cost per SQL and sales by lead source
deadline: 2027-01-08
area: Leadership & Strategy
tags: [project-brief, reporting, year-end]
---

# 01 - Year-End Marketing Review

## Goal
Show MJ what 2026 marketing spend produced and what to change in 2027.

**Decisions it supports:** 2027 budget by channel, and the plan to grow SQLs at the same or lower cost per SQL.

**Due:** first or second week of January. Build it now with data to date, then refresh after December 31.

## Questions to answer
1. What did each lead source cost per lead and per SQL in 2026, by quarter?
2. How many sales did each rep close, by lead source?
3. How do 2026 leads, SQLs and spend compare with 2025?
4. Which channels should get more, less or no money in 2027?
5. Stretch: close ratio by lead source and by rep
6. What did we learn from the year's campaigns and promos?

## What we know
- MJ's 2027 sales growth goal is 30%.
- Q3 2026 vs. Q3 2025: contacts down 21%, SQLs up 6% when compared at the same age.
- Google Performance Max grew from 8% to 25% of Google spend in that comparison, with almost no conversions.
- An SQL is a contact whose Lead Status is **Connected | Qualified**: sales reached them and they could buy at some point. Low credit or a financing denial does not disqualify them.

## Sources

| Need | Source |
|---|---|
| Ad spend and platform results | https://mtmpaidmedia.com/app; `02 - Areas/Paid Media/Paid Media Tracker — Build Debrief.md` |
| Leads and SQLs | HubSpot portal 44009009, `query_crm_data` only |
| Closed sales and revenue | Sales Performance sheet `1SU21MplVlyjcyVQPKwZWTn31hwSD8-PO6IFHkVSferU` (column W = new customer) |
| Prior comparisons | `01 - Projects/Active/Website GA4 & CRO/`: the four October 2026 YoY and Q3 notes |
| Bing leads filed under the wrong source | `~/Desktop/Reports & Lists/HubSpot Bing Attribution Audit 2026-11-19.csv` |
| 2027 goals | `02 - Areas/Leadership & Strategy/Strategic Planning/2027/2026-09-22 MJ Strategic Planning Initiatives (Verbatim + Suggestions).md` |

## How to run it
1. Read the October YoY notes and reuse their method and exclusions.
2. Pull spend by channel and month. If a month looks low, check whether the tracker's sync ran before calling it a drop.
3. Pull leads and SQLs by source and month. Compare 2025 and 2026 contacts at the same age, because recent leads have had less time to qualify.
4. Exclude only the 4D import contacts created 2025-11-04 (3,653) and 2025-12-01 (990). Leave other imports in.
5. Match closed sales to HubSpot contacts to get the lead source. Report the match rate, and show unmatched sales as their own row.
6. Write the draft, marking every December figure as partial.

## Deliverable
- **Draft report:** `02 - Areas/Reporting/`, dated
- **Order:** a one-page summary MJ can read in two minutes, then the tables
- **MJ summary style:** facts and highlights only; no "I pulled" or "we looked at"
- **Refresh list:** exact pulls to rerun after December 31

### Artifact
Follow the artifact rules in `00 - Start Here.md`.
- **Top of the page:** 2026 by lead source: spend, SQLs, cost per SQL and sales
- **Each item that opens:** one lead source or campaign
- **Filters:** source, quarter, 2027 suggestion (more, same, less)
- **Note:** Mark December as partial until the January refresh. If rep results are being kept separate, leave them off the page.

## Limits
- **Never edit the Sales Performance sheet.** No typing, sorting, filtering, formatting or comments. Read it, or use the copies in Allie's Drive folder "Sales Performance Downloads".
- Revenue never comes from HubSpot closed-won.
- Don't change anything in HubSpot or the ad accounts.
- Present rep results as numbers, without judging the rep.

## Ask Allie (phone)
1. Should rep-by-rep results go in MJ's version? **A)** Yes **B)** Separate page for you first. *Default: B*
2. Include 4D and rentals, or new trailers only? **A)** New trailers, with 4D and rentals as short sections **B)** All equal weight. *Default: A*
3. Any spend outside the tracker to add (trade shows, print, swag, agencies)? *Default: list it as missing*

## Done when
- Cost per SQL by source and sales per rep by source are both complete, with match rates shown
- 2027 recommendations each point to a number in the report
- The January refresh list is written

## Result
**Where it stands (December 29, 2026):** report and private page are finished with data to date. The January refresh is left.

- Report for MJ: [[2026-12-28 Year-End Marketing Review 2026 (DRAFT)]]
- Rep results, separate for Allie: [[2026-12-28 Sales by Rep and Lead Source 2026 (Allie only)]]
- Private page: https://claude.ai/artifact/45BmPrbuBCt6DCp89YJdcn
- Page file for the January update: `02 - Areas/Reporting/Artifacts/2026 marketing results.html`

### Decided by Allie (December 29)
- Rep results stay out of MJ's version
- All Tracey Road trailers count as Meta
- Ad spend only: no trade shows, print, swag or agencies
- Bing, TikTok and LinkedIn had tracking issues, so their 2026 results are not a fair read. The report now shows 18 more SQLs that clicked Bing or TikTok ads, and the 2027 suggestion for all three is "can't tell yet"

### Needed from Allie
- OK on the 2027 suggestions, mainly Google Search as the one channel that gets more

### Next steps
1. Refresh after December 31 from the list in the report
2. Update the same page, so the link stays the same
