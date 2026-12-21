# weights-and-specs
Built 2026-10-22 from: `03 - Resources/Products/Specs & Weights/Weight Reference.md`; `03 - Resources/Products/Specs & Weights/MTM Geo Spec Cheat Sheet.md`; `03 - Resources/Products/2026-06-03 Cubic Yards Calculator — round bottom _ elliptical update.md` (+ its transcript `_Granola Inbox/Transcripts/2026-06-03 …-transcript.md`); `03 - Resources/Products/2026-06-15 Review Current Specs and Roadmap.md`; `03 - Resources/Products/Aluminum/2026-05-11 Aluminum tub installation plan.md`; `03 - Resources/Products/Aluminum/MTM Aluminum Pipeline Report.pdf` (no spec figures; pipeline stats only); `03 - Resources/Products/Steel/2026-05-28 Full Frame (Short) Spec Sheet Review.md` (+ its transcript); vault grep hits in `_Granola Inbox/_Review/2026-09-21`, `2026-10-05`, `2026-07-13`, `2026-07-20` roadmap/review notes, `Sales Weekly 2026-08-31`, `2026-10-05`, `Copy Library/Meta/Social Copy.md`, `Copy Library/Email Copy/Email Copy.md`, `Copy Library/Voice of Customer — Call Transcript Mining.md`, `Copy Library/Articles/2026-06-04 Hansen…`, `02 - Areas/Business Units/4D/2026-04-10 4D Website Updates.md`, `_Granola Archive/Corrections Log.md`, `P1 Topic Proposal/P1 Evidence Pack.md`. **Live mtmtrailers.com product pages: NOT read — every fetch (WebFetch and curl, www and non-www, sitemaps included) returned Cloudflare HTTP 403 on 2026-10-22.** Site figures below come from the 2026-10-02 pull recorded in the Geo Spec Cheat Sheet and the 2026-10-21 captures in the P1 Evidence Pack.

## How MTM weights are derived (read before using any number)
- Published/marketing base weights are NOT scale weights; they come from the Acumatica BOM weight screen: "you put in the model number of the trailer, and it gives you a weight. But it doesn't give you a weight for a fully configured trailer" — a configured weight requires picking options from a sales order BOM snapshot or the downloaded weight spreadsheet. [src: 2026-05-28 FF Short transcript L18 ("We take the acupunctica bond… weight screen… download") | 2026-05-28]
- Weights used to be taken "from our 3D model"; now from Acumatica BOMs. [src: 2026-05-28 FF Short transcript L18 | 2026-05-28]
- Spec-sheet base weights are the lightest "standard" configuration, dictated by MJ: full frames assumed 24.5 tires, quarter frames 22.5 tires, rear-mill (lightest) fenders, 1/4" floor + 3/16" sides, non-HD, steel tailgate; "our base weights that we're putting out on the marketing sheets are like the lightest trailer weight." Not absolutely lightest (22.5 tires on a full frame would be lighter). [src: 2026-05-28 FF Short transcript L18 | 2026-05-28]
- Option combinations ≈ 256,000; each weight run takes ~15 minutes. [src: 2026-05-28 FF Short transcript L18 | 2026-05-28]
- Published short-full-frame weights had discrepancies vs engineering data ("some differentials between models appear backwards (700 vs 400 pound variations)"); some numbers were "pencil whipped" so slope-back vs straight-back deltas matched; Jim owed finalized corrections. [src: Steel/2026-05-28 Full Frame (Short) Spec Sheet Review.md L32-34, L56; transcript L18 | 2026-05-28]
- Expected rule: slope-back vs square-back weight delta "should be the same for every one of these… whether it's a 26, 28 or 30. Unless it's tall." [src: 2026-05-28 FF Short transcript L18 | 2026-05-28]
- Weight Reference.md's own provenance line: "Source: MTM internal spec sheet"; measured-vs-calculated not stated anywhere in the file. [src: Weight Reference.md L3 | undated]

## Aluminum end dump — Electric Lift (EL) weights (internal sheet)
- 26ft FF EL AR Tandem 13,700 lbs [src: Weight Reference.md L9 | undated]
- 26ft FF EL AR Triple 15,600 lbs [src: Weight Reference.md L10 | undated]
- 26ft EL SP 50K 13,750 lbs [src: Weight Reference.md L11 | undated]
- 26ft EL SP 70K 14,300 lbs [src: Weight Reference.md L12 | undated]
- 28ft EL FF AR SL Tandem 14,460 lbs [src: Weight Reference.md L13 | undated]
- 28ft EL AR SL Triple 16,300 lbs [src: Weight Reference.md L14 | undated]
- 28ft FF EL SP 50K 14,700 lbs [src: Weight Reference.md L15 | undated]
- 28ft FF EL SP 70K 15,350 lbs [src: Weight Reference.md L16 | undated]
- Engineering check in meeting: "28 foot triple… 16 3. That was right" and 26' triple air ride "15, 6 20… that's right" (matches 16,300 / ~15,600 above; speaker says "15,620" vs sheet's 15,600). [src: 2026-05-28 FF Short transcript L18 | 2026-05-28]
- Abbreviations are not defined in the file (FF, EL, AR, SP, SL, 50K/70K). [NEEDS SME: what do AR/SP/SL/50K/70K denote — Jim or Nick]

## Aluminum full frame vs steel full frame (frame weight difference table)
- 28': AL FF 3,680.92 / Steel FF 4,875.63 / savings ~1,195 lbs [src: Weight Reference.md L22 | undated]
- 30': AL FF 3,995.71 / Steel FF 5,037.12 / ~1,040 lbs [src: Weight Reference.md L23 | undated]
- 32': AL FF 4,130.62 / Steel FF 5,378.19 / ~1,248 lbs [src: Weight Reference.md L24 | undated]
- 34': AL FF 4,205.35 / Steel FF 5,497.08 / ~1,292 lbs [src: Weight Reference.md L25 | undated]
- 36': AL FF 4,304.38 / Steel FF 5,716.13 / ~1,412 lbs [src: Weight Reference.md L26 | undated]
- Two-decimal values read as calculated (BOM), not scale; whether rows are frame-only or complete trailer is not stated in the file. [src: Weight Reference.md L20-26 | undated] [NEEDS SME: frame-only vs complete-trailer — Jim]

## Notable configs (internal sheet)
- 24' Aluminum Frameless 8,600 lbs [src: Weight Reference.md L32 | undated]
- 28' Aluminum Full Frame 10,750 lbs [src: Weight Reference.md L33 | undated]
- 32' AL FF Triaxle (96x66 CG SB) 15,620 lbs [src: Weight Reference.md L34 | undated]
- 32' AL FF Quad Axle (96x66 CG SB) 15,620 lbs (identical to triaxle row as written) [src: Weight Reference.md L35 | undated]
- 30' AL FF Triple (90x60 SG SB, no liner) ~14,150 lbs [src: Weight Reference.md L36 | undated]
- 36' AL FL with liner 11,500 lbs ±3% [src: Weight Reference.md L37 | undated]
- 34' AL FF w/ liner + tarp 17,420 lbs [src: Weight Reference.md L38 | undated]
- 36' AL 96x60 FL AR SG SB (no tarp) ~11,625 lbs [src: Weight Reference.md L39 | undated]
- Tarp weight estimated 200–300 lbs (per Granite State) [src: Weight Reference.md L44 | undated]
- 39' is the correct spec term for the aluminum long frameless (not 40'), reflecting actual tub/bed length [src: Weight Reference.md L42-43 | undated]

## Other weight figures on record
- Texas Asphalt Spec (full frame tri-axle, hybrid aluminum full frame, 48" RB sidewalls): "Lightweight (12,500 lbs)", pulls "25T of asphalt" — ad copy, derivation not stated [src: Copy Library/Meta/Social Copy.md L257-258 | undated]
- Brian's two quarter-frame "ribby" trailers "weigh 10,400" (customer context; 23' aluminum full frame floated as replacement, existence of that model unconfirmed in meeting) [src: _Granola Archive/Corrections Log.md L210 | 2026-06-08 meeting]
- Buyer anecdote: expected ~10,000 lb, trailer was 14,350 lb (config not stated) [src: Copy Library/Voice of Customer — Call Transcript Mining.md L47 | undated]
- Tri-axle quarter frame (proposed, 26/28/30 ft): weight savings vs full-frame triaxle ~2,000 lbs [src: _Review/2026-10-05 Sales and Production Roadmap Review.md L49, L56 | 2026-10-05]
- Ridewell tandem 6K "cheater axle" (3K per axle): weight saving vs a 13,200 lb axle ~300 lbs [src: Sales Weekly 2026-08-31 L56, L61 | 2026-08-31]
- 13-2 axle vs primary-with-lift-kit: weight savings "now estimated at 230 lbs (previously quoted as 130)" [src: _Review/2026-07-13 Review Current Specs and Roadmap.md L38 | 2026-07-13]
- Sims (Super Scrapper) Gen 2: removes C-channel, cuts walls 4", lowers saddles 1.5", 10x3 top tube replaces 12x3, "Cuts ~1,600 lbs" [src: _Review/2026-09-21 Review Current Specs and Roadmap.md L24-28 | 2026-09-21]; Sims target weight 13,000–13,600 lbs, "13.3 cited as a working figure, but doesn't account for running weight" [src: _Review/2026-07-20 Review Sims potential order.md L21-22 | 2026-07-20]
- Current VIN-tag practice: 80,000 lbs gross combination weight rating; competitors (Mac, East) stamp higher; under research by Jim [src: _Review/2026-10-05 Sales and Production Roadmap Review.md L63-67 | 2026-10-05]
- Hansen 40' aluminum full-frame scrap build: spread axle "up to 20,000 pounds per axle" [src: Copy Library/Articles/2026-06-04 Hansen — Aluminum Full-Frame Scrap Trailer.md L56 | 2026-06-04]

## Dimensions, gauges, tub widths, axles
- Steel short full frame spec sheet: standard tub width 96", inside width 90" [src: 2026-05-28 FF Short transcript L18 ("this is standard. 96… inside width is 90") | 2026-05-28]
- Steel standard floor cross-member spacing 16" (ladder-style floor; change to lighter floor without cross members ~50% likely at the time) [src: 2026-05-28 FF Short transcript L18 | 2026-05-28]
- Steel base spec gauges: 1/4" floor, 3/16" sides [src: 2026-05-28 FF Short transcript L18 | 2026-05-28]
- Steel short FF cylinder called out as 85213 (Hyva brand; "custom hoist" being sprinkled in) [src: 2026-05-28 FF Short transcript L18 | 2026-05-28]
- 24' Aluminum Frameless (S314): 1/4" floor, 3/16" sidewalls, 60" sidewalls, flat floor, tandem air ride, 12" crossmember spacing, 22.5" chip/cut-resistant wheels, top-hinged swing aluminum gate [src: Copy Library/Meta/Social Copy.md L84, L102; Copy Library/Email Copy/Email Copy.md L46-53 | undated]
- 28' steel full frames: MTM at 56" sidewall vs competition 60–62" [src: Sales Weekly 2026-10-05 L108 | 2026-10-05]; variable aluminum side heights: customers want 62" on 30-footers, "currently only change at 32 ft"; a 60" sidewall was engineered for Parrish [src: Sales Weekly 2026-10-05 L105-106 | 2026-10-05]
- 102"-wide boxes on aluminum under 34 ft: not offered; losing some deals to Mack/East who go down to 28 ft [src: Sales Weekly 2026-10-05 L102 | 2026-10-05]
- Hybrid (steel tub on aluminum frame): sidewall heights 48" and 54"; lengths 23, 26, 28, 30 ft; "everything else mirrors standard spec; just lighter-weight steel" [src: _Review/2026-09-21 Review Current Specs and Roadmap.md L54-55 | 2026-09-21]; hybrid range cited as 23' (Texas) to 36' (Hansen) [src: Steel/2026-05-28 FF Short Spec Sheet Review.md L49 | 2026-05-28]
- Frame width: "Tim didn't care about 102" vs. 96" wide; stability comes from cylinder and axle, not frame width" [src: _Review/2026-08-10 Review Current Specs and Roadmap.md L46-47 | 2026-08-10]
- Scrap trailer capacity check: 100" sidewall, 45-foot trailer = 96.4 cubic yards (confirmed by Jim) [src: Sales Weekly 2026-08-31 L80 | 2026-08-31]
- 4D Lo Riser®: 4-degree deck angle; usable deck 12–16 ft; GVWR 8,565–28,475 lbs; payload 6,022–22,000 lbs [src: 02 - Areas/Business Units/4D/2026-04-10 4D Website Updates.md L5-11 | 2026-04-10]; Lift-a-Load® deck widths 5'8" and 6'2" (except one model) [src: same L16 | 2026-04-10]

## Published line ranges (mtmtrailers.com as pulled 2026-10-02; live fetch blocked 2026-10-22)
- Full-Frame (steel): 26'–36', walls 56"–72", flat-bottom tub, sloped or straightback gate [src: MTM Geo Spec Cheat Sheet.md L30 | 2026-10-02]
- Quarter-Frame (steel): 23'–28', walls 56"–62", half-round or flat-bottom, swing or high-lift gate [src: Geo Spec Cheat Sheet.md L31 | 2026-10-02]
- Frameless (steel): 40', walls 60"–84", half-round or flat-bottom, barndoor/swing/high-lift [src: Geo Spec Cheat Sheet.md L32 | 2026-10-02]
- Scrap & Demo: 40'–45', walls 60"–100", round or elliptical, barndoor/swing/high-lift [src: Geo Spec Cheat Sheet.md L33 | 2026-10-02]
- Asphalt & Paving: insulated half-round seamless tub, asphalt rear gate, 18" overhang [src: Geo Spec Cheat Sheet.md L34 | 2026-10-02]
- Aluminum Full Frame: 26'–38', walls 60"–78", box tub 96"–102" wide, top hinge or combo gate [src: Geo Spec Cheat Sheet.md L35 | 2026-10-02]
- Aluminum Quarter Frame: 24'–30', walls 54"–60", box 96" wide, top hinge or combo [src: Geo Spec Cheat Sheet.md L36 | 2026-10-02]
- Aluminum Frameless: 24'–39', walls 60"–72", box 96"–102" wide, top hinge or combo [src: Geo Spec Cheat Sheet.md L37 | 2026-10-02]
- Regional steel series: New York 28'–30' full-frame tri/quad straightback HD; New England 28'–36' full-frame flat-bottom straight/sloped HD; Chicago 23' quarter-frame half-round or flat-bottom sloped-back lightweight; Michigan full- or quarter-frame tri/quad HD, half-round available on quarter-frame [src: Geo Spec Cheat Sheet.md L13-16 | 2026-10-02]
- Aluminum product pages carry no weight numbers ("weighing less than comparable steel builds") [src: P1 Evidence Pack.md L312 | 2026-10-21]
- `/resources/end-dump-trailer-capacity/` (pub 2025-01-17): cubic yards by frame 22.8–68.7 cy, one table, no tonnage, no empty weights [src: P1 Topic Proposal.md L220 | 2026-10-21]

## Cubic-yards calculator logic (2026-06-03 build)
- Three MTM tub scenarios: elliptical/flat-bottom (terms used interchangeably), round bottom, aluminum box; generic shapes (silo etc.) retained — 9 shapes total, all converting to cubic yards [src: 2026-06-03 CY note L13-16, L32; transcript L16 | 2026-06-03]
- Elliptical = box with rounded bottom corners, 20" radius; round bottom = true rounded geometry [src: 2026-06-03 CY note L14-15 | 2026-06-03]
- Interior widths hard-coded per tub (not user-editable): round bottom 102", elliptical 96"; aluminum box to be verified — "93 for a full frame… 96 for the aluminum box frameless… maybe that 93 is a misprint" (93/96 cited as exterior; 8" off total discussed) [src: 2026-06-03 CY note L17-20; transcript L16 | 2026-06-03]
- Slope back = 19° rake; straight back = vertical; height and length user-editable [src: 2026-06-03 CY note L21-24 | 2026-06-03]
- Aluminum box: doghouse volume removed via a fixed % correction — note says 2% ("industry standard"); transcript says "Tell it 2% for now" then "It's 3%… it was like 2% reduction for every aluminum box"; doghouse constant is not editable [src: 2026-06-03 CY note L36; transcript L16 | 2026-06-03]
- Elliptical/round bottom: add slope front-end calculation [src: 2026-06-03 CY note L37 | 2026-06-03]
- Output: "Tub capacity = [X] cubic yards" headline, raw box volume hidden; all figures approximate "for customer planning purposes" [src: 2026-06-03 CY note L33-34, L38 | 2026-06-03]
- Origin: rebrand of a generic online calculator Bob sent customers plus Bob's capacity chart copied "exactly"; Nick flagged that chart's "cubic yards are kind of low"; accuracy to be checked against existing EPA/TEA chart [src: 2026-06-03 transcript L16; note L44 | 2026-06-03]
- Delivered as a private Drive link / HubSpot LP module, not on the website; updated calculator shared with sales 2026-06-08 [src: Sales Weekly 2026-06-08 L27-29; Corrections Log.md L205 | 2026-06-08]

## ⚠ CONFLICT
- **28' aluminum full frame weight:** 10,750 lbs [src: Weight Reference.md L33 | undated] vs 14,460 lbs "28ft EL FF AR SL Tandem" [src: Weight Reference.md L13 | undated] (also 14,700 / 15,350 SP rows L15-16). Same file, no reconciliation.
- **28' AL FF vs 28' AL frame-only:** 10,750 lbs (L33) vs 3,680.92 (L22) — file does not say whether L22-26 rows are frame-only. [src: Weight Reference.md L22, L33 | undated]
- **32' AL FF triaxle vs quad:** both 15,620 lbs [src: Weight Reference.md L34-35 | undated] — identical despite an extra axle.
- **26' triple air ride:** 15,600 lbs [src: Weight Reference.md L10 | undated] vs "15, 6 20" read aloud from engineering chart [src: 2026-05-28 FF Short transcript L18 | 2026-05-28].
- **Aluminum box doghouse correction:** 2% [src: 2026-06-03 CY note L36 | 2026-06-03] vs "It's 3%" then "like 2%" [src: 2026-06-03 transcript L16 | 2026-06-03].
- **Aluminum box width:** 93" (full frame, possibly misprint) vs 96" (frameless), exterior; interior unverified [src: 2026-06-03 transcript L16 | 2026-06-03] vs published aluminum box 96"–102" wide [src: Geo Spec Cheat Sheet.md L35-37 | 2026-10-02].
- **Aluminum long frameless length:** "39' is the correct spec term (not 40')" [src: Weight Reference.md L42 | undated] vs Hansen article "40-Foot Aluminum Full-Frame" (different product — full frame, not frameless; noted so writers don't equate them) [src: Hansen article L23 | 2026-06-04].
- **Steel quarter-frame published walls 56"–62"** [src: Geo Spec Cheat Sheet.md L31 | 2026-10-02] vs sales note that MTM 28' steel full frames sit at 56" while aluminum heights "only change at 32 ft" [src: Sales Weekly 2026-10-05 L105, L108 | 2026-10-05] — no single current sidewall matrix on record.
- **Published short-FF weights vs engineering data:** several discrepancies/backwards differentials (700 vs 400 lb); corrected sheet not in vault. [src: Steel/2026-05-28 FF Short Spec Sheet Review.md L32-34 | 2026-05-28] [NEEDS SME: Jim's finalized 26/28/30 weights]

## Pipeline / not current
- Aluminum frameless: 39 ft buildable; 28 and 32 ft specs in progress; 22 ft moved ahead of 28/32 [src: 2026-06-15 Roadmap L31, L52-54, L91 | 2026-06-15]; 22-foot frameless "in the queue" [src: _Review/2026-07-13 L47 | 2026-07-13]
- HD spec and farmer spec aluminum frameless: 39 ft, 102" wide, 48" or 54" tall; farmer spec 36 ft and up gives 77.5" track; Yancy spec similar, demand for 60" [src: 2026-06-15 Roadmap L34-36 | 2026-06-15]; Yancy quotes 39' and 30' at 60" walls [src: _Review/2026-07-13 L48 | 2026-07-13]
- Steel full frame 28 ft quad with mechanical suspension (three Ridewell spring axles + auxiliary fourth air axle) — "28-foot quad axle now available", mechanical spring options for 28/30 [src: Steel/2026-05-28 FF Short Spec Sheet Review.md L38-42 | 2026-05-28; 2026-06-15 Roadmap L37 | 2026-06-15]
- 36 ft steel full frame with 60" sidewalls: parked [src: 2026-06-15 Roadmap L38 | 2026-06-15]
- 40 ft round-bottom large scrap, no suspension, quad: one customer, unconfirmed [src: 2026-06-15 Roadmap L39 | 2026-06-15]; 40 ft spread-axle standard scrap available now, 1–2 sold [src: L41]
- Texas asphalt hybrid family: 26/28/30 ft round-bottom steel on aluminum full frames [src: 2026-06-15 Roadmap L42 | 2026-06-15]; interim Texas asphalt one-sheet with 23 and 26 ft, 48" and 56" tall [src: Steel/2026-05-28 FF Short Spec Sheet Review.md L57 | 2026-05-28]
- Texas frameless half-round steel (proposed): 28–38 ft family, 42–54" walls, AR450 standard / Hardox upgrade, trunnion cylinder, single-point suspension, 25k or 30k axles; alpha end-2026 [src: 2026-06-15 Roadmap L65-77 | 2026-06-15]
- 38-foot aluminum full-frame quad: 4-trailer order, 2 units Nov + 2 Dec [src: _Review/2026-09-21 L36-37 | 2026-09-21]; 30-foot aluminum quarter frame (aluminum box on steel quarter-frame chassis) being laid out; configurator open for 24/26/28/30 ft aluminum quarter frames [src: _Review/2026-09-21 L38-41 | 2026-09-21]
- Tri-axle quarter frame 26/28/30 ft: proposed, ~2,000 lb savings vs FF triaxle, 6–8 wk engineering [src: _Review/2026-10-05 L48-56 | 2026-10-05]
- 4" high-lift cylinder test (currently 5") Q4 [src: _Review/2026-09-21 L20-21 | 2026-09-21]
- Elliptical runner program (runners in 23/30/36 ft sticks): decision pending [src: 2026-06-15 Roadmap L46-50 | 2026-06-15]
- Lighter floor without cross members (replacing 16" ladder floor): ~50% chance [src: 2026-05-28 FF Short transcript L18 | 2026-05-28]
- Michigan trains (aluminum full-frame): decision pending [src: _Review/2026-09-21 L42 | 2026-09-21]

## Internal only — never publish
- Base marketing weights are deliberately the lightest standard configuration ("makes it look the most appealing") and are BOM-calculated, not scale-measured [src: 2026-05-28 FF Short transcript L18 | 2026-05-28]
- Published short-FF spec weights were pencil-whipped / contain known errors pending Jim's corrections [src: 2026-05-28 FF Short transcript L18; note L32-34 | 2026-05-28]
- Brand-name components (Hyva, Ridewell, Hardox) kept on spec sheet with asterisk "OEM parts may change — confirm with salesperson"; MTM wants to drop brand names long-term [src: Steel/2026-05-28 FF Short Spec Sheet Review.md L29-31 | 2026-05-28]
- Ridewell 6K cheater axle: no warranty from Ridewell or MTM; 7-yr warranty compatibility unresolved [src: Sales Weekly 2026-08-31 L58; _Review/2026-10-05 L29 | 2026-08-31, 2026-10-05]
- Texas half-round program economics ($55k MSRP target, 96 units/yr, ~$2.2M budget, 15–25% margin targets) [src: 2026-06-15 Roadmap L66-80 | 2026-06-15]
- Sims Gen 2 changes and ~1,600 lb cut are customer-specific, pending approval [src: _Review/2026-09-21 L24-28 | 2026-09-21]
- Calculator aluminum-box width and doghouse % are unverified placeholders ("Tell it 2% for now") [src: 2026-06-03 transcript L16 | 2026-06-03]