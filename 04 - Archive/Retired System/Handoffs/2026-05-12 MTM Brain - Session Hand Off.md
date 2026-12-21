# MTM Brain — Session Handoff

**Date:** May 12, 2026 **Session focus:** Plugin setup, core templates, `.claude/` folder, `CRITICAL_FACTS.md` **Pick up from:** Tomorrow morning's homework (verification + Inbox Entry rebuild + template testing + git commit)

---

## What Was Completed This Session

- ✅ Daily Notes plugin configured — default location pointed at `00 - Daily/`, date format `YYYY-MM-DD`
- ✅ Templater updated (already installed from initial setup) — template folder location confirmed at `_Templates`
- ✅ Dataview installed and enabled
- ✅ Cleaned out unused legacy templates from `_Templates/` (kept Inbox Entry — wired to `Cmd+Shift+I` shortcut)
- ✅ Built three core templates: Meeting Note, Project, Atomic Note (all using Templater syntax for date and title injection)
- ✅ Created `.claude/` folder at vault root via terminal (`mkdir`)
- ✅ Wrote and saved `CRITICAL_FACTS.md` at vault root — always-loaded agent context (~500 tokens, option B from planning conversation)

---

## Current Vault State

```
MTM Trailers/
├── CLAUDE.md                  ← agent constitution (from prior session)
├── CRITICAL_FACTS.md          ← NEW — always-loaded context
├── Welcome.md
├── .claude/                   ← NEW — empty, ready for kepano skills (next session)
├── _Attachments/
├── _Claude/
├── _Granola Inbox/
├── _Meta/
├── _Templates/
│   ├── Atomic Note            ← NEW
│   ├── Inbox Entry            ← kept (wired to Cmd+Shift+I)
│   ├── Meeting Note           ← NEW
│   └── Project                ← NEW
├── 00 - Daily/
├── 01 - Projects/
├── 02 - Areas/
├── 03 - Resources/
└── 04 - Archive/
```

---

## Tomorrow Morning — Homework (in priority order)

### 1. Verify `CRITICAL_FACTS.md` loads correctly (5 min)

Open Claude Code in the vault:

```
cd "/Users/allie-mtm/Desktop/MTM Trailers" && claude
```

Test prompt:

> "Who are MTM's sales reps and who do I route rental inquiries to?"

**Pass:** Claude answers directly without lookup (Bob Nason, Bryan Byers, Carl Puetz, Eduardo Benitez; rentals → Ken Mecum). **Fail:** Claude asks or guesses → `CRITICAL_FACTS.md` isn't being loaded. Needs to be wired into `CLAUDE.md` with a load directive.

### 2. Rebuild Inbox Entry template (10 min)

Open `_Templates/Inbox Entry` and update it to match the new frontmatter convention used in the three templates built today:

- `type`, `status`, `created`, `tags` at minimum

**Do not delete or rename** — `Cmd+Shift+I` shortcut depends on this exact file existing at this exact path.

### 3. Test all four templates end-to-end (10 min)

Create one real note from each template:

- Meeting Note — for next actual meeting
- Project — for something currently active
- Atomic Note — for any idea
- Inbox Entry — via `Cmd+Shift+I`

**Pass:** `<% tp.date.now("YYYY-MM-DD") %>` and `<% tp.file.title %>` resolve to actual values (today's date, the note title). **Fail:** Raw `<% ... %>` text shows up → Templater isn't firing on the template. Check Templater settings → "Trigger Templater on new file creation" should be on, and the template folder should be `_Templates`.

### 4. Commit to git (5 min)

```
cd "/Users/allie-mtm/Desktop/MTM Trailers"
git add .
git commit -m "Add CRITICAL_FACTS, core templates, .claude folder"
git push
```

---

## Carry Forward — Next Working Session

Not homework. Flagging so nothing gets lost.

|Item|Notes|
|---|---|
|Verify `kepano/obsidian-skills` repo exists|Flagged at start of today's session — `git clone` URL never validated. If repo doesn't exist, design `.claude/` contents manually.|
|Build hard-rules update automation|Manual trigger first (`add hard rule: ...` appends to CRITICAL_FACTS), scheduled review layer later. Never auto-write rules without approval.|
|Copy delivery workflow design|Per-campaign Google Sheets + Obsidian index doc at `02 - Areas/Paid Media/Copy Sheets Index.md`. Confirm with Merve and Yeddah how they actually consume copy before locking in.|
|`.obsidian/workspace.json` → `.gitignore`|Caused branch switch conflict in prior session. Add to `.gitignore` to prevent future friction.|
|Granola enrichment workflow|Auto (GitHub Action) vs. manual (`/processinbox`). Prior session recommended manual first. Still open.|
|Build `_Meta/README.md`|Master agent orientation file. Describes every folder, note type, naming convention, what agent can/can't do automatically.|

---

## Key Decisions Made This Session

- **CRITICAL_FACTS scope:** Option B (~500 tokens, not the 100-token target from prior handoff). Modern context windows handle it; hard copy rules are worth never forgetting.
- **MTM Trailers vs. MTM Built:** Brand is always "MTM Trailers." mtmbuilt.com is the corporate workspace domain (future-proofed for scale beyond trailers). Treat it as email infrastructure, not brand reference.
- **Default CTA:** "Request a Quote" (updated from earlier "direct unless specified").
- **Pathway to Ownership:** Never conflate with rent-to-own (specifically — earlier wording was "never conflate with rentals," corrected).
- **Working style note in CRITICAL_FACTS:** Encoded Allie's skill profile — intermediate Obsidian, developing CLI/git, upward trajectory. Explain terminal/git when used, don't over-explain Obsidian or marketing tools.

---

## Skill Note (Carry Forward)

Allie absorbed Unix conventions (silent success, hidden dotfiles) in one exchange today. Process discipline is strong — stayed locked in for ~1 hour, asked clarifying questions at the right moments, didn't fake comprehension. Bottleneck is reps with terminal and git mental model, not intelligence or instinct. Estimated 3–6 months from self-sufficient Claude Code agentic workflows at current pace.

---

_Generated May 12, 2026 · MTM Trailers Setup Session 2_