---
tags: [landing-page, hubspot, parts, service, drake, meta-ads]
---
# Drake Parts & Service Quote LP (Dec 2026)

HubSpot landing page and form for Meta ads from [[Drake Stevens]]'s Parts & Service post (see [[2026-12 Dec–Jan Static Post Plan]]). Live since 2026-12-18.

## Links and IDs

| Item | Value |
|---|---|
| Live page | https://crm.mtmtrailers.com/parts-service-quote |
| Page editor | https://app.hubspot.com/pages/44009009/editor/230912140654 |
| Page contentId | 230912140654 (noindex) |
| Custom template | `custom/content-mcp/pages/parts-service-quote.html`, templateId 230912155247 |
| Template source | `parts-service-quote-lp (HubSpot template source).html` in this folder |
| Form | "Parts & Service Quote - Drake 2026", id 42504cca-fdf2-4310-9206-0c7c1d5013db |
| Phone | 773-337-8559 (CallRail "MTM Parts & Service") |
| Photos | HubSpot Files › Landing Pages › Parts and Service 2026 (Drake's 5 rebuild photos + website tire-shop photo) |

## Form

- Fields: first/last name, email, phone, State (radio → dropdown on the page), "Have you purchased from MTM Trailers in the past?" (Yes / No), "What can we help you with?" (Parts / Service / Both), "Trailer Year, Make, Model and VIN" (required), "Tell us what you need for your trailer." (required)
- If they answer **No**, five required fields appear: Company Name, Position Title, Company Phone Number, Billing Address, Shipping Address (Drake's onboarding info, added 2026-12-18 at his request)
- Consent block and reCAPTCHA copied from Carl's 4D demo form
- Notifies Drake and Allie. Does NOT set or notify the contact owner: Allie assigns manually
- Contact properties created for this form: `parts_service_request_type`, `parts_service_trailer_info`, `purchased_from_mtm_before`, `company_phone_number`, `billing_address`, `shipping_address` (Company Name = `company`, Position Title = `jobtitle`)
- Tradeoff noted to Drake: a longer first-touch form can cut submissions. Watch the submission rate once ads run

## Copy (v2, redesign 2026-12-18)

Written by ChatGPT (MTM Trailers project), used verbatim. Hero headline picked by Allie from 6 options.

### Hero
- **Headline:** Let's Get Your End Dump Back to Work
- **Subhead:** A beat-up trailer isn't necessarily a trailer you need to replace. We repair and recondition end dumps and supply parts for them, no matter whose name is on the side.
- **Buttons:** Request a Quote / Call Drake

### The rebuild (insulation kit, not a re-skin)
- **Headline:** Giving This End Dump a Fresh Start
- **Intro:** This end dump came into our Kewanee shop with holes torn through the insulated panels on both sides and the tailgate. There was enough damage to warrant replacing the insulation kit, so we stripped off the damaged panels and installed a new kit. Take a look at how it came together in our shop.
- **1 Before:** With holes this big torn through the insulated panels, we had quite a job ahead of us.
- **2 Damaged Panels Removed:** Before we could start putting anything back together, the damaged insulation kit had to come off.
- **3 New Insulation Kit Going On:** With the new insulation kit going on, this trailer is already looking a whole lot better.
- **4 Nearly Finished:** It's hard to believe this is the same trailer that came through our shop doors.

### Services
- **Headline:** You Don't Always Need a New Trailer
- **Accident & Insurance Repairs:** If you've got a damaged trailer and an insurance claim to deal with, we can help with the repair side of things. We work with a broad range of insurance companies to repair trailers damaged in accidents.
- **Repair & Reconditioning:** If your trailer is showing its age but you'd rather keep it than replace it, let's see what we can do with it. We have dedicated bays at our Kewanee plant for repairing and reconditioning any make or model of trailer and dump body.
- **Upfits & Fabrication:** Sometimes there's nothing wrong with your equipment, but you need it set up differently for the work you're hauling. We handle PTO wet kit installations, frame modifications, axle installations, body mounting and fabrication.
- **Parts for Your End Dump:** If you prefer to do your own repairs, you can count on us for parts for any make or model of end dump trailer.

### Why our shop, form, call band
- **Why:** We Don't Just Repair End Dumps, We Build Them (steel and aluminum, built at the same Kewanee plant)
- **Form heading:** Let's Talk About What Your Trailer Needs
- **Above form:** Have your trailer's year, make, model and VIN handy so we can prepare your quote without a bunch of back-and-forth calls. (ChatGPT option 1 of 3; hidden once the thank-you message shows)
- **Call band:** Not sure whether your trailer is worth repairing or what it would take to modify it? Talk it through with Drake at 773-337-8559.
- **Thank-you:** Thanks for reaching out. Drake or Steve will be in touch to discuss what you need and prepare your quote.
- **SEO title:** End Dump Trailer Parts, Repairs & Service | MTM Trailers
- **Meta description:** Parts, accident repairs, reconditioning and fabrication for any make or model of end dump trailer. Request a quote or call Drake at 773-337-8559.

## Design (v2)

- Matches mtmtrailers.com: Montserrat, red #ED2F2A, charcoal #2A2B2E, square corners on every field and button
- Layout picked by Allie in Impeccable: the rebuild leads (big-hole photo hero, before/after pair, 4-step rebuild, services, why our shop, form, red call band)
- v1 source kept as `parts-service-quote-lp-v1.html` on the Desktop LP source folder

## Checks

- State dropdown test passed on live v1 and again on live v2 (2026-12-18): state stays selected, no State error on submit
- 2026-12-18 after Drake's changes: "No" shows the 5 extra fields, "Yes" hides them; empty submit flags every required field and no State error
- No real test submission was made
- Template changes only reach the live page after a republish; allow about a minute for the cache
