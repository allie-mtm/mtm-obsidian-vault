---
type: report
status: draft
tags:
  - reporting
  - paid-social
  - meta
  - hubspot
---
# Meta Q3 YoY Audit — 2025 vs 2026 (DRAFT)

Independent Meta audit built 2026-10-27 to sit alongside Yeddah's Q3 review (her Google Doc: *MTM | Audit*, covers Sep–Oct, traffic-first). Ours covers **Q3 (Jul 1 – Sep 30)** and is built the opposite way: lead with HubSpot outcomes, use Meta traffic metrics only to explain them. Doc: [[Sources/Meta Q3 YoY Audit - 2025 vs 2026 - DRAFT 2026-10-27.docx]] (also on Desktop).

All read-only: HubSpot (loaded data) + MTM Trailers Meta ad account `752892361757485` via Ads Manager + Ads Reporting pivot. No account or HubSpot changes.

## Headline
**Meta traffic went UP, leads went DOWN.** Q3 2026 delivered more reach/clicks/landing-page views at cheaper rates, but 28% fewer HubSpot leads. The leak is click→lead conversion, not traffic. This is the layer Yeddah's traffic-first audit never reaches.

## Layer 1 — HubSpot outcomes (same age, as of Oct 23)
- Meta leads 379→272 (−28%); SQLs same-age 162→138 (−15%); SQL rate 43%→51%.
- Monthly leads/SQLs: Jul 92/42→46/20 (−50%/−52%); Aug 123/52→103/48; Sep 164/68→123/70 (rate 41%→57%).
- July (Uptime Club launch) is most of the gap.

## Layer 2 — Meta account traffic totals, Q3
Spend $19,879→$22,683 (+14%); Impressions 2,313,154→2,774,021 (+20%); Reach 522,544→640,903 (+23%); Frequency 4.43→4.33; CPM $8.59→$8.18 (−5%); Link clicks 23,470→27,592 (+18%); Link CPC $0.85→$0.82; CTR 1.01%→0.99%; LPV 19,314→22,315 (+16%); Cost/LPV ~$1.03→~$1.02.

## Layer 3 — the disconnect
- LPV→HubSpot lead ~2.0%→~1.2% (−38%, directional — different denominators).
- Cost per HubSpot lead $52→$83 (+59%); cost per SQL (same age) $123→$164 (+33%). Same pattern as Google.

## Region (Meta-estimated, Q3 spend / link CPC)
Budget moved **off the East Coast into Texas + Midwest.**
- Grew: Texas $2,126→$3,258 (+53%), Illinois $2,071→$2,491 (+20%), Ohio $1,025→$1,443 (+41%), Michigan→$1,360, Indiana $479→$795, Mississippi $576→$934, Missouri/Oklahoma/Louisiana scaled up.
- **North Carolina cut nearly in half: $1,237→$664 (−46%)**, no CPC improvement — the one big established market pulled back (echoes Yeddah's NC flag).
- Dropped out of top tier: South Carolina ($871), Pennsylvania ($892), Massachusetts ($691), Connecticut ($454) — East Coast de-funding, consistent with 10/22-call East Coast/WV/DC trims.
- CPC rose in the big Midwest markets (IL $0.59→$0.76, TX +$0.10, OH) even though blended account CPC fell — the "cheaper" headline hides cost pressure where the budget actually is.

## "Inventory inquiries" (Yeddah's 57→26)
It's a **Meta pixel conversion**, not HubSpot. And it disagrees with reality: Meta-attributed Sep inquiries fell 57→26 (−54%) while HubSpot Sep Meta SQLs held 68→70. Steer by HubSpot, not Meta's attributed conversions.

## What it points to
Fix click→lead (landing page, offer, shorter form) not traffic; don't read +16% LPVs as health; protect the SQL-rate win; re-check NC + East Coast trims against sales coverage.

**Note:** build used system python-docx (scratchpad `dv` venv's copy was corrupted). Related: [[lead-yoy-analysis-for-mj]] memory, [[2026-10-23 Lead & SQL YoY — Summary for MJ (DRAFT)]].
