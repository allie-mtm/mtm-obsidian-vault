---
type: project
status: active
created: 2026-11-24
project: 2027 Strategic Planning
area: "[[02 - Areas/Leadership & Strategy]]"
tags: [fact-base, configurator, xait, specs, geo]
related:
  - "[[Fact Base/README]]"
  - "[[2026-10-20 GA4, CRO & GEO — Master Project Plan]]"
---

# Configurator Option Export — Review (Q4 2026)

**Source:** Daniel Klumpp (IT), first quarterly export. Drive folder: https://drive.google.com/drive/u/0/folders/1MIp0mBBlNYzHnxb4hLzfke4KBUCSxTFV
**Contents:** `MTM End Dump Option Catalog.xlsx` + `csv/` (README, Models, Options, Choices, Rules, Standard_features). Configurator data as of Nov 20, 2026 8:02 AM CT. Pulled from Xait CPQ "End-Dump Trailer" item, IT's nightly copy, no hand-typing.

## Status
- **Done:** first export delivered (Daniel, 2026-11-20). Reviewed 2026-11-24.
- **Not started:** loading it into the fact base (`~/mtm-ai-dept/knowledge/`). Waiting on Allie's go.
- **Waiting on Daniel:** answers to the questions below (model code, other Xait items, quarterly format).

## What's in it
- **Models (64 rows):** every buildable end dump combo — body material × tub × chassis × frame × length — with width, axle setups, sidewall heights, floor/sidewall thickness, fenders, landing gear, suspension, and what's auto-included.
- **Options (93), Choices (199):** every option in configurator order, input type, default, steel/aluminum. "Currently offered" flags 4 dead choices (3mm sidewall, 3/8" floor, 1/4"+3/8" rear floor, aluminum drop legs).
- **Rules (388):** compatibility logic. Accurate but hard to read; order and fallback rows matter.
- **Standard features:** the list printed on every quote (Hyva hoist, ABS DOT brakes, LED, 4+center mudflaps, ladders; steel adds D-rings + safety light pockets; aluminum adds polished sidewalls/tailgate, 2 towing hooks).
- **Left out on purpose:** prices, part numbers, BOMs, financing/trade-in. **Not stored in the configurator:** empty weight, payload, cubic yards, option descriptions.

## Verdict
Strong first export. Machine-generated, documented, exclusions stated, dead choices flagged. It becomes the authority on **"can this be configured today."** It is not proof of what's published, sold, or quoted as a custom build, so conflicts with the site/spec sheets still go to an SME.

## Open fact-base conflicts it answers (README "Cross-file conflicts")
- **#17, 28-ft quad:** configurable (steel full frame 28' offers Quad).
- **#17, spread axles:** configurable — 8'5" at 28–34' full frame, 10'2" at 36'+, 8'6" on steel frameless.
- **#17, mechanical spring suspension:** **not in the configurator.** Axles A&B offer only Air Ride or Single Point. Either it's quote-only or the "mechanical" option is Single Point. SME question.
- **#17, aluminum frameless 22/28/32:** not configurable. Aluminum frameless = 24', 36', 39' only.
- **#10, hybrid (steel tub on aluminum full frame):** half-round steel on aluminum frame at 23, 26, 28, 30'. Sidewalls **48" and 56"** (48" only at 23'). The "48 and 54" figure in weights-and-specs is wrong per the configurator. No 36' (Hansen) hybrid in the configurator.
- **#6, 102"-wide aluminum:** only 38' full frame and 39' frameless. **36' frameless is 96" only**, which contradicts the 10/5 sales meeting ("102 at 36' and 39'").

## New conflicts with published/site copy (need SME before copy changes)
- **Aluminum frameless:** site "60–72" walls"; configurator 54–60" at 24', 60–78" at 36'/39'.
- **Aluminum full frame:** site "26'–38'"; configurator also builds 24' FF. Site walls "60–78"; 24/26' FF are 54/60".
- **Aluminum quarter frame:** site "54–60" walls"; 28/30' are 60/66".
- **Steel quarter frame:** Geo cheat sheet "56–62" walls"; 62" isn't a choice anywhere. Steel QF 23–30' = 56" only.
- **39' farmer spec (48/54" walls):** not configurable — still pipeline.
- **Texas frameless half-round steel (28–38', 42–54"):** not configurable. Steel frameless exists only at 40/42/45' (scrap heights 66–100").

## Scope decisions (Allie, 2026-11-24)
- **No weights from this data.** Weights stay out of the configurator export; nothing is joined to Acumatica.
- **End dumps only.** 4D isn't configurable in Xait and won't be for a while; that's why the [[4D quote builder]] was built.

## Ask for Daniel
- **Quarterly format.** Keep file names, columns and Option IDs stable. Mark removed models "Retired" instead of deleting rows. A "changes since last export" sheet would make the quarterly refresh much easier.

## Handling notes for the fact base
- Load Models + Options + Choices + Standard features as the primary source. Use Rules only to answer "can I get X with Y."
- Internal only, not for copy: Option IDs, choice codes, paint part numbers. Brand names (Hyva, Roll Rite, Cramaro, Aero, Alcoa) follow the spec-sheet rule ("OEM parts may change").
- Tag source as `[src: Xait configurator export 2026-11-20]`.
