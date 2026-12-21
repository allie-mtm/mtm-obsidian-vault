---
granola_id: not_Q3uW8WOwKp6vCZ
title: Point of Rental demo — HubSpot integration and website catalog sync
type: note
created: 2026-08-11T20:15:52.541Z
updated: 2026-08-12T12:17:39.436Z
attendees:
  - Allie Mikenas
web_url: https://notes.granola.ai/d/87e08264-c371-4b8d-a681-c2121dc23203
transcript: "[[_Granola Inbox/Transcripts/2026-08-11 Point of Rental demo — HubSpot integration and website catalog sync-transcript.md]]"
scrubbed_on: 2026-08-13
scrubbed_against: 2026-08-12T12:17:39.436Z
scrubbed_removed: 1
---
# Point of Rental Storefront and Website Integration

- “Get a Quote” button cannot link directly to MTM’s rental inventory page; it redirects to the Point of Rental storefront
  - The workaround: embed the Point of Rental storefront catalog within the MTM website (via WordPress plugin), replacing the manually updated WordPress inventory page
  - Point of Rental storefront would mirror MTM’s look, feel, color scheme, and photos
  - Updating inventory in Point of Rental would auto-reflect on the embedded storefront; no dual management needed
- MJ (CEO/owner) will need to approve the website change, as it effectively replaces the rental landing page
  - Team agreed a visual walkthrough is needed before any decisions are made

# HubSpot Integration: Key Concern

- Point of Rental does NOT have a native, out-of-the-box HubSpot integration
  - Live syncing would require a third-party API integration (built or purchased)
  - Without that: manual export from Point of Rental, manual import into HubSpot
  - Automated reports can be scheduled and sent, but still require manual upload into HubSpot
- HubSpot must remain the primary CRM, not be replaced by Point of Rental
  - Christine and Ken initially thought Point of Rental’s deal stages could replace HubSpot updates; this is a misconception to address
  - HubSpot is the central source for customer data used in marketing lists and paid media
  - Siloing customer data across Acumatica, HubSpot, and Point of Rental would be counterproductive
- Allie to research HubSpot integration options further; Michael and Irfan to align on export/import workflow offline

# System Capabilities Covered

- Customer area: balance tracking, statements, account tags, special rates, credit limits, deposit settings, cards on file
- Inventory area: pricing tiers (hourly, daily, etc.), serialized stock visibility, driver’s license and insurance requirements, web store toggle
- Scheduled maintenance: configurable by mileage, time on rent, or number of rentals; can be billable or non-billable
- Missed rentals tracking: logs lost revenue with reason codes (overbooked, broken, not owned)
- Sales funnel report: tracks quotes to reservations to orders (e.g., 47 quotes, 30 converted to orders)
- ROI and utilization reports: factor in purchase cost, maintenance expense, and revenue per item
- Reports can be scheduled and auto-sent to internal or external recipients

# External Partners and User Access

- Outside service partners (e.g., for return inspections, photo uploads) need system logins to create service tickets
- Concurrent user model: 3 paid seats = only 3 users logged in simultaneously (regardless of total login count)
  - 3 users at \~$500/month discussed as the baseline
- Partners can be restricted to maintenance-only view; no financial access

# Pricing and Next Steps

- Essentials plan: $825 startup + training; \~$500/month for 3 users; 2-4 week implementation
- Elite plan: $8,000-$10,000 upfront (closer to $5,000-$7,000 if upgrading from Essentials); \~$1,200-$1,300/month; 90-day implementation
  - Not being pushed toward Elite; path exists if needed
- Accounting: general ledger export (CSV/Excel) compatible with EBS; schedulable daily upload
- No functional gaps identified; customization within Essentials is limited (minor options only)
- Follow-up call scheduled: Friday, August 14th at 11AM Central, 1 hour
  - MJ (CEO) to be included: [mjleemon@mtmbuilt.com](mailto:mjleemon@mtmbuilt.com)

# Next Steps

- **Research HubSpot integration options for Point of Rental**

  Determine whether a third-party connector exists or if manual export/import is the only path.
- **Share HubSpot workflow details with Michael and Irfan**

  Email a high-level overview of when and how data is entered into HubSpot (discovery, pipeline stages, post-sale) so they can set accurate expectations on the export/import process.
- **Invite MJ to the follow-up website walkthrough (Michael)**

  Friday, 14th August at 11AM Central; MJ's email is mjleemon@mtmbuilt.com. Focus: how the embedded Point of Rental storefront will look and function on the MTM website.

---

Chat with meeting transcript: [https://notes.granola.ai/t/e420b376-fc9b-411a-ad23-4c34fb6762de](https://notes.granola.ai/t/e420b376-fc9b-411a-ad23-4c34fb6762de)
