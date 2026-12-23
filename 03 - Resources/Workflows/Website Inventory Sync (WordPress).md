---
type: workflow
status: active
tags: [website, wordpress, inventory, workflow]
created: 2026-11-20
---

# Workflow: Website Inventory Sync (WordPress)

Compare the current stock list to what's on mtmtrailers.com, then add the missing trailers as **drafts** in WordPress with photos and specs, and flag anything that should come down.

**To repeat it, tell Claude:** "Run the website inventory sync. The new stock list is in my Downloads." Claude should follow this note without asking you to re-explain.

---

## Inputs

| Input | Where |
|---|---|
| Current stock list | Screenshot or export from the inventory system, dropped in `~/Downloads`. Columns: Model name, ID (model code), Nbr (stock #), VIN, description. |
| Live website inventory | https://www.mtmtrailers.com/trailers-for-sale/ (each listing's stock # is in its title, e.g. `28′ Box \| Aluminum Full Frame \| V100`) |
| Photos + build sheets | Shared Drive "Production Photos" folder `1WSFuVGDs2MAC0WSr8zEhKBeldPnTxhdr` → range folders (`T200-T299`, `V000-V199`, `V200-V299`…) → one folder per stock #. 4D units live in the separate `4-DEGREE` folder. |
| WordPress | https://www.mtmtrailers.com/wp-admin/edit.php?post_type=trailer-inventory → **Add New Trailer** |
| Tracking sheet (Nov 2026 run) | [Website Inventory Gap – Trailers to Add to WordPress (2026-11-20)](https://docs.google.com/spreadsheets/d/1km3kZ_uLxUUwF5r-5D4IOAlJ3dPV_6JSSdMUpjU4mU4/edit). Use it as the template for the next run. |

---

## Steps

### 1. Compare the list to the site
- Read every listing page on the site, not just the URL slug, because slugs get reused and don't always match. Pull status (Available/Sold), title and stock #.
- **On the list but not on the site** → add.
- **On the site but marked Sold, and on the list** → flip the existing post to Available. Don't create a duplicate.
- **On the site as Available (new inventory) but not on the list** → it's sold. Mark it Sold (Allie's rule: anything not on the list is sold). Used inventory is tracked separately and isn't part of this comparison.
- Watch for duplicate posts with the same stock # (for example, T340 was posted twice). Archive the older duplicate.
- **Sold cleanup:** After marking this run's units Sold, archive every *previously* Sold listing (Visibility → Archived, not Trash), including used units. Then keep only about the **15 most recent** Sold listings live and archive the older ones (by publish date). **Never archive T119; it stays live.** Confirm the count with Allie if unsure.

### 2. Build the tracking sheet
Tabs:
- **Add to WordPress:** stock #, model, VIN, specs, website status, Drive folder link, Retake Photos (Allie fills this in), photo count, notes.
- **Mark as Sold:** stock # and listing URL.
- **Already on Website.**

### 3. Allie tags photos
In each Drive folder, Allie adds `-web` before `.jpg` on the photos that should go on the site. **Only `-web` photos get uploaded.**

**Photo edits (Allie, 2026-12-22):**
- Never let AI redraw or guess at any part of the trailer.
- Leave paper tags and folders on the trailer unless Allie asks for them to come off.
- Factory photos can go on an outdoor lot background. Use AI for the background only, then place the real trailer from the original photo on top. AI edits of the whole photo changed the tag numbers, chain and decals, even when told not to.
- Compare the result with the original up close before uploading.

### 4. Gather specs and photos for each unit
- **Build sheet:** Find the **"CONFIGURED TRAILER SPECS"** page (Steel or Aluminum Trailer Shop Order). It's usually inside a PDF named `weld inspections`, `qc inspection`, `qc paperwork`, `FINISH INSPECTION` or similar. Some are scans and have to be read visually.
- **VIN worksheet** (same PDFs): model code (e.g. `30EL-FF-AR`), tire size, VIN, and Stock vs. customer name.
- **Lead photo:** The clearest **angled (¾) shot of the whole trailer** goes first, because it becomes the featured image.
- **Photo order after that:** other full-trailer angles → straight front/rear → close-ups last. Shots with heavy glare or people in them go late.

### 5. Enter the trailers in WordPress as drafts
- **Always click Save Draft. Never publish.** Allie reviews and publishes manually.
- Field mapping is below.

### 6. Report back
List each draft (stock, title, photo count, post ID), what was skipped and why, and anything to double-check. Update the website status column in the tracking sheet.

---

## Skip / Ask Rules

| Situation | Action |
|---|---|
| Sheet says Retake Photos = Yes | Skip |
| Drive folder, shop order or VIN sheet names a **customer/company** | **Skip. Never add**, even when it is on the stock list (Allie, confirmed 2026-12-07). Skipped so far: V030 (Superior Asphalt), V226 (Torres Material Transport), V070, V091. |
| Folder has **no CONFIGURED TRAILER SPECS page** | Skip, don't guess specs (V218, V269 this run) |
| No `-web` photos in the folder | Skip and flag |
| 4D equipment trailer (Lo Riser / Lift-a-Load / Wing Jack) | Belongs in **Equipment Trailer Inventory**, not Dump Trailer Inventory. Ask first. |
| Dump bodies (DB####) | Not trailers. Leave off. |
| Inventory-list VIN differs from the paperwork | Trust the **VIN plate photo + paperwork**. The list is often stale. |

---

## Field Mapping (build sheet → WordPress)

| WordPress field | Value / rule |
|---|---|
| **Title** (no stock #) | `{Length}′ {Tub} \| {Frame}`. Steel: `28′ Flat Floor \| Full Frame`, `23′ Half Round \| Quarter Frame`, `45′ Half Round \| Frameless`. Aluminum: `34′ Box \| Aluminum Full Frame`, `24′ Box \| Aluminum Frameless`. Steel tub on aluminum chassis: `30′ Flat Floor \| Aluminum Full Frame` (plain "Full Frame" is also OK). Pintle hitch chassis: `28′ Flat Floor \| Full Frame with Pintle Hitch`. |
| Visibility | Active |
| Status | Available |
| Inventory Type | **New** |
| Stock Number | e.g. `V209` |
| Display pricing | Off (no price) |
| Contact Phone | 708.831.2090 |
| Trailer Images | `-web` photos in the order from step 4 |
| Trailer Material | Body material: Steel / Aluminum |
| Frame Type | Full Frame / Quarter Frame / Frameless |
| Exact Length | ft |
| Length Range | 22-25′ · 26-29′ · 30-33′ · 34-37′ · 38′+ |
| Width | in (96 or 102). Leave blank if not on the build sheet. |
| Color | Paint name without the code, e.g. `Black Gloss`. Aluminum units with no paint: leave blank (older posts say "Polished Aluminum"). |
| Model | Short code, e.g. `30EL`, `23RB`, `34AL` |
| Year | MODEL YEAR on the shop order |
| Geo Spec / Use | Leave blank unless known (Michigan Series, Chicago Series, Asphalt & Paving, Scrap & Demo) |
| Tub Shape | Flat Floor → **Flat Bottom** · Half Round · Box |
| Sidewall Height | in |
| Sidewall Thickness | `3/16"`, `1/4"`, or for aluminum `Smooth Side Double Walled Panels` |
| Floor Thickness | `3/16”`, `1/4”`, `5/16"` |
| Fenders | "Full Length Aluminum Mill" → `Full Mill Aluminum`. Blank if "Not applicable". |
| Rear End | Sloped / Straight |
| Gate Hinge | Top / Side |
| Gate Type | "High Lift/Swing Air Powered" → `High Lift/Swing` · Swing · High Lift (Air) · High Lift Hydraulic |
| Gate Material | Steel / Aluminum |
| Suspension | Air Ride / Single Point Spring |
| Number of Axles | Tandem / Tri-Axle (an Axle C entry counts, including a lift axle) / Quad-Axle |
| Tire Size | From the VIN worksheet, e.g. `11R22.5`, `11R24.5` |
| Tire Type | Chip/Cut Resistant / Shallow Tread Road / Low Profile |
| Outside Wheels | Aluminum / Dura-Bright® (Alcoa Durabrite) / Steel |
| **Landing Gear** | Crank 2-Speed → `2-Speed`. **"Drop Legs Steel" → `Stiff Legs`.** Aluminum drop legs → `Drop Legs Aluminum`. |
| Additional Details | Accessories + lighting + tarp + customer-facing custom requests, comma-separated. e.g. `Trailer Mounted Gate Latch / Bag Dump Control, Midturn Lights, Flip Tarp Support Structure Only, Lift Axle`. |

**Additional Details: leave these out:**
- **Leg material** (no "Steel Drop Legs").
- Internal shop instructions (e.g. "Plumb Axle C like 13.2…").
- Cylinder part numbers.
- Rework or QC notes.

Aluminum units can include `Polished Bulkhead, Galvanized Suspension`, `No Liner`, `Mudflaps in Front of Tandems`, `HD Top Rail`.

---

## WordPress Reference (for Claude)

- Fields are ACF. The taxonomy dropdowns use select2/AJAX, so set them with term IDs:
  - Status: Available `75`
  - Inventory Type: New `72`
  - Material: Steel `115`, Aluminum `114`
  - Frame Type: Full `77`, Quarter `78`, Frameless `79`
  - Length Range: 22-25′ `70`, 26-29′ `69`, 30-33′ `68`, 34-37′ `67`, 38′+ `66`
- Suspension select values are `air` / `single`.
- Gallery upload: **Add to gallery** → Upload files. Upload in order, check that every photo landed (one upload silently dropped on V063 and had to be re-added), then **Select** → **Save Draft**.
- The public site is cached. After changing a live post, use **Clear Site Cache** in the admin bar.

---

## Run Log

### 2026-11-20 (first run)
- **Stock list:** `image (2).png` in Downloads (31 units).
- **Site at the time:** 82 listings.
- **Drafted (14):** V063, V101, V173, V176, V184, V192, V205, V208, V211, V217, V219, V246, V247, V251.
- **V209:** used as the trial; published by Allie.
- **V045:** flipped from Sold → Available.
- **Skipped:**
  - T285 (retake photos)
  - V091 and V070 (customer units)
  - V218 and V269 (no build sheet)
  - V202 (4D equipment trailer)
- **Mark as Sold:** 25 listings that weren't on the list were marked Sold. The duplicate T340 post (4108, `-4-` slug) was archived.
- **Old Sold cleanup:** every listing that was already Sold before this run was archived (Visibility → Archived), **except T119, which always stays live**. That included 7 used Sold listings. After that, Allie had the 10 oldest of the newly Sold listings archived too (T163, T193, T248, T298, T355, T364, T369, T376, T377, T388). **About 15 Sold listings plus T119 stay live.**
- **VIN check:** VIN plates and paperwork were correct for V091 (`…V1017091`) and V218 (`4M9DS2828V1017218`, a 28′). The inventory list was stale for both.

### 2026-12-07 (gap check, photo review, 10 drafts created)
- **Stock list:** `New Stock Trailers Available 20261207.xlsx` in Downloads (41 rows). It now has a **Detailed Specs** column (full build spec string), plus QA Status and Rework Notes. Parse the raw XML because openpyxl fails on its stylesheet.
- **Live site check:** the public REST API `/wp-json/wp/v2/trailer-inventory?per_page=100&page=N` returns every post. The stock # is in the link slug (`…-V246-for-sale`) and the status is in `class_list`.
- **Not on site (19):** T285, V030, V070, V091, V202, V218, V226, V269, V278, V280, V283, V285, V286, V290, V299, V305, V306, V307, V308. Not counted: DB0016 (dump body).
- **Photo resolution:** every new Drive folder holds photos at **683×911** (the same as live listings, so this is normal). Check the size from a Drive tab by loading an `<img>` from `drive.usercontent.google.com/download?id=…&export=view`, or look at the page title of that URL.
- **Photo flags:** V283 has no photos. V278 photos are poor (taken before sunrise, blurry, wet lot, unit in weld rework). V218 is thin. V306 and V290 have sun glare and shadows. **No folder has `-web` tags** except V218 (3) and V269 (4).
- **Allie decisions 12-07:** customer/company-named units stay OFF (V030, V226, V070, V091). Ignore V202 (Lo Riser), DB0016, and T285 for now. 13 units remain on the tracking sheet.
- **Tracking sheet (Dec run):** [Website Inventory Gap – Trailers to Add to WordPress (2026-12-07)](https://docs.google.com/spreadsheets/d/1osH2807XdE5tQfK-q6xy-XufM_UarZjlsWYqmvaKUIw/edit): 13 units with clickable photo-folder links and a "What You Need To Do" column.
- **Drafts created 12-07 (status Draft; Allie reviews and publishes):** V218 → post 5082 (3 photos), V280 → 5086 (5), V285 → 5092 (6), V269 → 5099 (4), V286 → 5104 (6), V299 → 5111 (4), V305 → 5116 (7), V306 → 5124 (5), V307 → 5130 (5), V308 → 5136 (6). Specs came from the stock list's Detailed Specs column. Width 96 and year 2027 were checked against V285's shop order only.
- **Not drafted:** V290 (photos look pink, none tagged), V278 and V283 (need photos).
- **Open flags:** V218 is listed as 28′ but the VIN plate reads 26 ft, so check before publishing. The V299, V305, V307 and V308 photos may predate the paint touch-up (QA showed Rework - Paint).

### 2026-12-21 (gap check only, nothing changed on the site)
- **Stock list:** `New Stock Trailers Available 20261221.xlsx` (48 units). It now has a **Signed SO Date Reserved** column (Excel date serials, e.g. 46371 = Dec 15).
- **Live check:** used the REST API plus the public `/trailers-for-sale/` page. Archived posts still come back from the API, so the public page is the real test of what is live.
- **Not on site, ready to add:** T482 and V296 (both Ready to Ship, Drive folders found, no customer name in the folder title).
- **Not on site, still in QA or rework:** V261, V322, V330, V331 (In QA 1), V293 (Rework - Paint), V323 (Rework - Weld).
- **Not on site, reserved:** V190 (signed SO 12-15).
- **Still parked from 12-07:** V278, V283, V290 (photos). Kept off: V030, V070, V091, V226 (customer units), V202 (Lo Riser), DB0016 (dump body).
- **Live but not on the list (sold):** V063 (post 4977).
- **Live, on the list, signed SO date:** V100, V175, V184, V209, V219, V251. Allie to decide whether these come down.
- **T340:** both posts (4663 and 4108) still come back from the API. Only one shows publicly, so 4108 looks archived.
- **V261 drafted 12-21 (Allie asked for this one only):** post **5169**, titled "28′ Flat Floor | Full Frame Lead Trailer with Pintle Hitch" (Allie wants lead trailers named as lead trailers), 6 photos (Allie's DNGs IMG_6426–6431 from Downloads, converted to 1600px JPG). V261 is the 28′ quad "MI train lead" (model 28EL701-1). Specs came from Nick's customer quote **Q15873 Rev 4**, forwarded by Brian on 12-21. That quote replaces the stock list's suspension line: Reyco tri-spring on A/B/C, air-ride lift on D. **Suspension Type was left blank** because the field only offers Air Ride or Single Point. No price was entered. The stock list still shows V261 as In QA 1.

### 2026-12-22 (rental statuses)
- **Rental list:** `Rentals Inventory 20261222.xlsx` in Downloads (11 available units). Rentals live in WordPress under **Dump Trailer Rentals** (post type `trailers-for-rent`); status is Available or Rented.
- **Changed:** T163 (post 4705) from Available to Rented. It is not on the available list.
- **Already correct (Available):** R329, S099, S338, T067, T158, TR178.
- **On the list, not on the website:** SR016, BR009, T130, T247. BR009 is a Lo Riser, so it belongs in Equipment Trailer Rentals, which is empty.
- **TS191 (post 3864):** Available to Rented. Allie confirmed it is rented. It is missing from the Acumatica exports, so check it by hand each time.
- **T357 (post 5144):** Available to Rented. It is still out of service (axle recall), and Rented is the only not-available status. Flip it back when it returns to service.
- **T130 and T247:** no meeting note, transcript or email found says either was totaled or damaged. Christine's 7/4 email said both were ready to list online.
- **Rental drafts created (Allie reviews and publishes):**
  - T130: post **5176**, "23' Half Round | Quarter Frame | 2026 MTM", Illinois, 6 photos.
  - TR247 (T247 in the export and in Drive): post **5183**, "23' Flat Floor | Quarter Frame | 2026 MTM", Mississippi, 4 photos.
- **Rental term IDs:** Status Available `110`, Rented `111`. Location Illinois `113`, Mississippi `117`. Material, frame and length use the same IDs as inventory.
- **Published by Allie 12/22:** T130 and TR247.
- **Full fleet review (32-unit export vs all listings), fixed live:**
  - TR178 and R330: location changed from Rhode Island to Mississippi
  - S099: tub shape changed to Half Round
  - VR187: length 226 changed to 26
  - R076: length 38 changed to 40
  - R055: axles changed to Quad-Axle
  - S253: year and title changed to 2025
  - TR360: gate changed to High Lift (Air)
  - S264: archived (10/27 rental meeting: remove from inventory)
- **SR016:** post **5188**, published by Allie 12/22, "23' Half Round | Quarter Frame | 2025 MTM", Illinois, 3 photos. Photos and build sheet are in Drive under `S016` (VIN matches). Width and gate hinge left blank (not on the build sheet).
- **T263:** post **5192**, published by Allie 12/22, "23' Half Round | Quarter Frame | 2026 MTM", Rented, Illinois, 2 photos (IMG_7524 and IMG_7534 on an outdoor lot background). Tarp is listed as Manual Cable Tarp: the export and the QC sheet both say so, and the build sheet's "Flip Tarp Support Structure only" is outdated.
- **Still missing:** BR009 (no photos).
- **Sidewall thickness bug:** public rental pages show "Array" instead of the value (seen on T263, TR178, VR187). The WordPress entries are correct. Allie flagged it to Cultivate 12/22; recheck those pages once they fix it.
- **TS191 is in Rhode Island** (Ken confirmed in the 12/22 rental meeting). The site is correct; the export's Kewanee location is wrong. Do not change it.
- **Location mismatch:** R055 is at Manfredi's in Wingdale, NY; the site has no New York location.
- **The full fleet export is the source of truth** for rental status and location, even when the renter name is blank. Exception: anything Ken or Allie confirms overrides it (TS191).

### 2026-12-23 (sidewall "Array" bug fixed, checked against build sheets)
- **Fix:** Cultivate fixed the "Array" bug on 12/23. All 33 rental pages loaded and none show "Array".
- **Build sheet check:** 18 rental pages show a sidewall thickness. 17 match the build sheet: S155, S179, S264, SR016, T067, T130, T158, T163, T251, T263, T357, TR178, TR247, TR388, TR473, TS191, VR187.
- **S338 does not match:** the site says "Smooth Side Double Walled Panels". The build sheet says "Welded Panels with 3/16" Inside Sheet". Allie to decide.
- **S179:** floor thickness is missing on the site. The build sheet says 1/4".
- **For-sale listings:** the bug affected these too. All 69 public listings (including Sold) loaded and none show "Array". 51 show a sidewall thickness, and 50 match the build sheet for both sidewall and floor.
- **No build sheet to check:** the used 2024 Gallegos (1942), listed at 3/16".
- **Used MTM listings with no thickness on the site, values from the build sheet (sidewall / floor):**
  - 17029, 17049, 17077, 17119 (all 2025) and 17128 (2024): 3/16" / 1/4"
  - 17139 (2025): 1/4" / 1/4"
  - 17224 (2026 aluminum): Smooth Side Double Walled Panels / 1/4"
- **V218:** the build sheet says "Full Frame with Pintle Hitch" and 28'. The site title says only "Full Frame".
