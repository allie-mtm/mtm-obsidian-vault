---
type: audit
status: open
tags: [meta, paid-social, promo, christmas-2026]
---

# Meta Audit — Christmas Promo (2026-12-07)

Full audit doc: https://claude.ai/artifact/9YsELg26fDrLy9XJtKwFPf
Read-only audit. No campaign edits; the 8 pending drafts were left untouched.

## Key findings (Dec 1–7, 2026)
- Christmas promo: 58% of Meta spend ($1,233), $21.50 CPM (about 3× the rest of the account), 2 Meta inquiries, 0 HubSpot leads.
- Financial Special Ad Category = no interests, lookalikes or age/gender limits. The Leasing promo has the same structure with no category: $3.68–5.17 CPM, 5 HubSpot forms (3 qualified).
- Christmas REM: 57% of promo spend, about 45K people, 3.8 frequency. It overlaps Leasing REM and MOF Stacked.
- Bob – NE – East Coast and KB Bacz – Bob's Locations have identical targeting (Meta recommends combining them).
- Tracking gaps: Facebook calls no longer create HubSpot contacts (0 vs 6 last year); the promo landing page may be dropping utm_campaign; CAPI is not connected.
- Radius exclusions (Alliance/Randolph OH) are no longer supported and must be removed at the next edit.
- Last year's promo: 2 inquiries on $2,932 over Nov 15–Jan 15.

## Open decisions (Allie + media buyer)
Fix tracking first, confirm the SAC requirement (Christmas and Leasing), trim Christmas REM, merge the duplicate ad sets, and review the 8 drafts. Details are in the doc.

## Tracking deep dive (added 2026-12-07) — corrects "0 HubSpot leads"
- Christmas ads carry the Leasing URL tags (utm_campaign "Meta | Promo | Leasing | July 26", utm_id 120250385965280776). The real Christmas campaign = hsa_cam 120252847105080776. HubSpot credits Christmas leads to Leasing.
- Corrected Dec 1–7: Christmas Meta ads = 4 quote forms (3 Connected | Qualified) + 1 subscribe, about $308 per form. Real Leasing ads = 3 forms (2 qualified), about $72 per form.
- Meta "Inventory Inquiry" custom conversion (2458363094369296) = URL contains "thank-you-for-trailer-inquiry" only. The promo page uses the Get a Quote form, which goes to /thank-you-for-get-a-quote/ and is not a Meta conversion anywhere. The pixel (via GTM-WV4SJ6R) sends PageView only; the Christmas GTM tags go to GA4 only.
- The promo page is cached (Cache Enabler), and the cached form action contains an old visitor's ad URL + fbclid. That's a Cultivate fix.
- Fix ideas: get-a-quote custom conversion + switch the optimization event, fix ad URL params ({{campaign.id}}), correct December reporting by hsa_cam, add a GTM Lead event + CAPI.
