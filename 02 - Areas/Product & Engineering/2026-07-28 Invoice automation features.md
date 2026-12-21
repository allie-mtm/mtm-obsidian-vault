---
granola_id: 8daadd9c-c4bc-43ca-b9d3-3bcf0a447f57
title: Invoice automation features
type: note
created: 2026-07-28T21:23:21.768Z
updated: 2026-07-29T03:41:28.467Z
attendees: []
transcript: "[[_Granola Inbox/Transcripts/2026-07-28 Invoice automation features-transcript.md]]"
scrubbed_on: 2026-07-29
scrubbed_against: 2026-07-29T03:41:28.467Z
scrubbed_removed: 3
---
### i11 Fleet App Demo

- Platform built on micro-API architecture, fully integrable with external workflows (QuickBooks, ELDs, etc.)
- Invoice generation: one-click, pre-populated, customizable per client (e.g., El Paso requires one invoice per truck per week)
- Work order creation feeds driver mobile app; drivers see dispatch in the morning
- Multiple personas: admin, driver mobile app, end-client portal, carrier/sub-fleet view
- GPS tracking every 50 meters (configurable), integrates with ELD devices for fleet-level data
- Broadcast feature: AI agent converts incoming work order (email or text) into a broadcast to tiered drivers in ~30 seconds
	- Tier 1/2/3 rating system based on reliability; 80% of dispatch handled automatically
	- Human-in-the-loop retained for final confirmation given market volatility

### El Paso Operations Context

- Dispatch model differs from San Antonio: multiple jobs per day, routes change constantly
- Rates not known upfront; payment reconciled after the fact against tonnage
	- System retrospects payment data back to verify load-level rates (e.g., $7/ton)
- Running 36 trucks; invoicing complexity drove the custom one-invoice-per-truck requirement
- Old-school client relationships require flexibility: compliance and rate structures vary widely

### MTM App Vision

- Goal: embed MTM into customers’ daily operations, like CAT for equipment buyers
- Proposed MVP scope (agreed): rewards + warranty/service + parts ordering
	- Must be MMP (minimal marketable product), not just MVP: enough features to drive downloads
- Rewards: earn points on purchases, redeem on parts/service; integrates with Acumatica ERP via API
- Warranty: customer submits claim in-app, tracks status, MTM manages full process including loaner trailers
	- MTM owns the whole warranty process end-to-end, 7-year warranty, best in market
- Parts: self-service ordering, ideally with AI photo-to-part identification
	- Gap: no parts manual exists; engineering BOMs exist but aren’t structured for replacement lookup
	- Phase 1 workaround: photo submission routed to engineering team, human approves, data collected to train AI model over time

### Telematics and Trailer Safety

- Tire pressure monitoring flagged as high-value, low-cost opportunity
	- DOT out-of-service risk if even 20 PSI low; drivers currently check by kicking tires
	- TPMS kits (valve-stem sensors) available for ~$100-600/set; cheap vs. cost of downtime
	- MTM could offer TPMS as a trailer option and expose sensor data via API into the app
- Tip/level alert discussed for frameless and aluminum scrap trailers
	- Relevant for air-ride suspension trailers where front axle lifts during dump
	- Quarter-frame and full-frame trailers: less of an issue
- Samsara already used on tractors for fuel, check engine, location

### Data Center JV Concept

- Idea: joint venture to mobilize trucks, trailers, and drivers to follow data center construction
	- MTM provides trailers, i11 Fleet provides logistics/ops, Jesus provides operations expertise
	- Need: capital partner to fund ~$10M in equipment
- Driver recruitment channels identified: Facebook, Instagram, TikTok, LinkedIn
	- More drivers available in Dallas/Texas area than trucks; owner operators actively seeking work
- Counter-strategy raised: target plants and materials companies adjacent to data centers
	- Data center boom is pulling trucks away from plants; plants now willing to negotiate guarantees
	- Texas Materials example: now offering guarantees in San Antonio for first time
	- Plant relationships (e.g., Zach at Texas Materials) are long-term, stable vs. project-based boom/bust

### Driver Adoption and Dispatch Challenges

- Fixed-salary employed drivers less motivated to self-dispatch vs. owner operators seeking work
- Two-way radios still used because drivers claim not to see phone notifications
- Suggested solution: tablet mounted in cab, integrated with dispatch app, with audio/visual alerts
- New drivers more phone-native; adoption easier when onboarded with app as standard from day one
- Dispatchers also reactive by nature; organizational change required alongside the software

### White-Label / MTM Customer Fit

- i11 Fleet as-is fits ~2 dozen MTM customers (larger operators)
- Independent owner operators (1-5 trucks) would expand addressable base to hundreds or thousands
	- Would require a separate, lighter-weight product iteration
- MTM builds ~600 trailers/year, up from 200 four years ago; targeting ~1,000 in coming years
- Strategic planning cycle: decisions for 2027 roadmap need to be made in Q4 2026

### Vibe Coding and Managed Services Philosophy

- “Vibe-to-live” concept: companies prototype fast with AI coding tools, then need help making it production-ready (secure, scalable, maintainable)
- i11 Fleet team: uses AI tools with strict guardrails; junior devs must follow framework rules before code is accepted
- Shared view: AI tools don’t replace headcount, they enable scale
	- Example: managed services lets one person run 500 trucks instead of 50

### Next Steps

- **Define MTM app roadmap for 2027 planning cycle** Prioritize rewards, warranty, and parts ordering as the initial feature set; decisions needed in Q4 2026.
- **Scope parts ordering Phase 1 with human-in-the-loop workflow** Customer submits photo, engineering team responds manually; use interactions to build training data for future AI identification.
- **Explore TPMS kit as MTM trailer option** Identify a vendor with an API that can feed tire pressure data into the customer app.
- **Develop JV structure for data center mobilization play** Identify a capital partner; align on truck/trailer purchasing plan and driver recruitment strategy.
