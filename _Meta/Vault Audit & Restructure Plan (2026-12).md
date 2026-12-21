---
type: plan
status: mostly-done
created: 2026-12-18
tags: [vault, meta, ai-context]
---

# Vault Audit & Restructure Plan (2026-12)

Purpose of the vault: Allie's marketing brain. She is the only person who uses it. Its readers are her own Claude chats (both Macs) and her automations. Every change below is judged by one test: does it make it faster for Claude to find the current truth?

## Verified 2026-12-18 (second pass)

Every claim in this plan was re-checked against the files, the live apps, the other Mac and email. What changed:

| Topic | What the check found | Effect on the plan |
|---|---|---|
| Who reads the vault | Carl's Claude works from a self-contained kit and never reads the vault. No outside AI does | Dropped "other AIs need the rules" as a reason |
| Always-loaded files | 116 of ~125 chats in the last 30 days started in the home folder. Those chats do not load `CLAUDE.md`, `CRITICAL_FACTS.md` or `Copy Voice & Standards.md`. Only station chats do | New Phase 4 step 1: make them load everywhere first. Moving rules out of Claude memory before that would lose them in most chats |
| Claude memory, M5 | All stations share one memory folder (symlinks). One store, not seven | Cleanup is one job |
| Claude memory, M4 | Separate, 7 files, one with pre-PARA folder names. None of the 170 M5 memories exist there | The vault is the only thing both Macs share. This is the real reason facts and rules belong in the vault |
| Obsidian plugins | Templater, Dataview and Granola sync run on the M4 only | `_Templates` stays (hotkeys on the M4 use it) |
| Review queue | Only 3 of 63 are true duplicates (same Granola ID). 19 are meeting recaps for Marketing Management notes whose filed copy holds the prep only. The recap (what was discussed, next steps) never got merged | Merge, never delete. Fix the filer so a same-name note gets the recap appended |
| Live builds | Paid Media Tracker v81 (confirmed). Uptime Club admin v9 (confirmed). Marketing Request Desk v9 is LIVE (memory said v8, vault said v9 awaiting deploy; both wrong). Warranty Center and 4D Quote Builder not confirmed (sign-in needed) | Fix both stores for the Desk |
| People facts (from email signatures and the staff directory) | Allie = Marketing Manager. Bob = Regional Sales Manager. Jim = Streitmatter (vault note says Streitmaiter). Christine Miller (vault note says Christina). Brookelynn Berry (vault note says Smith). Patty Neipert = Senior Business Manager. Drake = Parts & Service Sales | Reconcile all People notes against the directory |
| Rentals folder rename | 12 notes link to it by path, plus the filer rule | Dropped. Only the empty Used Equipment folder goes |
| Other chats | 4 other Claude chats were open and writing to the vault and memory during the audit | Run moves when other chats are closed; edit memory files one at a time, never bulk-overwrite |

Not checked: Claude desktop/web app memory and any cloud scheduled tasks (not visible from here).

## Snapshot (2026-12-18)

| Metric | Value |
|---|---|
| Notes | 1,007 (263 are raw Granola transcripts) |
| Size | 199 MB |
| Notes with `type:` frontmatter | 691 |
| Organized notes with zero inbound links | 379 of 528 |
| Broken wiki links | 43 targets |
| Empty folders | 15 |
| Granola notes stuck in `_Review` | 63 (oldest 2026-07-07) |
| GitHub backup repo | Private (confirmed) |
| Secrets in vault | None, except the Uptime Club app shared password (2 notes) |

## Progress

| Date | Done |
|---|---|
| 2026-12-18 | Vault backed up and tagged `pre-vault-audit-2026-12-18` (restore point) |
| 2026-12-18 | 16 meeting recaps appended to their filed notes under `## Granola Recap` (15 Marketing Management, 1 Marketing Planning, July to December). 4 more were already in the filed note. All 20 inbox copies kept in `_Granola Archive/Merged/` |
| 2026-12-18 | Granola filer now appends a recap when a same-date, same-title note already exists. Tested in a sandbox. Old script kept as `file_inbox.py.bak-2026-12-18` |
| 2026-12-18 | `CRITICAL_FACTS.md` rewritten from verified facts. Figma setup moved to `03 - Resources/Workflows/Figma Ad Production (parked).md` |
| 2026-12-18 | `~/.claude/CLAUDE.md` created on the M5 and tested (a home-folder chat now loads the core facts). Sent to the M4 |
| 2026-12-18 | `~/.claude/CLAUDE.md` created and tested on the M4. Its stale memory note now points to the vault folder map |
| 2026-12-18 | Second restore point: git tag `pre-restructure-2026-12-18` |
| 2026-12-18 | Review queue emptied: 43 notes filed (11 to `02 - Areas/Product & Engineering/Specs & Roadmap/`, 10 to `Website GA4 & CRO/Partner Calls/`, rest to Sales, Rentals, 4D, MTM Capital, Events). Their review sidecars kept in `_Granola Archive/Merged/` |
| 2026-12-18 | 18 department meetings moved out of MJ Weekly into their department folders (Sales Team Weekly, MTM Capital Collaboration, Rental Business Unit Meeting, Spirit Committee, 4D Sales Channels) |
| 2026-12-18 | Routing rules in `CLAUDE.md` rewritten: named department meetings first, new rules for specs and roadmap, GEO partner calls, customer visits, dealer calls. ESA lines, "west of Mississippi" and Jill's old role removed |
| 2026-12-18 | Campaigns regrouped by campaign: `Christmas Came Early 2026/` (9 items), `Year-End Parts 2026/`, `Always-On/`, `Audiences/`. `Email/Code/` unchanged |
| 2026-12-18 | Six projects moved to `01 - Projects/Parked/` with index `Parked Ideas.md`. 21 notes relinked |
| 2026-12-18 | 15 empty folders removed. Memory pointers updated in 4 memory files |
| 2026-12-18 | App passwords removed from `MJ Weekly/2026-06-30 Marketing Management.md` and `Parked/Uptime Club/Uptime Club App — Feedback & Backlog.md`. They remain in the private GitHub backup history |
| 2026-12-18 | People notes renamed with links rewritten: Christine Miller, Jim Streitmatter, Brookelynn Berry (old spellings kept as aliases). Jill = 4D Business Manager, Ken = Inside Sales, Used & Rentals. New note: Lexie Mendoza (role title not confirmed) |
| 2026-12-18 | Warranty and Uptime Club wording corrected: two new Decision Log entries (2026-11-11, 2026-12-17), Word & Phrase Bank §8 and §9, Uptime Club Overview, Organic Social calendar, Warranty App requirements note |
| 2026-12-18 | Claude memory index trimmed from 27KB to 21KB (limit 24.4KB), so every entry loads again. Full old index saved beside the memory folder. Desk v9 and spec sheet BUILT lines corrected |
| 2026-12-18 | AI department corrected: rule 4 in `~/mtm-ai-dept/CLAUDE.md`, 5 fact-base files (and their vault mirror) and the fact-base rebuild prompt now say 2027 models only and Club public but paused. Old conflicts marked resolved, originals kept. Backups end in `.bak-2026-12-18` |
| 2026-12-18 | `Copy Voice & Standards.md`: copy rules that lived only in Claude memory added (new Hard Bans, SMS, email vs landing page, rep emails, organic social, ad creative, leasing, rentals, data center, 4D, Uptime). Em dashes removed from its example lines |
| 2026-12-18 | 13 system notes written from memory-only knowledge: 4 in `03 - Resources/Workflows/`, 3 in `02 - Areas/Business Units/4D/`, plus `_Meta/Automations/album-pull.md`, Copy Library lease rules, Always-On data center positioning, Brand rep signature roster, `_Meta/GitHub Setup Plan.md`, `_Meta/Cherry Tree Kitchens…`. Each carries a `last_confirmed` date |
| 2026-12-18 | `_Claude/` retired: handoffs and setup files moved to `04 - Archive/Retired System/`. Hansen interview questions moved to Copy Library Articles |
| 2026-12-18 | Monthly vault health report live: `_Meta/Vault Health Report.md`, job `com.mtm.vaulthealth` (see `_Meta/Automations/vault-health.md`). First run fixed 2 broken links |
| 2026-12-18 | Live builds confirmed signed in: MTM Warranty Center v7, 4D Quote Builder v16, MTM Marketing Request Desk v9, Paid Media Tracker v81, Uptime Club admin v9 |
| 2026-12-18 | Fixed: Pathway to Ownership wording in MTM Rentals Overview, Brooke Weller and Marketspire off the GEO Master Plan candidate line, Desk v9 marked live |
| 2026-12-18 | Upkeep: "Keeping the vault current" rules added to `~/.claude/CLAUDE.md` on both Macs (M4 tested: a fresh chat there answers what "park it" means). Monthly health job now makes safe repairs itself and sends one phone push when something needs a decision |

### Left as is, on purpose

- `MS-LA Data Center Opportunity` stays in Active: the live Data Center Development project links into it. Decide whether to fold it into that project.
- AI department fact-base files still cite the old project paths as sources. They are source citations in generated files, not links.
- 4 broken links that predate this work.

### Still open

- Facts in the new system notes that disagree with other notes (each note keeps both, dated): Cherry Tree call count, whether the Trello "assigned" alert was tested.
- `CLAUDE.md` split into a short map plus `_Meta/Vault Rules.md` (touches the filer's rules path, so do it on its own).
- Memory merge: about 8 obsolete and 35 mergeable memory files. The index is under its limit, so this is tidying only.
- Two empty recordings still sit in `_Granola Inbox`.
- `MS-LA Data Center Opportunity`: fold into Data Center Development or park.
- People notes for outside contacts (Nate Tower, Tyler Lane, Mark Wierda). Lexie Mendoza's role title.
- Quiet active projects flagged by the health report: County Road Sign Finder, Parts Store Launch.
- Stray file `.gitignorgit` in the vault root (a typo copy of `.gitignore`).

## Allie's answers (2026-12-18)

- Jill Matuszyk is the 4D Business Manager.
- Ken Mecum handles used and rentals. Rentals move to Lexie Mendoza in 2027. There is no "west of the Mississippi" split.
- Brookelynn's last name is Berry.
- Ideas that stall for bandwidth may come back, and their research is useful for later campaigns and strategy.

### Parked ideas (proposed, from that last answer)

- New folder `01 - Projects/Parked/` for work that stalled but may return: COMEQ, AI Taskforce, Brazos, SpaceX, MS-LA, Michigan Train, Uptime Club.
- One index note, `Parked Ideas.md`: for each, what it was, why it stopped, and what is reusable (research, lists, copy, contacts).
- Claude checks that index when planning a campaign or strategy, so parked research gets reused.
- Archive is only for things that are truly finished or dead.

## Phase 0: Safety

1. Fresh git snapshot of the vault before each batch.
2. Never move these paths without updating the script in the same batch:

| Path | Used by |
|---|---|
| `CLAUDE.md` (## Routing Rules section) | granola-filer |
| `_Granola Inbox/`, `/Transcripts`, `/_Review`, `Filing Log.md` | granola scrub / verify / filer, desk-scan |
| `_Granola Archive/`, `Corrections Log.md` | granola-verify |
| `_Meta/Devices/` | installwatch |
| `_Meta/obsidian-logger.zsh`, `System & Command Log.md` | `.zshrc` logger |
| `02 - Areas/Leadership & Strategy/MJ Weekly/` | desk-agenda |
| `03 - Resources/Copy Library/{Meta/Social Copy, Google/Search Copy, Email Copy/Email Copy}.md` | copy-sync |
| `02 - Areas/Reporting/Landing Page Performance/` | lp-reporter |
| `01 - Projects/Active/Website GA4 & CRO/Review Queue/` | mtm-ai-dept mirror |
| `01 - Projects`, `02 - Areas` (scanned) | desk-scan, trello_brief |

## Phase 1: Retire unused structure

| Item | Action |
|---|---|
| `00 - Daily/` (1 note) | Leave the folder (the M4 daily-note hotkey points at it); drop it from the map |
| `_Templates/` (3 notes made since May) | Keep. Templater hotkeys on the M4 depend on it and it costs nothing |
| `_Claude/` (old handoffs, 2 empty folders) | Retire. Handoffs to Archive; system docs already live in `_Meta` |
| `01 - Projects/Completed/` | Delete; done projects go to `04 - Archive/Projects/` |
| Paid Media channel folders (Google, Meta, Bing, TikTok, LinkedIn, Email Active/Sent) | Delete empties. Reorganize by campaign (see Phase 2) |
| `Reporting/Weekly`, `Reporting/Monthly` | Delete (reporting lives in the Paid Media Tracker + LP reporter) |
| `Business Units/Used Equipment/` | Delete the empty folder; the map says used lives with Rentals. No rename |
| `04 - Archive/Retired System/Welcome.md`, `.gitignorgit` | Delete |
| `03 - Resources/Copy Library/Articles/2026-05-15 Hansen Trailer — Interview Questions.md` | Move to `02 - Areas/Organic Social/` |
| `~/Documents/MTM Trailers/` (Gustavo's flyer build files) | Delete (outside vault) |
| Uptime Club app password in 2 notes | Remove |

## Phase 2: Restructure what's used

### Campaigns by campaign, not channel
- `Paid Media/Campaigns/2026-12 Christmas Came Early/` with a hub note (offer, dates, audiences, status, links) and every channel piece inside.
- `Campaigns/Always-On/` for evergreen flows and rep sequences.
- `Campaigns/Email/Code/` stays as the HTML source-of-truth store.

### Project lifecycle
- Every project hub note gets `status: active | on-hold | done`.
- Archive: COMEQ, AI Taskforce, Brazos, SpaceX, MS-LA, Michigan Train (pending Allie's confirm).
- Uptime Club: `status: on-hold` (paused, public).
- `04 - Archive/` gets `Projects/`, `Areas/`, `Retired System/`.

### New area
- `02 - Areas/Product & Engineering/` for the recurring Specs & Roadmap meetings (currently no home).

### People
- Folders stay (links use full paths). Reconcile every note against the staff directory (3 name errors found: Streitmatter, Christine Miller, Brookelynn Berry). Fix titles and territories; add Lexie Mendoza, Nate Tower (Perrill), Tyler Lane (Session), Mark Wierda (Cultivate).

### Business Unit Overviews
- Rewrite as current-state hubs (MTM Capital still lists April 2025 as last offer).

## Phase 3: Granola pipeline fixes

| Fix | Detail |
|---|---|
| Clear `_Review` (63) | Append 19 Marketing Management recaps to their filed notes under `## Granola Recap`; remove only the 3 same-ID duplicates and identical "(2)" copies; file the rest; short list of judgment calls for Allie |
| Fix the cause | Filer appends the recap when a same-date, same-title note already exists (desk-agenda creates that note before every meeting, so every MJ meeting collides) |
| New routing rules | Specs & Roadmap → Product & Engineering; GEO/AEO vendor calls → Website GA4 & CRO; department meetings go to the department even if MJ attends; MJ Weekly = Allie + MJ meetings only |
| Re-home misrouted notes | 4 Sales Weekly + Capital/Rental meetings currently in MJ Weekly |
| Stop daily re-checks of 2 empty recordings | Archive them |
| Alert on backlog | Add `_Review` count to the daily health check |

## Phase 4: Always-loaded files

| File | Change |
|---|---|
| New `~/.claude/CLAUDE.md` on both Macs (step 1) | Loads in every chat. Imports the rewritten `CRITICAL_FACTS.md` and says: read `Copy Voice & Standards.md` before writing any copy. Needs Allie's OK (it is a Claude settings file) |
| `CLAUDE.md` | Becomes a lean start-here map (folders, what's authoritative, protected paths). Routing + linking rules move to `_Meta/Vault Rules.md`; filer path updated in the same batch |
| `CRITICAL_FACTS.md` | Rewrite against current truth (~20 stale items: titles, rep roles, Pathway to Ownership, mtmtrailers.com vs mtmbuilt.com, Uptime Club status, Granola auto-filing, Figma block) |
| `Copy Voice & Standards.md` | Only after step 1. Absorb rules now living only in M5 Claude memory (the M4 has none of them): no em dashes (and fix its own examples), no explaining-the-obvious, trailers not trucks, no "one more way", deadline-not-timeline, email vs LP alignment, rep-voice emails, organic social voice, SMS asterisk, leasing (never name Northland), data center rules, 4D facts, ad creative rules |
| New `_Meta/How to Read This Vault.md` | One page for any AI: start here, what's current vs history, where each kind of thing lives |

Contradictions to resolve vault-wide: 7-yr warranty "2027+/evergreen" (should be 2027 models only), Uptime Club "confidential" (now public, paused), Pathway to Ownership "separate" (offered through rentals), stale app versions in `Vibecoded Apps & Tools.md`, Brooke Weller still on the GEO Master Plan, CCE has no hub note.

## Phase 5: Claude memory cleanup (Claude's side)

- Vault = facts and system docs. Claude memory = short pointers + how-to-work-with-Allie rules.
- Write vault notes for 13 systems that only exist in memory (auto Lead Status wf, Bob post-quote wf, Carl 4D outreach, 4D anniversary email, 4D TikTok LP, Trello alerts, CallRail transcription, album pull, lease program, data center positioning, rep signature roster, GitHub plan, Cherry Tree Kitchens).
- Fix memory conflicts: Desk (v9 LIVE, confirmed in the app), spec sheet system (built), Warranty Center (vault says v7 live; confirm in the app).
- Fix the M4's stale `project_vault.md` (old folder names).
- Delete ~8 obsolete memories; merge ~35 into ~10; shrink the big changelogs (Paid Media Tracker memory is 61 KB) to status + vault link.
- Replace vault links that point to Claude-memory slugs (e.g. `[[uptime-protection-warranty-name]]`) with real vault notes.
- Index from 26.8 KB to ~16 KB.

## Phase 6: Keep it healthy

Monthly vault health report (added to the existing health check): `_Review` backlog, broken links, projects active with no edits in 60+ days, always-loaded files older than 60 days.

## Open questions for Allie

1. OK to create `~/.claude/CLAUDE.md` on both Macs?
2. Jill's 4D role still transitional?
3. Figma ad template workflow still in use?
4. COMEQ, AI Taskforce, Brazos, SpaceX, MS-LA, Michigan Train: all done/dormant?
5. Ken "handles used west of the Mississippi": real, or delete?
6. Brookelynn: Berry now (directory) vs Smith (vault)?
