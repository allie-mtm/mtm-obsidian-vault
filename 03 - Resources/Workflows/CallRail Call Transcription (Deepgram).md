---
type: workflow
status: done
created: 2026-12-18
last_confirmed: 2026-11-17
tags: [callrail, transcripts, deepgram, voice-of-customer, geo, aeo]
---

# CallRail Call Transcription (Deepgram)

**Purpose:** Turns CallRail call recordings into verbatim transcripts, so the GEO/AEO factbase has real customer language. Fills the gap flagged in `03 - Resources/Copy Library/Voice of Customer — Call Transcript Mining.md`.

**Status (2026-11-17):** Full run DONE. Next step is moving the output folder to the shared drive (Allie).

## Source recordings

| Fact | Value |
|---|---|
| Started | 2026-11-17 |
| Recordings | 6,890 CallRail MP3s |
| Format | Mono, 64 kbps |
| Date range | Apr 2025 to Oct 2026 |
| Length | About 304 hours |
| Location | `~/Downloads/YYYY-MM Recordings/` (renamed from EXP… folders) |
| Original zips | Still in Downloads |

## Where everything lives

| Piece | Path |
|---|---|
| Transcription script | `~/mtm-call-transcripts/transcribe.py` |
| Monthly file builder (free, local) | `~/mtm-call-transcripts/build_monthly.py` |
| Deepgram key | `~/.deepgram_key` (chmod 600, no billing scope) |
| 50-call test output | `~/Desktop/Guides & Reference/Call Transcript Test/` |
| Full output | `~/Desktop/CallRail Transcripts/` (txt, json/, summary.csv) |
| Monthly files | `CallRail Transcripts YYYY-MM.md` (19 Dialpad-style files) |
| Call log used by the builder | `_CallRail call log - MTM Trailers 2025-04 to 2026-10.csv` |

## Engine and settings

| Setting | Value |
|---|---|
| Engine | Deepgram Nova-3 |
| Credit | Allie's free $200 Deepgram credit |
| Options | detect_language, diarize, smart_format, mip_opt_out |
| Keyterms | 45 |

### Competitor keyterms (Allie's list)

- Mac
- East
- Clement
- Brazos
- Coras
- Dierzen
- Armor-Lite
- Alko
- Travis
- Trailstar

Allie dropped Uptime Protection and Pathway to Ownership from the keyterms.

### Post-fixes applied to transcripts

| Heard as | Fixed to |
|---|---|
| in/indom | end dump |
| low riser | Lo Riser |
| lift to load | Lift-a-Load |

## Results (2026-11-17)

| Fact | Value |
|---|---|
| Transcripts | 4,572 (all calls 30 seconds or longer, plus the 50 test calls) |
| Errors | 0 |
| Credit used, full run | About $98 |
| Credit used, 50-call test | About $1.40 |
| English | 4,385 |
| Spanish | 184 |
| Misdetected as French or Italian | 3 |
| Near-empty | 22 |
| Cherry Tree Kitchens calls in the set | 1,031 (matched by CAL id to the CallRail export) |
| MTM Trailers calls | 3,541 |

## Agent numbers

| Number | Who |
|---|---|
| 309-714-9684 | Eduardo |
| 309-854-2819 | Bryan Byers |
| 860-428-0385 | Bob Nason |
| 309-945-7938 | Drake Stevens |
| 309-883-7856 | Carl |
| 309-883-7402 | Ken (from Dialpad) |
| 708-831-2090 | Main line |

- Ignore 309-945-3938 and 224-223-4275 (Allie).
- A "Brian/Bryan" self-ID in a call means Bryan Byers.

## Rules

- No retesting on paid credits. Allie: "do not retest and waste my credits."
- Validate fixes offline: re-render from the saved JSON and unit-test the cleanup.
- Ask Allie before any spend beyond the agreed run.
- Format cleanup only. No HubSpot enrichment.
- Keep customer names.
- Cherry Tree Kitchens calls are excluded from MTM Trailers work.
