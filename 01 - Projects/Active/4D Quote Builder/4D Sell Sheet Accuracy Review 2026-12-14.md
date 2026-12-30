---
type: review
status: print-ready
tags: [4d, sell-sheets, quote-builder]
---

# 4D Sell Sheet Accuracy Review — 2026-12-14

Updated sell sheets (PDFs edited 2026-11-19) in `~/Downloads/Lo-Riser` and `~/Downloads/Lift A Load` checked against the LIVE quote builder catalog (mtm-4d-quote-builder.pages.dev, pulled 12-14).

## Scope

| Item | Detail |
|---|---|
| Sheets reviewed | 18 (6 Lift-a-Load, 5 Lo Riser tongue, 4 gooseneck, 3 triple-axle) |
| Skipped | `archive/` copies in the EPT4-514 folder |
| Fields compared | Part no., payload, GVWR, trailer weight, axle rating, hitch/kingpin load, dimensions, load angle, deck height, tires, options |
| Not compared | Warranty (builder has no warranty data), photos, diagrams |

## Must fix: mismatches with the builder

| Sheet | Field | Sheet says | Builder says | Likely right |
|---|---|---|---|---|
| EPT4-316 | Part no. | 17005 | 17003 | Builder (17005 = EPT4-716 in builder) |
| EPT4-516 | Part no. | 17006 | 17004 | Confirm with Jim |
| EPT4-716 | Part no. | 17007 | 17005 | Confirm with Jim |
| IPG4-616 | Kingpin load | 2,125 lbs (964 kg) | 2,935 lbs | Builder (2,125 is lower than the smaller IPG4-516's 2,580) |
| IPG6-1120 | Kingpin load | 5,250 lbs (2,381 kg) | 5,695 lbs | Builder (sheet copies IPG6-1020 exactly) |
| IPG4-716 | Total axle load | 14,000 lbs | 2 × 8,000 = 16,000 | 16,000 (IPG4-816 with the same axles says 16,000) |
| IPG4-816 | Kingpin load | 4,414 lbs | 4,415 lbs | Confirm (1 lb) |

## Sheet-only errors (typos, metric)

- IPT4-816: winch "12,000 lb (1,815 kg)". Should be 5,443 kg.
- IPG6-920: winch "(3,3629 kg)". Should be 3,629 kg.
- IPG4-716: kingpin "3,330 lbs (1,497 kg)". Should be 1,510 kg.
- EPT4-716: GVWR "21,412 lbs 9,712 kg)". Missing "(".
- EPT4-514: "4,765 lbs (2161 kg)". Missing comma.
- IPG6-1020: "2" Ball Coupler option". Every other sheet and the builder say 2-5/16".
- IPG4-716 and IPG6-1120 tires say "ST215/75R17.5". Other sheets and the builder say "215/75R17.5H" (no ST).

## Naming / option questions

- **Decking name:** builder "Star Trac Decking", most sheets "Star Track Decking", triple-axle sheets "Star-Deck Flooring". Pick one.
- **Star Track on Lift-a-Load:** all 6 Lift-a-Load sheets list it as an option, but the builder has no decking option on any EPT model.
- **E-Track vs EZ-Track:** sheets say "E-Track Package (48")", builder says "EZ-Track Package". Same product?
- **Gooseneck paint:** sheets say Black, Red, Dark Gray are standard. Builder lists only Black as standard on all IPG models, with Red/Dark Gray as $0 options. IPG4-516 Red/Dark Gray have a blank price.

## Matches

All other part numbers, payloads, GVWRs, trailer weights, axle ratings, hitch loads, overall/deck dimensions, load angles, deck heights and tire specs match the builder on all 18 sheets.

## Decisions + corrections (2026-12-14)

| Decision | Detail |
|---|---|
| Decking name | **Star Trac Decking** |
| Track package name | **EZ-Track Package** |
| Standard paint | Black, Red, Dark Gray on all Lift-a-Load and Lo Riser models |

- Final print files: `~/Desktop/Spec Sheets & One Pagers/4D Spec Sheets - PRINT READY/` (all 18, renamed e.g. `Lift-a-Load EPT4-316 Spec Sheet.pdf`). Originals in Downloads untouched.
- 41 text edits made: all items above, plus the IPG6-1120 winch "(5443 kg)" → "(5,443 kg)".
- InDesign (.indd) source files NOT updated. The same changes need to go into them before the next export.
- Still open: builder lists only Black as standard paint on IPG gooseneck models (Red/Dark Gray as $0 options).
- Still open: Star Trac shows as an option on the Lift-a-Load sheets, but the builder has no decking option for Lift-a-Load.

## Print prep (2026-12-14)

| Item | Result |
|---|---|
| Corrected text | 100% K (same as original text) |
| Product photos | sRGB → U.S. Web Coated (SWOP) v2 CMYK (the files' own print profile) |
| Gray areas in photos | Black ink only. Can't shift tan on press. |
| RGB near-black (phone icon, 3-axle table lines) | Switched to 100% K |
| RGB remaining | None |
| Bleed | Added 2026-12-21 per B&B Printing (prepress: 1/8" minimum bleed + crop marks on anything printing to the edge). Files in `~/Desktop/Spec Sheets & One Pagers/4D Spec Sheets - PRINT READY (bleed + crop marks)/`: 9.75×12.25 page, 8.5×11 trim, 1/8" bleed made by extending the edge colors/photos outward, crop marks in registration, TrimBox/BleedBox set. |

## HubSpot Documents Updated (2026-12-14)

Folder: Documents → 4 Degree. Uploaded the web versions (corrected text, original RGB photos, 1.3–2.7 MB each) from `~/Desktop/Spec Sheets & One Pagers/4D Spec Sheets - DIGITAL (HubSpot)/`. The print files are CMYK and too heavy for screens.

| Folder | Action | Files |
|---|---|---|
| 4D Lift A Load | Re-uploaded in place | 6 (EPT2-212, EPT4-314/316/514/516/716) |
| 4D Lo Riser | Re-uploaded in place | 5 (IPT2-312, IPT4-516/616/716/816) |
| 4D Lo Riser → Goose Neck | New uploads (folder was empty) | 4 (IPG4-516/616/716/816) |
| 4D Lo Riser → Tri Axle | New uploads (folder was empty) | 3 (IPG6-920/1020/1120) |

- Re-upload keeps existing tracked links and view history. Old links now open the corrected sheet.
- The re-uploaded docs keep their old names (`4D_..._Spec_Sheet_MTM_v1.pdf`). The IPT2-312 doc is still named `4D_IPT4-312...`.

## Carl's Quote Templates Updated (2026-12-14)

HubSpot → Templates → folder "Carl". Each 4D quote template embeds a document card linked to the matching HubSpot document. The card's preview image is a saved snapshot of the old cover, so it showed the old version even after the PDF was replaced. In each template I deleted the old card, re-inserted the same document, and kept the original card title and spacing. Settings: require email ✓, allow download ✓, link preview ✓ (HubSpot defaults).

| Template | Doc ID | Card title |
|---|---|---|
| 4D LAL - EPT2-212 QUOTE | 12061784 | EPT2-212 Spec Sheet |
| 4D LAL - EPT-516 QUOTE | 12061852 | Lift a Load - EPT4-516 |
| 4D LAL - EPT4-514 | 12061855 | EPT4-514 Spec Sheet |
| 4D LAL - EPT4-716 QUOTE | 12061854 | EPT4-716 Spec Sheet |
| 4D Lo Riser IPT2-312 | 12061779 | IPT2-312 Spec Sheet |
| 4D Lo Riser IPT4-516 | 12061850 | IPT4-516 Spec Sheet |
| 4D Lo Riser IPT4-616 | 12061780 | IPT4-616 Spec Sheet |
| 4D Lo Riser IPT4-716 | 12061849 | IPT4-716 Spec Sheet |
| 4D Lo Riser IPT4-816 | 12061781 | IPT4-816 Spec Sheet |

- The 4D Cold Intro template has no spec sheet, so it was not changed.
- Carl has no quote templates for EPT4-314, EPT4-316, any IPG4 gooseneck, or the IPG6 triple-axle sheets.

## 4 Degree Quote Templates Built (2026-12-15)

HubSpot → Templates → folder "4 Degree" (31447664). One quote template per spec sheet, 18 total, shared with everyone, subject blank. Same body as Carl's templates, plus one approved line after the quote line:

> I've also included the [model] spec sheet and a short demo video below so you can see the trailer in action. Your pricing is in the attached quote.

| Template | Doc ID | Demo video |
|---|---|---|
| 4D Lift-a-Load EPT2-212 Quote | 12061784 | Lift-a-Load Demo |
| 4D Lift-a-Load EPT4-314 Quote | 12061853 | Lift-a-Load Demo |
| 4D Lift-a-Load EPT4-316 Quote | 12061783 | Lift-a-Load Demo |
| 4D Lift-a-Load EPT4-514 Quote | 12061855 | Lift-a-Load Demo |
| 4D Lift-a-Load EPT4-516 Quote | 12061852 | Lift-a-Load Demo |
| 4D Lift-a-Load EPT4-716 Quote | 12061854 | Lift-a-Load Demo |
| 4D Lo Riser IPT2-312 Quote | 12061779 | Lo Riser Demo |
| 4D Lo Riser IPT4-516 Quote | 12061850 | Lo Riser Demo |
| 4D Lo Riser IPT4-616 Quote | 12061780 | Lo Riser Demo |
| 4D Lo Riser IPT4-716 Quote | 12061849 | Lo Riser Demo |
| 4D Lo Riser IPT4-816 Quote | 12061781 | Lo Riser Demo |
| 4D Lo Riser Gooseneck IPG4-516 Quote | 363097686 | Lo Riser Demo |
| 4D Lo Riser Gooseneck IPG4-616 Quote | 363088798 | Lo Riser Demo |
| 4D Lo Riser Gooseneck IPG4-716 Quote | 363088799 | Lo Riser Demo |
| 4D Lo Riser Gooseneck IPG4-816 Quote | 363097685 | Lo Riser Demo |
| 4D Lo Riser Gooseneck 3-Axle IPG6-920 Quote | 363088800 | Lo Riser Demo |
| 4D Lo Riser Gooseneck 3-Axle IPG6-1020 Quote | 363097691 | Lo Riser Demo |
| 4D Lo Riser Gooseneck 3-Axle IPG6-1120 Quote | 363097690 | Lo Riser Demo |

- Card titles are "[Model] Spec Sheet" on all 18; card settings match Carl's (require email, allow download).
- IPG4/IPG6 use the Lo Riser demo video; there is no gooseneck-specific video.
- The IPT2-312 HubSpot document is still named "4D_IPT4-312_Spec_Sheet_MTM_v1.pdf"; not renamed.
- Carl's templates in the "Carl" folder were not changed.
