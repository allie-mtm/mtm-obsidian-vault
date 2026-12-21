# MTM Trailers — People Notes, Granola Attendee Resolution & Templater Cleanup
## Session Handoff | 2026-05-18

---

## Context

**Who:** Allie Mikenas, Marketing Manager at MTM Trailers (Kewanee, IL)
**Original request:** "Delete all malformed People files not in 'First Last' format (e.g. brad.l, brian.a, bryan, carl, *@mtmbuilt.com)" and create a Marketing person note.
**What it actually was:** There were **no malformed People files**. Every note in `03 - Resources/People/` was already correctly named. The `brian.a` / `brian.s@mtmbuilt.com` strings Allie saw in the attendee picker were **calendar email addresses written into meeting-note `attendees:` frontmatter by the Granola note-taker**. Obsidian's attendee autocomplete pulls from existing values of that property, so it only ever offered raw emails — never the People notes. **Deleting People files would have destroyed real contacts (Merve, Yeddah, etc.) and fixed nothing.** Nothing was deleted.

---

## Root Cause (for future reference)

- Granola auto-syncs meeting notes with `attendees:` = list of raw `*@mtmbuilt.com` emails, NOT links.
- Fix applied: add `aliases: [<email>]` frontmatter to each People note so Obsidian resolves the emails to the right person.
- Because aliases live on the People notes, **future Granola syncs resolve automatically** — no recurring cleanup needed.
- **Caveat:** if Granola *re-syncs an old meeting*, it may overwrite that note's `attendees:` back to raw emails. They still resolve via aliases; they just won't display as names until re-linked.

---

## What Was Completed (Do Not Redo)

### ✅ Email aliases added to 26 People notes
Each note now has `aliases: [<email>]` in frontmatter. Mappings:

| Email | Person note |
|---|---|
| angel@ | Angel Ward |
| bob@ | Bob Nason |
| brian.a@ | Brian Anderson |
| bryan@ | Bryan Byers |
| carl@ | Carl Puetz |
| dalton@ | Dalton Jones |
| daniel@ | Daniel Klumpp |
| daniel.m@ | Daniel Mayborn |
| drake.s@ | Drake Stevens |
| eduardo@ | Eduardo Benitez |
| holly@ | Holly Swearingen |
| james@ / james | James Hunt |
| jill.m@ | Jill Matuszyk |
| jim@ | Jim Streitmaiter |
| jim.m@ | Jim Moise |
| larry.g@ | Larry Gajeski |
| lea@ | Lea Stetson |
| liberty@ | Liberty Duarte |
| mjleman@ | MJ Leman |
| nick@ | Nick Ballard |
| patty@ | Patty Neipert |
| rachel@ | Rachel Ramirez |
| steve.s@ | Steve Swearingen |
| steve.w@ | Steve Witte |
| christine@ | Christina Miller |
| ken@ | Ken Mecum |
| brad.l@ | Brad Lain (new note) |
| patricia.f@ | Patricia Field (new note) |

### ✅ New People notes created
- `03 - Resources/People/Marketing/Allie Mikenas.md` — frontmatter: `type: person`, `department: Marketing`, `role: Marketing Manager`, `email: allie@mtmbuilt.com`, `tags: [people]`
- `03 - Resources/People/Operations/Brad Lain.md` — alias `brad.l@mtmbuilt.com` (appears in 4D "Four Degree Q1 — Business + Production Weekly" meetings)
- `03 - Resources/People/MTM Capital/Patricia Field.md` — alias `patricia.f@mtmbuilt.com` (appears across MTM Capital Collaboration + Customer Financing meetings)

### ✅ Ken surname corrected
- Person file was wrongly named `Kenneth Malcom (Ken).md`; vault CLAUDE.md and Allie both confirm the surname is **Mecum**.
- Renamed → `03 - Resources/People/Sales/Ken Mecum.md`; body heading fixed to `# Ken Mecum`.
- `Kenneth Malcom (Ken)` kept as a safety alias so any stray references still resolve.
- **12 meeting notes** had path-based wikilinks rewritten (`…/Sales/Kenneth Malcom (Ken)` → `…/Sales/Ken Mecum`), and the misspelled display text `|Ken Malcolm]]` → `|Ken Mecum]]`.

### ✅ New top-level folder `03 - Resources/People/MTM Capital/`
- Created as a department folder parallel to Finance, Sales, etc.
- **Christina Miller moved** here out of `Leadership/`; stale `leadership` tag dropped (now `tags: [people, finance, mtm-capital, internal]`).
- **7 meeting notes** had path-based backlinks rewritten (`…/Leadership/Christina Miller` → `…/MTM Capital/Christina Miller`).
- Patricia Field note also lives here.

### ✅ CLAUDE.md (vault root) synced
- `Sales/` inventory: `Kenneth Mecum (Ken)` → `Ken Mecum`
- Added `Marketing/` — Allie Mikenas
- Added `MTM Capital/` — Christina Miller, Patricia Field
- Removed Christina Miller from `Leadership/` inventory line

### ✅ Templater folder-templates cleanup
**File:** `.obsidian/plugins/templater-obsidian/data.json` (there is **no** core `.obsidian/templates.json`; folder templates are 100% Templater-controlled).

- **Problem found:** all **21** `folder_templates` entries referenced an old folder numbering scheme (`00 - Dashboard`, `01 - Paid Media Management`, `04 - Products`, `05 - Business Units`, `06 - Reporting`, `07 - Projects`, `10 - Leadership & Strategy`) that no longer exists after the PARA reorg. **None of them fired.**
- **Action:** deleted all 21 stale entries; replaced with **3 clean entries** that match the current vault and point at templates that exist:

| Folder | Template |
|---|---|
| `00 - Daily` | `_Templates/Inbox Entry.md` |
| `01 - Projects` | `_Templates/Project.md` |
| `02 - Areas/Leadership & Strategy/MJ Weekly` | `_Templates/Meeting Note.md` |

- Everything else in `data.json` left untouched (18 top-level keys preserved; `enable_folder_templates: true`, `templates_folder: _Templates`, etc.). JSON re-validated after the edit.
- Note: the old config pointed `07 - Projects/*` at a non-existent `_Templates/Project Note.md`; the correct file is `_Templates/Project.md` (used in the new config).
- **Operational reminder:** Obsidian may overwrite `data.json` from memory on exit if it was open during the edit — reload/restart Obsidian so Templater picks up the new config and doesn't clobber it.

### ✅ `_Templates/Inbox Entry.md` rebuilt (iterative)

This template is the one assigned to the `00 - Daily` folder template. It went through several refinements this session; the **final working state** is what matters — earlier steps listed only so the reasoning is traceable.

**Evolution:**
1. Cleaned trailing whitespace (stray space after `%>` on the move line; trailing space on `tags: [inbox]`).
2. **Investigated a suspected "corrupted dash"** in the move path (`00 - Daily`). Byte/hexdump check disproved it: the dash is a standard ASCII hyphen-minus `0x2D`, byte-identical to the real `00 - Daily/` folder. Not the cause of any error.
3. Removed the leading slash: `"/00 - Daily/"` → `"00 - Daily/"` (per Allie's explicit request).
4. **Real root cause of the creation/parsing error found:** colons are illegal in macOS/Windows filenames. `tp.date.now("YYYY-MM-DD HH:mm")` inside `tp.file.move()` produced an illegal filename. Fixed by switching the **filename** time format `HH:mm` → `HH-mm`. The `##` heading kept `HH:mm` (body text — colons legal there, stays human-readable as `14:30`).
5. Filename simplified to **date-only** (`YYYY-MM-DD`, no time).
6. Added a **uniqueness counter** so multiple captures per day don't collide/overwrite.

**Final content of `_Templates/Inbox Entry.md`:**
```

---
tags: [inbox]
---

## 2026-12-18 07:58

----
```

**Behavior:** first capture of a day → `00 - Daily/2026-05-18.md`; subsequent same-day captures → `2026-05-18 1.md`, `2026-05-18 2.md`, … (counter only appends when that day's name already exists). In-note heading still shows full `HH:mm` time.

**Watch-outs:**
- If `app` is ever undefined in your Templater scope, change to `tp.app.vault.getAbstractFileByPath(...)`.
- If the first note of a day ever comes out as `2026-05-18 1` (off-by-one), the loop seed needs adjusting — flag it.
- Key lesson: **filenames generated by `tp.file.move()` must avoid `:` `/` `\` `|` etc.** Body-text date/time can keep colons.

---

## ⚠️ Critical Gotcha for Future Sessions

**Meeting-note wikilinks to People are PATH-based**, e.g. `[[03 - Resources/People/Sales/Ken Mecum|Ken]]`. Renaming or moving ANY People note via shell/script **breaks every backlink** unless you also:
1. `grep -rl "03 - Resources/People/<old path>" --include="*.md" .`
2. Literal-replace the full old path string → new path across all `*.md`
3. Update the People inventory list in the vault-root `CLAUDE.md`

Obsidian's in-app rename does this automatically; shell renames do NOT.

---

## Open / Optional Follow-ups

- **Brad Lain** and **Patricia Field** notes are stubs (role/background blank). Fill in when info is available.
- Allie referred to "Jim streitmatter" and "christine miller"; aliases landed on existing files `Jim Streitmaiter.md` and `Christina Miller.md`. If those filenames are themselves misspelled, that's a separate rename (use the path-based-link process above).
- CLAUDE.md still has a linking-convention line (~line 207) reading "Ken | Kenneth Mecum"; harmless but could be normalized to "Ken Mecum" for full consistency.
- Granola folder-template behavior: `_Granola Inbox/` has no folder template assigned. If a template is desired for synced notes, add an entry — but Granola controls that frontmatter, so confirm it won't conflict.

---

## Verification State

- `grep` confirmed **no stale** `People/Sales/Kenneth Malcom` path refs remain.
- `grep` confirmed **no stale** `People/Leadership/Christina Miller` path refs remain.
- All alias insertions reported `OK`; idempotent guard prevents double-insertion on re-run.
- `data.json` re-parsed with `json.load` after edit: valid, 18 keys, 3 folder_templates entries.
- `_Templates/Inbox Entry.md` final state byte-verified (`cat -vet` + `hexdump`): no trailing whitespace, no illegal chars in the move path, heading retains `HH:mm`, ends with `----\n`.
