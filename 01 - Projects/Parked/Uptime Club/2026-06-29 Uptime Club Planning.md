---
granola_id: bf87a6e2-f711-4931-9d13-0b4a62e8df6a
title: Uptime Club Planning
type: note
created: 2026-06-29T19:59:10.054Z
updated: 2026-06-30T12:24:47.701Z
attendees:
  - mjleman@mtmbuilt.com
  - steve.w@mtmbuilt.com
  - angel@mtmbuilt.com
  - drake.s@mtmbuilt.com
transcript: "[[_Granola Inbox/Transcripts/2026-06-29 Uptime Club Planning-transcript.md]]"
scrubbed_on: 2026-12-21
scrubbed_against: 2026-06-30T12:24:47.701Z
scrubbed_removed: 1
---
## Private Notes

points start at first purchase

no expiration of points

if membership lapses - points immediately expire

- accidental lapses due to payment maybe 30 day grace period

max point redemption at one time? no max amount

point conversion - 1 dollar equals 100 points

example $55k trailer = 550 points = $550 redeemable value

marketing terms  - promo excludes stock 

warranty claims should be separate app not uptime club app

email

- remove structural backing section about the first 3 years

copy ideas; 

- ad doesn't look MTM - whitelisting style
  - constrcution zone looking brand
  - DOWNTIME SUCKS
  - Here's how to beat, join the MTM Uptime Club
  - 

## Enhanced Notes

### Points Program Rules

- Points start at first purchase (including the first trailer)
- No expiration as long as membership is active
- Points expire immediately if membership lapses
	- 30-day grace period for accidental lapses (e.g., failed payment)
	- No reinstatement of points after lapse; must rejoin and restart
- No maximum on points redeemed at one time

### Points Conversion

- 1 point per dollar spent (1% return)
- 100 points = $1 redeemable value
- Example: $55k trailer = 550 points = $550 in redeemable value
- Points tracked by customer number in Acumatica
- Redemption tracked via inventory IDs tied to an expense/liability account

### Membership Structure and Pricing

- $795 to join, broken down as:
	- $300 toward general Uptime Club
	- $495 toward loaner program (per trailer registered)
- Promotion: 3 years free for build-to-order 2027 MTM trailers ordered in July
	- Stock trailer buyers and existing order pickups do not qualify for the promo; they pay $795
	- Roughly 10 stock trailers in play; ~40 pending pickups that are also ineligible for promo
- Annual membership fee ($795) deferred over 12 months in Acumatica

### Accounting Setup

- Uptime Club sits on MTM Technologies books, requiring intercompany transactions with MTM
	- Intercompany automation needs to be in place before program scales
- Three inventory IDs needed:
	- Membership revenue: hits deferred revenue, recognized monthly over 12 months
	- Points earned: generates expense and liability on spend
	- Points redeemed / 15% discount: offsets liability, posts to Uptime Club expense account
- Loaner program revenue and expenses tracked separately within Uptime Club bucket
	- Loaner expenses: trailer servicing, [[02 - Areas/Business Units/MTM Capital/Overview|MTM Capital]] rental charges, third-party rentals (e.g., Hail)
- Lingardo scenario (current): pay Hail $1,900 against their invoice; balance remains Lingardo’s responsibility; hits warranty for now

### Loaner Fleet and Program

- Loaner deposit: $500, fully refundable (vs. current $1,000 with partial refund)
	- Servicing cost absorbed by the $495/year loaner fee
- Current fleet: 5 loaners, all occupied (2 in maintenance, 3 out for sales)
- Potential fleet additions:
	- Trailers with too much invested to sell (3-4 units)
	- Trailer out back in pieces: offer $8,500 for title (seller has $1,500 service bill against $10k ask)
	- Discuss with [[03 - Resources/People/Sales/Ken Mecum|Ken]] re: used equipment inventory
- Loaner program structure still TBD: [[03 - Resources/People/Leadership/MJ Leman|MJ]] to think through whether it lives in Trailer Repair or Uptime Club
- Non-Uptime Club members using loaners: no decision yet; [[03 - Resources/People/Service/Drake Stevens|Drake]] suggests rental discount as alternative
	- Risk: loaners are a key sales close tool, especially for large rollover service jobs

### Tracker App (Internal + External)

- Built in ~24 hours by Allie, Drake, and [[03 - Resources/People/Customer Service/Angel Ward|Angel]]; test environment only, no Acumatica or HubSpot sync yet
- Internal dashboard includes:
	- Active members, revenue overview, registered trailers (included vs. additional)
	- Loaner fleet status: unit, assignee, duration out
	- Claims tab: filter by open/closed/pending
	- Rewards tracking (points earned/burned): needs Acumatica input to finalize
	- Parts vendor list, task board, lead pool
	- Feedback button: logs directly to Claude for iteration
- External portal (test): members can log in, submit claims with photos, view points history, contact Drake
- HubSpot contact links live; everything else is dummy data
- Next step: deploy to Cloudflare via Claude Code in terminal, tie to mtmuptimeclub.com domain
	- MJ to be present during deployment to guide database choice, passwords, and bot-blocking config
- Warranty claim submission should be its own separate app/process, not part of the Uptime Club app

### Marketing Creative

- Email: remove the “structural backing” section referencing the first 3 years; go straight to “7-year uptime protection warranty”
- Ad creative feedback:
	- Stacked logo treatment (MTM above, Uptime Club below, kerning justified) approved as brand standard
	- “Declare Independence from Downtime” approved as gimmicky but usable for July timing
	- Comparison chart (vs. Mac, East, etc.) approved; gutsy but intentional
	- Seal/circle treatment rejected; replace with starburst for promo callout
	- Carousel/slideshow format to handle “First 3 Years Free” as a slide transition
- Whitelisting ad concept approved:
	- Construction zone aesthetic, yellow/black, large text: “DOWNTIME SUCKS”
	- Subtext: “Here’s how to beat it. Join the MTM Uptime Club.”
	- Run from individual sales reps’ pages ([[03 - Resources/People/Sales/Eduardo Benitez|Eduardo]], [[03 - Resources/People/Sales/Carl Puetz|Carl]], [[03 - Resources/People/Sales/Bob Nason|Bob]]) to feel organic
- Promo copy must clarify: build-to-order only, 2027 MTM trailers

### Next Steps

- Publish landing page and send link to MJ (Allie)
- Update ad creatives based on feedback (Allie)
- Deploy Uptime Club app to Cloudflare (Allie)
- Prepare sales FAQ and flyer for Monday sales meeting
- Loop [[03 - Resources/People/Leadership/Brian Anderson]] into loaner program discussion (MJ)
- Get intercompany transaction automation in place ([[03 - Resources/People/Leadership/Steve Witte|Steve]])

Chat with meeting transcript: https://notes.granola.ai/t/44677002-dee6-41f5-90a6-4c87150e38e2
