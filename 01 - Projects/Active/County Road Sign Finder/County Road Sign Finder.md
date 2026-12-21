---
type: project
created: 2026-10-16
tags: [billboards, ooh, signage, marketing, data-centers, quarries]
---

# County Road Sign Finder

**Map + spot list:** https://claude.ai/artifact/XofJbBQXLVrKXJ69rQUqyf (private Claude artifact)
**Source code & data:** `~/billboard-finder/` (re-runnable)

## Why
Interstate billboards pay for too many people outside MTM's market. Instead, MTM wants signs **on the county/state roads dump trucks actually use** near quarries, asphalt plants, ready-mix plants, data centers and long-term earthwork jobs, **to reach NEW customers in new regions** (no HubSpot customer data used). Spot types: existing small/independent boards, frontage to lease for our own sign, spots to park a branded trailer, businesses on the route (truck stops, diners, fuel).

## Scope (Oct 2026 run)
22 states: TX, LA, MS, AR, AL, GA, TN, NC, SC, KY, VA, PA, MD, DE, MA, CT, RI, NH, VT, ME, WI, OH. Top 5 zones per state = **110 zones, 540 sign spots**.

## How it works
1. **Sites:** MSHA active surface aggregate mines; EPA ECHO air + water permits (asphalt SIC 2951, ready-mix SIC 3273); 443 data center + big earthwork projects researched from news and public trackers (Compute Atlas, dcmap.us, DOT releases).
2. **Zones:** clusters of sites within about 5 mi, scored by site weight (quarry size by employees, project size), with big-metro cores down-weighted (Census urban areas) so rural/suburban county roads win.
3. **Spots:** truck routes modeled on OpenStreetMap roads (OSRM) from quarries to nearby plants/jobs and out of the zone. Points where several routes overlap on a **non-interstate** road become spots.
4. **Per spot:** frontage landowners from free statewide parcel services (TX, AR, MS, TN, NC, WI, OH, MA, CT, VT, and DE Kent + New Castle counties), plus businesses within 800 m and OSM-mapped billboards within 1.5 km. Each spot has Street View and Google Maps links.

## Results
- 202 spots have landowner names; 189 have businesses on the route; 35 have mapped billboards nearby.
- Other states link to the county parcel viewer instead.

## Limits
- Routes are modeled, not observed truck counts. Check Street View before calling anyone.
- OSM billboard coverage is sparse, so small independent boards are usually only visible in Street View.
- Project lists aren't complete. Research agents hit search limits; gaps are noted in the project JSON files.
- Wisconsin is thin on plants: EPA has few WI asphalt/ready-mix records.
- Statewide OpenStreetMap quarry/plant pull was skipped (too slow, mostly duplicate).

## Open
- Google Sheet version: an empty sheet "County Road Sign Spots — 22 States (Oct 2026)" was created in My Drive. Filling it was blocked by permissions; the CSV is at `~/billboard-finder/out/sign_spots.csv`.
- Next round options: more zones per state, other states (FL, NY, NJ, WV), manual Street View pass on top spots.
