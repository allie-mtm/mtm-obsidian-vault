---
type: audit
status: active
tags: [meta-ads, rentals, creative]
---

# Rental Carousel Creatives Audit (2026-11-24)

Cross-check of Meta rental carousel cards against the Acumatica rentals inventory (`Rentals Inventory 20261124.xlsx`, 31 units).

**Drive folder:** Sales & Marketing → MTM Marketing → [Rental Carousel Creatives - Nov 2026](https://drive.google.com/drive/folders/1zlB9JLTdCHcgsksz7AdWBfcYXeg7FVHP). It has 20 PNGs at 1080×1080, named by stock number.

## Current template
The live rental carousels use the **"RENT ME!" banner, "MTM RENTALS" footer and a green pill with "Stock | Length Frame"** design. Source file: Canva "Meta Carousel Ad - Square" (DAGVcPA_Wu4), pages 14–22 and 27–39. I checked every card by the stock number printed in its pill, not by the Canva page name.

## In the folder (19 units)
R055, R076, R329, R330, R370 (+ R370 alt photo), R383, S028, S058, S099, S155, S179, S253, S294, T067, T251, TN776, TR174, TR360, TR388

- **TR174 card is wrong.** The pill reads "28' Full Frame". The build sheet (SO 1386, R174) says 23' Flat Floor Quarter-Frame. The pill needs fixing in Canva (page 39).
- R370 has two cards with different photos. The one named R370 is the photo used in the live ads; R370 (alt) is the grass side shot.

## No current-template card (10, besides BR009/SR016 with no photos)
S338, T130, T158, T163, T247, T263, T357, TR178, TR473, VR187
- Places checked: the square Canva file (all 106 pages), the 4:5 Canva copy (DAHPdW-xugg, 102 pages), a Canva search for the stock numbers, and the cards in all 4 live rental carousels.
- Raw photos exist in Drive for **S338** (Sales & Marketing) and **T247** (Trailer Pictures drive).
- Canva square pages 100–104 are photos with no template applied (red QF, 2 black, 2 aluminum). They may be some of the missing units.

## Build sheet verification (source of truth, not Acumatica)
Build sheets are in the shared drive "Trailer Pictures" → New Trailers (by Unit) → unit folder. They are either a scanned PDF ("Copy Machine CS_…", "FINISH INSPECTION", "QC INSPECTION") or, for older units, a photo of the shop order taped to the trailer. Rental units often carry an added "R" in their name. Look under the stock number as written, then with the R dropped. The model-year letter in the VIN tells you which folder is right: TR174 → **R174**, TR360 → **R360**, TR388 → **R388**, TR178 → **R178**, TR473 → **T473**, VR187 → **V187**.

**Creatives vs build sheets:** 16 of the 19 units match on length, frame and color. S294 and TN776 have no build sheet in Drive, so they are checked against Acumatica only.
- **TR174 does not match.** Build sheet SO 1386 "R174" (a photographed shop order) says 23' Flat Floor, Quarter-Frame, Dark Gray. The pill says "28' Full Frame". The photo is dark gray, which fits. The VIN couldn't be read on the photographed sheet.

**Missing units: build sheet specs** (the Acumatica description is in brackets where it differs)
| Unit | Build sheet | Photos |
|---|---|---|
| S338 | 24' Alum Flat Floor, Frameless, 60" sides | 18 edited (Sales & Marketing "S338 - AL") |
| T130 | 23' Half Round QF, Viper Red, electric cable tarp | 16 raw |
| T158 | 23' Half Round QF, Black Gloss, manual cable tarp (added later) | 16 raw (3/9/26) |
| T163 | 23' Flat Floor QF, Viper Red | 19 raw |
| T247 | 23' Flat Floor QF, Black Gloss, manual cable tarp (added later) | 5 edited + raw |
| T263 | 23' Half Round QF, Black Gloss, hand-crank cable tarp | 16 raw |
| T357 | 24' Alum (24AL-FL-AR); full spec sheet not in folder | 20 raw |
| R178 (TR178) | 28' Flat Floor Full-Frame W16, Black Gloss, Roll Rite flip tarp | 5 raw (2023) + 11 in S&M "TR178" folder (4/2026) |
| T473 (TR473) | 24' Alum box, 60" sides. Chassis conflict: model code says Frameless (FL), configured spec says Quarter Frame. Electric cable tarp, 3/8" liner | 27 low-res |
| V187 (VR187) | 26' Flat Floor QF, Black Gloss, manual cable tarp | 18 low-res |

- T178 (2026, sold to Carolina Clearing) is a different unit from R178.

## Other findings
- Canva page 16 is titled "T158", but the card is R076 (same photo as page 14).
- Live NE carousels include **TS191** and **R239** cards. Neither unit is in the rentals inventory.
- "Carousel - Rentals - NE - Updated" is running in the **Louisiana & Mississippi** ad set. This is the region mixup.

## New design: website rentals (approved 2026-11-24)
- **Drive:** [Website Rentals - New Design](https://drive.google.com/drive/folders/1sVnxB44ywrS2yM2_qbJ11jv_gRCpHZ4y). 26 cards, 1080×1080, one per stock # from the mtmtrailers.com rentals page (S264 excluded).
- **Design:** RENT ME! red tag top left. Untouched photo fading to black at the bottom, with MTM technical line art (horizontal, low opacity). MTM RENTALS bottom left. Green spec block bottom right (length + tub, frame below) with a small charcoal stock # tab.
- **Naming:**
  - RB = Half Round, EL = Flat Bottom; aluminum units are Aluminum Box (S294 is Aluminum Flat Bottom per its listing).
  - Hybrids call out frame material: TS191 is a 34' Flat Bottom on an Aluminum Full Frame, TR473 a 24' Aluminum Box on a Steel Quarter Frame.
- **Photos:** website main photo, except these from the unit's Drive folder: R076, R329, R370 (0.jpg), VR187 (065452) and R383 (IMG_9106). VR187 stays labeled VR187.
- **Not on the website (no card):** BR009 and SR016 (no photos yet), plus T130, T247, T263, T357 (reason not confirmed; no record found of T130 or T247 being totaled or damaged, checked 2026-12-22. T357 is out of service for an axle recall).
- **Template kit for resizing:** `~/mtm-rental-cards/` (README inside). Next step: resize to 4:5, 9:16 and 1.91:1.
- **Resized 2026-11-24 (final, v4):** 4:5 and 9:16 versions of all 26 are in [4x5 Portrait (1080x1350) - v4](https://drive.google.com/drive/folders/19bCJBZMj6Z-zslEQ-gGtekPDOVLqMip5) and [9x16 Stories-Reels (1080x1920) - v4](https://drive.google.com/drive/folders/1gmHHqWZo80HwriuGiYyHiU4YZNUWjRX3), inside Website Rentals - New Design (since reorganized by region, see below). The earlier rejected size folders are in Drive trash.
  - Each photo was extended to a taller frame with Adobe Firefly "Expand image" (no blur fill, no top gradient). Every trailer is centered between the RENT ME! tag and the info block.
  - On 9:16 the info ends around 1230px, and the line art sits behind the text and slightly over the ground.
  - Firefly flaws fixed by hand: S028 had a fake building painted out with sky. On R330 (fake tire) and S155 (stray object) the flaw sits under the dark fade, so it isn't visible.
  - T158 uses the website photo, zoomed in with the left building and the sky cropped. None of the 16 Drive shots shows the whole trailer.

## Organized by region (2026-11-24)
Website Rentals - New Design now has one folder per region, by pickup state. Each region folder holds three size subfolders: 1x1 Square (1080x1080), 4x5 Portrait (1080x1350) and 9x16 Stories-Reels (1080x1920).
- **[Midwest (IL)](https://drive.google.com/drive/folders/1KARsUryT1AlXwpvedsj6x-HvANEAxrpg), 17 units:** R076, R329, R370, R383, S058, S099, S155, S179, S253, S294, S338, TN776, TR174, TR360, TR388, TR473, VR187
- **[South (MS)](https://drive.google.com/drive/folders/1Nxsxiuc0XbUmaIMEzsM5J7lgbKoFxgQY), 3 units:** T158, T163, T251
- **[NE (RI)](https://drive.google.com/drive/folders/14YrmrME6xsv7HMKRvRxwitteA5OefE2F), 6 units:** R055, R330, S028, T067, TR178, TS191

The size-only folders ("4x5 … - v4", "9x16 … - v4") were emptied into the region folders and moved to Drive trash.

## Ad update handed to Yeddah (2026-11-24)
Held until after Black Friday week. The work is on Trello card [Rental carousels: swap in new region cards (Meta)](https://trello.com/c/ugtkJCZH) in the MTM Marketing board's Social list, assigned to Yeddah and due **Wed 12/2**. Copy stays the same. Every card item links the trailer's mtmtrailers.com page plus its 1:1, 4:5 and 9:16 images.
- **Louisiana & Mississippi** (remove NE carousel, new 10-card carousel): T158, T163, T251, R329, R383, S253, S099, S155, S179, TR174
- **North Central** (remove NE carousel, new 10-card carousel): R076, R370, TN776, R329, R383, S253, S338, S294, TR473, VR187
- **Northeast** (9 cards): R055, S028, TS191, R330, TR178, T067, R329, R383, S253
- **Regional South Mid A** (23–26' steel): T158, T163, T251, S058, S099, S155, S179, TR174, TR360, VR187
- **Regional South Mid B** (longer lengths + aluminum): TR388, R329, R383, S253, R076, R370, TN776, S338, S294, TR473

Website check, same day:
- **Axles and builds:** every rental is a tandem except S028 (tri-axle). There are no quads and no Scrap & Demo builds. R383 is the W16 heavy-duty steel unit.
- **Pickup locations:** the website's locations match the region folders. Acumatica is stale for R330 and TR178 (it says MS; the website says RI) and for R055 (it says NY; the website says RI).
- **RENTED badges:** 19 of 26 units show RENTED on the website. Only T163, S338, TR178, T067, S099, R329 and S028 are open.
