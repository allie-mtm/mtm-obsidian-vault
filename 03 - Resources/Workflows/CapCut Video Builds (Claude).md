---
type: workflow
created: 2026-12-04
status: working (first teaser built 2026-12-04)
---

# CapCut Video Builds (Claude)

Claude builds **CapCut desktop drafts** directly. The draft opens in CapCut with clips, trims, transitions, effects, music and text already placed. Allie reviews it and exports. Claude can't drive the CapCut *web* editor reliably: drags don't register and uploads are flaky.

## How it works
- Tool: **VectCutAPI** (open source, github.com/sun-guannan/VectCutAPI), installed at `~/mtm-capcut/VectCutAPI`
- Python 3.9 venv at `~/mtm-capcut/venv`. One file was patched for 3.9 (`add_text_impl.py`, future-annotations line).
- ffmpeg/ffprobe are symlinks in `~/mtm-capcut/bin` → CapCut.app's bundled binaries. No Homebrew.
- Registered in Claude Code as user MCP server **`capcut`** (`~/mtm-capcut/run-mcp.sh`). Tools: create_draft, add_video, add_audio, add_text, add_effect, add_video_keyframe, save_draft, etc.
- Drafts are written to `~/Movies/CapCut/User Data/Projects/com.lveditor.draft/`. **Quit CapCut (Cmd+Q) and reopen to see new drafts.**
- Uploads are OFF (no config.json, `IS_UPLOAD_DRAFT=False`), so nothing leaves the Mac.
- **Never rebuild over an existing draft.** Once CapCut has opened a draft, overwriting its folder leaves CapCut's saved copy out of sync and the draft won't open. Always save under a new name (v2, v3...); the script now refuses to overwrite.
- After saving, the folder must be renamed and `draft_meta_info.json` fixed, because the template carries the original author's paths. `~/mtm-capcut/build_2904.py` does this and is the reference script.

- **Don't use the tool's scene effects (Camera_Shake, Mini_Zoom, etc.).** Their catalog is old, and CapCut 9.9 renders them as a black screen, which also blocks export. Do punch-ins and shakes with native keyframes (`add_video_keyframe`: uniform_scale / position_x). Transitions (Horizontal_Blur, Pull_in) are fine.
- Give each incoming clip at least 0.3s of head room before its in-point, or the transition gets squeezed.

## Footage prep
- iPhone clips are 4K HEVC with rotation metadata. Convert them to 1080x1920 H.264 first (CapCut's ffmpeg: `h264_videotoolbox`) and keep them in `~/Movies/<project>/`. Don't use /tmp.
- Check the contents first with a 1-frame-per-second contact sheet. Cut every bar of the music (`~/mtm-capcut/beats.py` estimates BPM and onsets).

## Music
- Claude picks the track. Use Pixabay Music (Pixabay Content License covers commercial social use).
- **Skip tracks marked "Content ID Registered"**, since IG/YT can flag them.

## Builds
- 2026-12-04: **2904 Quad - Teaser** (6 clips, 14.4s, 129-BPM trap cue by Farran_Ez, whip-blur transitions, keyframe punch-ins). v1/v2 had a black screen from scene effects; **v3** is the fixed one. Line: "Spot anything different on this build? Tell us what you see." (Allie's wording). Specs are embargoed until the official release, so the teaser gives nothing away.
- 2026-12-10: **Color Lineup - v1** (14 beat cuts, 15.3s, "Hip Hop - Upbeat" by MusicForPeople, 117 BPM) and **Paint Booth - v1** (7 cuts, 15.6s, "Hip-Hop (No Copyright)" by MiroMaxMusic, 108 BPM). Evergreen organic posts for TikTok, Shorts and Reels, with no promo CTA. Lines (Allie's picks from ChatGPT options): "Whoever said end dumps had to be boring?" and "Subtle wasn't on the work order." Footage comes from the iCloud album pull (`~/Desktop/Social Video Library`). Clips and specs are in `~/Movies/MTM-Social-Shorts/`.

## Spec-driven builder (since 2026-12-10)
`~/mtm-capcut/build_social.py <spec.json>` reads a JSON spec (project, beat, music, music_offset, line, cuts = [clip, in-point, beats, transition], punch indexes) and builds the draft. It trims the music with a 0.6s fade-out and refuses to overwrite an existing project. Example specs are in `~/Movies/MTM-Social-Shorts/specs/`. Clip prep script: `~/Movies/MTM-Social-Shorts/prep.sh`.
- 2026-12-10 batch 2 (for scheduling). Each video has its own structure, transitions and track. All tracks are from Pixabay and not Content ID registered.

| Draft | Length | Line (Allie's pick) | Edit style | Track |
|---|---|---|---|---|
| **Rolling Out - v1** | 14.5s | "These MTMs have some hauling to do." | Hard cuts on the rock drop | "Rock" by JonasBlakewood |
| **Paving - v1** | 15.3s | "This is what we build them for." | Long takes with slow push-ins and a Pull_Out | "Kansas Country Rock" by NickPanek |
| **Loading Up - v1** | 14.6s | "How many loads are you hauling a day?" | 2x speed, Slide transitions | "Retro Funky Groove" by BombinSound |
| **Which One - v1** | 13.4s | "Top or bottom, which are you hauling?" | Split screen, White_Flash between rounds, text on the divider | "Quirky" by MaksymMalko |
| **Lined Up - v1** | 15.9s | "These bad boys need something to haul" | One tracking shot plus a Mix dissolve | "Ambient Lofi Cinematic" by alex-morgan |
| **Hero - v1** | 14.1s | "Big, red, and ready to get haulin'." | Single 0.6x slow-motion orbit with a push-in | "Epic Cinematic" by AtlasAudio |
| **From Above - v1** | 17.9s | "Out here is where MTMs earn their keep." | Drone shots, Dissolve_II, push-ins | "Eternal Bliss" by Jeremusic70 |

  - Text defaults to font_size 17 at y 0.65, per Allie's v1 edits.
  - The ChatGPT copy that worked was anchored to MTM's top TikTok captions ("These bad boys…", "ready for some serious work") with no puns or wordplay.
  - Gotchas:
    - The builder needs CapCut's ffmpeg on PATH (now set inside build_social.py).
    - DJI D-Log M 10-bit clips need `format=yuv420p` before any color filter, or the output is black.
    - CapCut's ffmpeg has no `eq` filter. Use curves and hue instead.

- 2026-12-10 batch 3. Footage is from the Drive Assets folder (Sales & Marketing › MTM Marketing › Assets › B Roll Vertical Footage), not the iCloud album.

| Draft | Length | Line | Footage | Track |
|---|---|---|---|---|
| **Fleet Pickup Day - v1** | 19.5s | "Now that's what we call pickup day." | 2026-02-20, IMG_1467–1515: crew in the plant, hook-up, bodies raising, whole row up, convoy out | "Stomp Drum Percussion - Power Up" by BombinSound |
| **Photo Day BTS - v1** | 17.6s | "Whatever it takes to get the shot." | 2025-08-07, IMG_7357–7433: photographer at the red body, plate roller, crane, welder sparks, outdoor lineup | "UK Drill Trap" by Bransboynd, starts at the 14.56s drop |

  - Line options came from ChatGPT using Allie's picked-voice examples. Allie hasn't approved the lines yet.
  - Both are hard cuts on the beat with punch-ins.
