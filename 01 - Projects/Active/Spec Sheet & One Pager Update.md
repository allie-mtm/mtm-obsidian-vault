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

**Status:** steel one pager drafted 2026-12-29, waiting on Allie's review. Full Frame Short, Full Frame Long, Quarter Frame and Frameless spec sheets drafted 2026-12-29, waiting on Engineering. Aluminum Frameless, Full Frame Short, Full Frame Long and Quarter Frame spec sheets drafted 2026-12-29, waiting on Allie's review and Engineering. Aluminum one pager not started (desk #25, due 2027-01-31). Hybrid sheet on hold.
**Files:** Shared drive > Sales & Marketing > Spec Sheets & Brochure - Digital
**Out of scope:** dump bodies, MTM brochure

## What was checked
- All 64 models opened in the live configurator on 2026-12-29
- Live length, width, wall height, axles, floor, crossmembers, fenders, landing gear and suspension all match the 2026-11-20 export
- Weights, volumes and axle dimensions are not in the configurator. Compared to engineering's MTM Trailer Specs_R05.xlsx (April 2025)

## Which source wins (Allie, 2026-12-29)
- Jim's specs (`MTM Trailer Specs_R07.xlsx`) come first
- The configurator is only what the sales team can quote right now. Use it to add options, never to remove something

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

Quarter Frame and Frameless weights match R05 within rounding (100 lbs), but the Quarter Frame straight back and 30' numbers come from incomplete BOMs (see Quarter Frame spec sheet).

## Full Frame Short spec sheet
**Draft:** `~/Desktop/Spec Sheets & One Pagers/MTM Full Frame Short Spec Sheet - DRAFT 2026-12-29/`. Yellow cells are waiting on Engineering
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
- [ ] Jim: 28' quad weights and axle dimensions
- [ ] Jim: overall height after the kingpin drop (R07 still shows 118.45"-119.45")
- [ ] Jim: 30' tri suspension, 50K or 60K (R07 shows 50K sloped, 60K straight)
- [ ] Jim: does the steel full frame tub have a doghouse

## Full Frame Long spec sheet
**Draft:** `~/Desktop/Spec Sheets & One Pagers/MTM Full Frame Long Spec Sheet - DRAFT 2026-12-29/`
**Build script:** `~/mtm-spec-sheets/full-frame-long/build_long.py`
**Engineering form:** [Google Sheet](https://docs.google.com/spreadsheets/d/1oZ8-HhzFQjNMRPzq9zQYPXx-S5gOmaSzRROJxdcqcRA/edit)

| Item | Old sheet | Draft | Source |
|---|---|---|---|
| Weights | 18,100-25,400 | 19,000-25,500 (23 of 24 changed) | R07 |
| 32' x 72" volume | 50 | 49.0 | R07 |
| 36' tandem, kingpin to front axle | 341.0" | 342.0" | R07 |
| Top rail | 6" x 3" | 6" x 4" | R07, BOMs |
| Unloaded kingpin | 46.75" | 46.38"-47.38" | R07 |
| Overhang | 7.75" | 7.71" / 6.71" | R07 |
| Overall height | 122"-134" | 122"-135" | R07 |
| Wall options | 60, 72, 80" | 60, 66, 72" | R07, configurator |
| Tub on drawings page | HARDOX 500 | HARDOX 450 | R07 |
| Tandem single point | Not listed | 60K or 70K | Configurator |
| Tailgate options | High-lift, swing | Adds barn door, combo, 3/16" aluminum | Configurator |

- Barn door and combo gates are straight back only (configurator)
- 34' x 72" BOM has the Body Prep Kit (A003493) at 0 lbs, so R07 is about 360 lbs light on all three weights
- All 32'-36' quad weights use a 1,284 lb frame difference taken from the 30' quad
- [ ] Jim: 34' x 72" weights
- [ ] Jim: quad weight estimate OK to print
- [ ] Jim: mechanical suspension at 32'-36'

## Quarter Frame spec sheet
**Draft:** `~/Desktop/Spec Sheets & One Pagers/MTM Quarter Frame Spec Sheet - DRAFT 2026-12-29/`
**Engineering form:** [Google Sheet](https://docs.google.com/spreadsheets/d/1oZ8-HhzFQjNMRPzq9zQYPXx-S5gOmaSzRROJxdcqcRA/edit)
**Build script:** `~/mtm-spec-sheets/quarter-frame/build_qf.py`
**Base file:** ST-QF-V2 (November 2025), not Cultivate's December 2024 print file. High-res copy: `MTM_ST_QF_V3.pdf` in Dealers & Resellers > Geis Dealer Group

| Weight | R07 | Problem |
|---|---|---|
| 23' straight back (3) | 11,240 / 11,380 / 11,940 | Tack Station and Body Prep kits at 0 lbs in the BOM, about 1,300 lbs light |
| 26' straight back (3) | 11,700 / 11,900 / 12,450 | Same, about 1,450 lbs light |
| 23' sloped, single point 70K | 12,390 | BOM totals 12,930, likely typo |
| 30' sloped (3) | 13,700 / 15,020 / 15,590 | Floor weight looks too high; kits at 0 lbs |

- "As light as 11,400 lbs" depends on the straight back answer
- Configurator also has half-round Quarter Frame at 28', 30' and 40'-45'. Sheet has a "ask your salesperson" line, no columns
- [ ] Jim: weights above
- [ ] Jim: doghouse, 23' flat-bottom top rail (sheet 0.250", R07 0.188")

## Frameless spec sheet
**Draft:** `~/Desktop/Spec Sheets & One Pagers/MTM Frameless Spec Sheet - DRAFT 2026-12-29/`
**Engineering form:** [Google Sheet](https://docs.google.com/spreadsheets/d/1oZ8-HhzFQjNMRPzq9zQYPXx-S5gOmaSzRROJxdcqcRA/edit)
**Build script:** `~/mtm-spec-sheets/frameless/build_fl.py`

| Item | Old sheet | Draft |
|---|---|---|
| Tri-axle spacing | 51.5" | 50.5" |
| 66" tandem air ride weight | 14,500 | 14,600 (yellow) |
| 72" volume | 57 | 56.9 |
| Unloaded king pin height | 48" - 49.6" | 48" - 50.6" |
| Overall height | 126" - 143" | 126" - 144" |
| Overhang | 2.25" - 4.40" | 2.25" - 4.41" |
| Number of axles | 2, 3 or 4 | 2 or 3 |
| As light as | 13,950 lbs | 14,600 lbs (yellow) |
| Single point 70K weight | Same number as 50K | TBD, blank in R07 |

- Steerable axles stay in the "ask your salesperson" line. R07 does not list them for frameless and the configurator does not offer them
- 3mm walls stay and 1/4" walls and floors are left off, per R07
- 42' and 45', 100" walls and flat-bottom are in the configurator, not in R07. Sheet has an "ask your salesperson" line
- [ ] Jim: weights
- [ ] Jim: steel grade, doghouse, coal chute

## Aluminum Frameless spec sheet
**Draft:** `~/Desktop/Spec Sheets & One Pagers/MTM Aluminum Frameless Spec Sheet - DRAFT 2026-12-29/`
**Engineering form:** [Google Sheet](https://docs.google.com/spreadsheets/d/1oZ8-HhzFQjNMRPzq9zQYPXx-S5gOmaSzRROJxdcqcRA/edit)
**Build script:** `~/mtm-spec-sheets/aluminum-frameless/build_al.py`

- One sheet for all lengths: 24', 30', 36' and 39'
- Dimensions: Joel's top level drawings (24' Rev B, 30' Rev A, 36' Rev B, 39' Rev E)
- Materials and volume: R07, Alum Trailers tab
- Line art: Joel's 36' marketing drawing. Description: aluminum one pager

| Item | Top level drawings | R07 | Draft |
|---|---|---|---|
| King pin height (22.5 tires) | 45.26" | 49.32" | 45.3" (yellow) |
| Overhang (22.5 tires) | 2.83" | 14.67" | 2.8" (yellow) |
| Overall height | 115.6" to 138.4" by wall height | 114.65" for all | Drawings (yellow) |
| 39' inside width | 92.94" | 94" | 94" (yellow) |
| Crossmember spacing | 12.25" to 17" | 16" | 16" (yellow). Configurator says 12" |
| Weight, 24' x 60" | 9,042 lbs | 8,830 lbs | TBD |
| Weight, 30' x 60" | 9,519 lbs | None | TBD |
| Weight, 36' x 60" | 10,473 lbs | None | TBD |
| Weight, 39' x 66" | 11,564 lbs | None | TBD |

- Weights print as TBD: Joel's rule is no weight on a sheet until a real unit is weighed
- 30' was released for production 2026-12-14 and is in R07 with 60" walls
- 39' spread: the drawing's table says 50.50" spacing, the model is 10'-2" (122")
- [x] Cover photo: 24' frameless with the flagpole (S314). Sky extended upward so the title clears the flag; trailer and flag unchanged
- [ ] Joel: weights, volumes, dimensions

## Aluminum Full Frame spec sheets
**Draft:** `~/Desktop/Spec Sheets & One Pagers/MTM Aluminum Full Frame Spec Sheets - DRAFT 2026-12-29/`
**Engineering form:** [Google Sheet](https://docs.google.com/spreadsheets/d/1oZ8-HhzFQjNMRPzq9zQYPXx-S5gOmaSzRROJxdcqcRA/edit)
**Build script:** `~/mtm-spec-sheets/aluminum-full-frame/build_aff.py`

- Two sheets: Short (24' to 30') and Long (32' to 38')
- Dimensions: Joel's top level drawings (24' Rev A, 26' and 28' Rev B, 30' and 32' Rev C, 34' Rev B, 36' Rev C, 38' Rev A)
- Materials and volume: R07, Alum Trailers tab
- Description: aluminum one pager
- Weights: all TBD until Engineering answers

| Item | Top level drawings | R07 | Draft |
|---|---|---|---|
| King pin height (22.5 tires) | 46.63" | 49.32" to 49.38" | 46.6" (yellow) |
| Overhang (22.5 tires), 24' to 28' | 15.70" to 15.77" | 14.67" tandem, 13.51" tri | Drawings (yellow) |
| Overhang (22.5 tires), 30' to 38' | 5.95" to 7.70" | 7.70" | Drawings (yellow) |
| Overall height | 117.3" to 135.3" by wall height | 114.65" or 118.45" | Drawings (yellow) |
| 38' lift cylinder | A8-5-281 | A9-5-300 | Drawing (yellow) |
| 36' volume, 66" and 72" walls | None | 52.61 and 57.5 | R07 (yellow). Other lengths point to about 52.9 and 57.8 |

**Only in the configurator (yellow):** 24' tri-axle, 28' quad-axle, 78" walls on 34' to 38'

- [ ] Allie: pick a cover photo for Short (28' trailer) and Long (34' Iraheta tri-axle)
- [ ] Engineering: fill in the form

## Aluminum Quarter Frame spec sheet
**Draft:** `~/Desktop/Spec Sheets & One Pagers/MTM Aluminum Quarter Frame Spec Sheet - DRAFT 2026-12-29/`
**Engineering form:** [Google Sheet](https://docs.google.com/spreadsheets/d/1oZ8-HhzFQjNMRPzq9zQYPXx-S5gOmaSzRROJxdcqcRA/edit)
**Build script:** `~/mtm-spec-sheets/aluminum-quarter-frame/build_aqf.py`

- One sheet, 24' to 30', tandem only
- Aluminum tub on a steel quarter frame
- Dimensions: top level drawings (24' and 28' Rev B, 30' Rev A). No 26' drawing found
- Materials and 60" volumes: R07, Alum Trailers tab
- Weights: all TBD until Engineering answers

| Item | Top level drawings | R07 | Draft |
|---|---|---|---|
| King pin to rear axle | 234.02" / 282.02" / 306.07" (24' / 28' / 30') | 248.18" / 296.18" / 320.18" | Drawings (yellow) |
| King pin height (22.5 tires) | 47.15" to 47.35" | 49.32" | Drawings (yellow) |
| Overall height, 60" walls | 123.45" to 123.74" | 114.65" | Drawings (yellow) |
| Overhang (22.5 tires) | 16.92" to 16.98" | 14.67" | Drawings (yellow) |
| Taillights | T463 photos show 2-3-2 | 3-3-3 | 3-3-3 (yellow) |

- [ ] Allie: pick a cover photo (28' T463)
- [ ] Engineering: fill in the form

## Engineering form
**Google Sheet:** [MTM Spec Sheets - Questions for Engineering](https://docs.google.com/spreadsheets/d/1oZ8-HhzFQjNMRPzq9zQYPXx-S5gOmaSzRROJxdcqcRA/edit)
**Drive folder with the 8 draft PDFs:** [Spec Sheets - Engineering Review](https://drive.google.com/drive/folders/18pmd8elclCgjYJ5NtIcX2xQnoX0xlpfa) (Sales & Marketing > MTM Marketing)
**Build script:** `~/mtm-spec-sheets/engineering-form/build_gsheet.py`

- One form, one tab, all trailers. It replaces the six separate forms
- Not sent yet

| Who | Questions | Sign-offs |
|---|---|---|
| Jim | 50 | 4 steel sheets |
| Joel | 60, plus the aluminum weight table | 4 aluminum sheets |

- One thing per row, grouped by spec sheet, so partial answers can be used (Allie, 2026-12-29)
- Being in the configurator or Jim's R07 file is enough for a size or option to go on a sheet. Nothing goes on the website that is in neither (Allie, 2026-12-29)
- Nick has no questions: R07 lists the 30' aluminum frameless
- 30' aluminum frameless with 54", 66" and 72" walls stays on the draft (Allie, 2026-12-29). Joel's drawing lists them without a tub part number, and R07 has 60" only
- [ ] Joel: mark whether each of the three is in 2027 plans

## Hybrid models
**On hold** (Allie, 2026-12-29)

| Hybrid | Lengths in the configurator | Walls |
|---|---|---|
| Aluminum tub on steel quarter frame | 24', 26', 28', 30' | 54/60", 60/66" |
| Half-round steel tub on aluminum full frame | 23', 26', 28', 30', 40', 42', 45' | 48/56" (23'); 56" (26'-30'); 66/72/84/100" (40'+) |
| Flat-floor steel tub on aluminum full frame | 26' to 36', 40', 42', 45' | Same as steel full frame |

- Separate sheet for the round-bottom steel tub on aluminum frame agreed with Nick and Jim ([[2026-05-28 Full Frame (Short) Spec Sheet Review]])
- Proposed name "hybrid lightweight steel" ([[2026-09-21 Review Current Specs and Roadmap]])
- Scale weight, 23' x 48" (T119): 12,500 lbs, 2025-10-14
- Weights, 23' x 56" Texas job (V002, V013, T430): 13,160 to 13,320 lbs
- R07 has no steel tub on aluminum frame columns
- Steel Full Frame sheets already say to ask about aluminum frames (500 to 3,000 lbs lighter)

- [ ] Allie: OK the plan for the hybrid sheet and its name

## Steel one pager
- Files: `~/Desktop/Spec Sheets & One Pagers/MTM Steel One Pager - Updated 2026-12-29/` (Full-Frame Hero and Quarter-Frame Hero, each PRINT and DIGITAL). Shared drive copy not replaced yet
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
- [ ] Jim: HARDOX 450 or 500 on the other sheets
- [ ] Barn door = side hinge
- [ ] Which sheets cover 40'-45' full and quarter frame, half round full frame, and aluminum
