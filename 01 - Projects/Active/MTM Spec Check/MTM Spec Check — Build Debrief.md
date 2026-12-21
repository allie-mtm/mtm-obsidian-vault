---
type: project
created: 2026-12-10
tags: [app, engineering, sales, claude]
---

# MTM Spec Check — Build Debrief

Sales types a spec question; the app answers only from engineering's Top Level Drawings and shows the section of the print with the value outlined in red. Purpose: sales checks the app before asking engineering.

## Status

| Item | State |
|---|---|
| Version | v1 built 2026-12-10, not deployed |
| Hold | Paused 2026-12-10 until MJ approves the Claude API budget |
| Source | `~/Desktop/mtm-spec-check/` |
| Planned URL | https://mtm-spec-check.pages.dev (log at `/log`) |
| Prints loaded (local preview) | 28, from Shared drive Engineering / ProductionCAD / Top Level Drawings |
| Chat space | "MTM Spec Check - Engineering" (Allie only; Joel to be added later) |
| Claude API key | Not created yet |
| Print sync schedule | Not set up; runs on request |

## Decisions (Allie, 2026-12-10)

- Rep never picks a print or variant. If several prints fit, the app answers for each.
- Answers come only from the prints. No warning labels for Prelim or Customer Drawing files.
- Everything in the folder counts as engineering-approved. Top-level prints only.
- Internal only. One shared team password. Reps pick their name; every question is logged.
- Name list: Bob, Brian, Bryan, Carl, Ken, Drake, Eduardo, Other.
- "Send to engineering" posts to the Chat space.
- Joel is not sent test questions; testing is done against the prints.

## How it works

1. **Sync:** `ingest/ingest.py` renders each sheet and records every piece of text with its position, then uploads to the app. New revision replaces old; removed prints switch off.
2. **Ask:** three Claude steps: match the question to prints, pick the sheets, read the sheets.
3. **Proof:** Claude must point to the exact text on the sheet. If the cited text isn't really there, no answer is shown.
4. **Log:** `/log` shows who asked what, the answer, right/wrong votes, and what was sent to engineering. The file-name code key and name list are edited there.

## Testing so far (2026-12-10)

Run without a Claude API key, using stand-in Claude readers on the app's exact prompts. Not yet run through the live API.

| Test | Result |
|---|---|
| Matching questions to prints | 7 of 7 correct, including "no 34' frameless on file" |
| 39' AL frameless, kingpin setback | 16.18, labeled on print |
| 40' RB 102x72 frameless air ride, kingpin setback | 28.38, medium confidence: print doesn't label the kingpin |
| 34' EL full frame, overall height | 122.06 / 128.06 / 134.06 by tub size |
| 28' AL full frame, frame length + landing gear | 324.00 frame; legs 103.75 behind kingpin |
| 36' AL frameless, payload | Correctly "not on the print" |
| 30' AL quarter frame, suspension options | "Not found" in the test; code key now passed to the reader, needs a re-test |

## File-name code key (Joel, 2026-12-10)

| Group | Codes |
|---|---|
| Tub shape / material | AL = aluminum box · EL = steel elliptical (flat floor) · RB = steel round bottom (half round) |
| Frame type | FF = full frame · FL = frameless · QF = quarter frame |
| Suspension | AR = air ride · SP = single point (spring) |
| Gate type | HL = high lift · BD = barn door (side swing) · SG = swing gate · CG = combination / 2-way |
| Rear slope | SB = straight (square) back · SL = sloped back |
| Axles | Tri = 3 · Quad = 4 · neither = tandem |
| 102x72 | Outside box width x sidewall height, inches |
| (II) | Scrap trailer generation; ignored |

Built into v1 as the app's starting notes.

## Cost (estimate, not measured)

About 33 cents per question on v1 with Claude Opus 5.5.

| Step | Approx. cost |
|---|---|
| Match the question to prints | 2–3 cents |
| Pick the sheet | 5–6 cents |
| Read one sheet at full resolution (6 tiles) | 13–15 cents |
| Claude's reasoning and answer | about 10 cents |

| Questions per workday | Per month (21 workdays) |
|---|---|
| 5 | about $35 |
| 20 | about $140 |
| 50 | about $350 |

- A question that fits several variants repeats the sheet steps per print: 60 cents to $1.
- Off-topic questions stop at step 1: 2–3 cents.
- Cloudflare hosting expected to stay on free tiers.

## Planned next, not built (pending MJ)

| Item | What it does |
|---|---|
| Per-rep daily limit | Suggested 15 questions per name per day |
| Monthly budget ceiling | App stops at a set dollar amount; Chat alert at 75%. Suggested $50 for the pilot |
| Answer memory | Repeat question on the same print revision costs nothing |
| Per-rep counts on the log | Questions and estimated dollars by name |
| Fact sheets (after pilot) | Each print read once at sync; most questions answered from text for a few cents |

## Alternative considered: ask inside Claude on the Team plan

- Shared Claude Project holding fact sheets, with links that open the print section in the app as a viewer.
- $0 per question if all reps have Team seats.
- Loses the who-asked-what log and the enforced "no answer without proof" guard.
- Allie's call 2026-12-10: stay with the Claude API route.

## Open items

- File `_40ft_RB_102x66_FL_AR_BD_SB_RevA.pdf` is named 102x66 but its sheet lettering says 102X72. Ask Joel which is right.
- Print sync: Google Apps Script can't render prints, so the sync runs on the Mac. Decide whether to schedule it.
- MJ approval of the API budget (section in the 2026-12-15 Marketing Management note).
- Claude API account and key, then deploy (DEPLOY.md).
- Re-run the test questions through the live API after deploy and record real cost per question (estimate: 25 to 40 cents).

## Version history

- **v1 (2026-12-10):** first build. Ask screen, print viewer with outlined values, name picker, feedback, send to engineering, log page, print sync.
