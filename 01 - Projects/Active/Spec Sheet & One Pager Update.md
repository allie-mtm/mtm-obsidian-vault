---
type: project
status: active
created: 2026-12-29
area: "[[02 - Areas/Leadership & Strategy]]"
tags: [specs, spec-sheets, one-pagers, configurator]
related:
  - "[[2026-11-24 Website Spec Updates from Configurator]]"
  - "[[2026-05-28 Full Frame (Short) Spec Sheet Review]]"
---

# Spec Sheet & One Pager Update

**Status:** steel one pager drafted 2026-12-29, waiting on Allie's review. Full Frame Short spec sheet drafted 2026-12-29, waiting on Engineering. Aluminum one pager and the other spec sheets not started (desk #25, due 2027-01-31).
**Files:** Shared drive > Sales & Marketing > Spec Sheets & Brochure - Digital
**Out of scope:** dump bodies, MTM brochure

## What was checked
- All 64 models opened in the live configurator on 2026-12-29
- Live length, width, wall height, axles, floor, crossmembers, fenders, landing gear and suspension all match the 2026-11-20 export
- Weights, volumes and axle dimensions are not in the configurator. Compared to engineering's MTM Trailer Specs_R05.xlsx (April 2025)

## Configurator ranges
| Line | Lengths | Walls | Axles |
|---|---|---|---|
| Steel Full Frame, flat floor | 26'-36', 40', 42', 45' | 56" (26'-30'); 60/66/72" (32'-34'); 66/72" (36'); 66/72/88/96" (40'+) | Tandem, tri; quad and spread 28'+ |
| Steel Full Frame, half round | 23', 26', 28', 30', 40', 42', 45' | 48/56" (23'); 56" (26'-30'); 66/72/84/100" (40'+) | Tandem, tri; quad and spread 28'+ |
| Steel Quarter Frame, flat floor | 23', 26', 28', 30' | 56" | Tandem |
| Steel Quarter Frame, half round | 23', 26', 28', 30', 40', 42', 45' | 56"; 66/72/84/100" (40'+) | Tandem; tri at 40'+ |
| Steel Frameless | 40', 42', 45' | Flat 66/72/88/96"; half round 66/72/84/100" | Tandem, spread, tri |
| Aluminum Full Frame | 24'-38' (even) | 54/60" (24'-26'); 60/66" (28'-32'); 60/66/72/78" (34'-38') | Tandem, tri; quad and spread 28'+ |
| Aluminum Quarter Frame | 24', 26', 28', 30' | 54/60" (24'-26'); 60/66" (28'-30') | Tandem |
| Aluminum Frameless | 24', 36', 39' | 54/60" (24'); 60/66/72/78" (36', 39') | Tandem; spread and tri at 39' |

## Weights that do not match engineering R05

### Full Frame Long
| Model | Sheet (2 / 3 / 4 axle) | R05 (2 / 3 / 4 axle) |
|---|---|---|
| 32' x 60" | 18,100 / 20,200 / 21,500 | 19,000 / 21,050 / 23,040 |
| 32' x 66" | 18,700 / 20,600 / 22,500 | 19,635 / 21,530 / 23,520 |
| 32' x 72" | 19,100 / 21,000 / 23,000 | 20,130 / 22,020 / 24,015 |
| 34' x 60" | 19,800 / 20,700 / 22,700 | 19,805 / 21,700 / 23,685 |
| 34' x 66" | 19,200 / 21,100 / 23,100 | 20,305 / 22,200 / 24,190 |
| 34' x 72" | 19,250 / 21,100 / 23,100 | 20,410 / 22,305 / 24,300 |
| 36' x 66" | 21,000 / 23,400 / 25,400 | 21,080 / 22,975 / 24,970 |

36' x 72" matches.

### Full Frame Short
| Model | Sheet | R05 |
|---|---|---|
| 26' sloped, 50K single point | 14,200 | 13,750 |
| 26' sloped, 70K single point | 15,700 | 14,300 |
| 26' straight, 50K single point | 13,500 | 13,665 |
| 26' straight, 70K single point | 14,000 | 14,425 |
| 28' sloped, air ride tandem | 11,500 | 14,460 |
| 28' sloped, air ride tri | 15,600 | 16,300 |
| 30' sloped, air ride tri | 17,400 | 17,840 |
| 30' straight, air ride tandem | 16,800 | 16,100 |
| 30' straight, air ride quad | 19,300 | 19,980 |
| 30' straight, 50K single point | 15,700 | 15,865 |

Quarter Frame and Frameless weights match R05 within rounding (100 lbs).

## Full Frame Short spec sheet
**Draft:** `~/Desktop/MTM Full Frame Short Spec Sheet - DRAFT 2026-12-29/`. Yellow cells are waiting on Engineering
**Build script:** `~/mtm-spec-sheets/full-frame-short/build.py` (reads the table from R07)
**Weights:** R07 rounded to the nearest 100 lbs, same as the old sheet. 15 of 26 changed
**Spread axle:** in the "ask your salesperson" line, 28' and up (Allie, 2026-12-29)

**Source to use:** `MTM Trailer Specs_R07.xlsx`, saved 2026-10-15 (Shared drive > Engineering > Design Projects > Z-Trailer Specs and Weights > _Specs Sheets and Drawings). It replaces R05
**Full Frame Short weights in R07:** same as the R05 weights above

| Item | Sheet | R07 |
|---|---|---|
| Kingpin height, air ride | 49"-51.5" | 46.38"-47.38" |
| Tandem air ride suspension | Ridewell 266 (50K) | Ridewell 266 (60K) |
| Floor and sidewall | HARDOX 500 (page 2) | HARDOX 450 |
| Tailgate option | Not listed | 3/16" aluminum |

Agreed with Nick, Jim and Ethan on 2026-05-28 ([[2026-05-28 Full Frame (Short) Spec Sheet Review]]):
- Add combo gate
- Add 28' quad axle column
- Add mechanical suspension to the "ask your salesperson" line
- Keep supplier brand names, with the line "OEM parts may change - confirm with salesperson"
- Half round on aluminum frame gets its own sheet

Weights in Jim's June-July 2026 BOM files that differ from R07:

| Model | R07 | Jim's BOM |
|---|---|---|
| 26' sloped, air ride tandem | 13,650 | 13,346 |
| 26' straight, air ride tandem | 14,435 | 14,071 |
| 28' sloped, single point 50K | 14,700 | 14,521 |
| 30' sloped, air ride tandem | 15,950 | 15,640 |
| 30' sloped, air ride tri | 17,840 | 17,541 |
| 30' sloped, air ride quad | 19,845 | 19,340 |
| 30' sloped, single point 50K | 16,035 | 15,778 |

- [ ] Jim: R07 or BOM weights
- [ ] Jim or Nick: 28' quad weights and axle dimensions
- [ ] Nick: overall height after the kingpin drop (R07 still shows 118.45"-119.45")
- [ ] Nick: 30' tri suspension, 50K or 60K (R07 shows 50K sloped, 60K straight)
- [ ] Nick or Joel: does the steel full frame tub have a doghouse

## Steel one pager
- Files: `~/Desktop/MTM Steel One Pager - Updated 2026-12-29/` (Full-Frame Hero and Quarter-Frame Hero, each PRINT and DIGITAL). Shared drive copy not replaced yet
- Page 1 heroes: Cultivate's full-frame and quarter-frame versions, from `mtm-one-sheeter-all-final.ai` (print) and `Frame Types Digital/` (digital)
- Crop marks and page 2: Cultivate's `mtm-one-sheeter-bleed-final.pdf`
- Print spec from B&B Printing prepress: cut marks and at least 1/8" bleed on anything that prints to the edge
- Page 2 is the same in both versions; only its spec text changed

| Line | New specs |
|---|---|
| Full-Frame | 23' to 45' long; 96" or 102" wide; 48" to 100" walls; tandem, tri or quad; half-round or flat-bottom; sloped or straightback; steel or aluminum frame |
| Quarter-Frame | 23' to 30' and 40' to 45' long; 96" or 102" wide; 56" to 100" walls; tandem (tri at 40' to 45'); half-round or flat-bottom; swing, high-lift, barndoor or combo |
| Frameless | 40' to 45' long; 102" wide; 66" to 100" walls; tandem or tri; half-round or flat-bottom; barndoor, swing, high-lift or combo |

- [ ] Allie: approve copy
- [ ] Allie: old logo and 708-584-3820 show on the mudflaps in both heroes. Keep or retouch
- [ ] Allie: red phone number is hard to read on the full-frame photo. Keep red or change to white

## Open questions
- [ ] Nick: HARDOX 450 or 500 on the other sheets
- [ ] Barn door = side hinge
- [ ] Which sheets cover 40'-45' full and quarter frame, half round full frame, and aluminum
