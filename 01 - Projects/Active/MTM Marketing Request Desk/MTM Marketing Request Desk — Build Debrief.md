---
type: reference
status: live
created: 2026-11-04
tags: [app, vibecoded, requests, cloudflare, build-debrief]
---

# MTM Marketing Request Desk — Build Debrief

What exists, how it works, how to deploy and update it. Planning history and decisions: [[01 - Projects/Active/MTM Marketing Request Desk/START HERE|START HERE]].

## Status
- **LIVE** at `https://mtm-marketing-request-desk.pages.dev/app` (phone quick-add: `/quick`, on Allie's home screen). v1–**v3 deployed 2026-11-04**; morning [[desk-agenda]] (7:00) and [[desk-scan]] (8:45) jobs switched on.
- **v9 LIVE** (built 2026-11-13; the app reported build v9 on 2026-12-18): drag a card between Board columns to change its status (computer only).
- **Current build: v8** (2026-11-10): speak a request (Tap to talk), Send to Trello, Delete fix. Hourly weekday job [[desk-voice]] sorts spoken requests and writes Claude's Trello briefs.

## What it does
- **Board:** Needs info → New → In progress → Waiting on someone → Done. Cards show type, who asked, due date, **⚠ N missing**, **Overdue**, and **No update 7+ days**.
  - *Needs info* = a New request that still has blanks. Once it moves to In progress or Waiting, the missing chip stays on the card.
- **Calendar:** month view of due dates (done items greyed out), plus a "No due date yet" list underneath.
- **List:** sortable table with a missing-details summary.
- **Filters** (all three views): search, who asked, type, assignee, show done. Remembered per browser.
- **Request page:** every field editable; a live **Missing** box; checklist for the request's type with an **N/A** button per item; **Add an update** notes; full **history** of every change, showing who made it and whether it came from the app, the phone, or Claude.
- **Settings**
  - **Request types:** add, rename, reorder, hide, delete (delete only if unused), and edit each checklist (add, rename, reorder, remove items). Renaming an item keeps answers already filled in.
  - **Logins** (admin): add (name, email, temporary password, member/admin), edit, reset password, switch off/on, remove. There's always at least one admin, and you can't remove yourself.
  - **Claude access:** create and revoke access keys for `/desk`.
  - **My password:** change your own.
- **Phone quick-add** (`/quick`): one box (first line = title, rest = notes) + optional who / type / due. Add it to the Home Screen.

## What counts as "missing"
Type, Requested by, Due date, plus every blank checklist item for that type. Typing **N/A** counts as answered. Due date is the only date field; a promo's launch date is a Promo checklist item.

## Starting request types (edit in Settings)
| Type | Checklist |
|---|---|
| Promo / Campaign | Offer · Launch date · End date · Exclusions (e.g. stock) · Value / cost · Channels · Approver · Assets needed |
| Ad | Goal · Platform(s) · Audience · Message / offer · Run dates · Budget · Assets needed |
| Email | Audience / list · Goal · Send date · Message / offer · Approver |
| Print / Spec Sheet | Product / model · Specs source · Format / size · Quantity · Approver |
| Website / Landing Page | Page / URL · Goal · Copy / content source · Go-live date · Approver |
| Social | Platform(s) · Topic / message · Post date · Photos / video |
| Event / Trade Show | Event name · Event dates · Location · Booth / materials · Budget |
| Data / Report | Question to answer · Date range · Data source · Format |
| Other | Goal · Deliverable |

*These checklists are Claude's starting drafts. Change them freely.*

## /desk (Claude Code)
- Type **`/desk`** in any Claude Code chat (terminal, Claude Stations, phone Code tab via Remote Control). "Add this to the desk" works too. **"Log this" does NOT trigger it**; that still means update the vault.
- Claude reads the source (email, Granola meeting, what you typed), checks for a duplicate, adds the request with only the facts the source states, and replies with the link + what's missing.
- `/desk update …` fills in details on an existing request, adds notes, or changes status.
- Files: `~/.claude/skills/desk/SKILL.md` (instructions) + `desk.sh` (talks to the app).
- Connection: double-click `Connect Claude to the Desk.command`. The key is stored in the **Mac Keychain** (service `mtm-marketing-request-desk`), the address in `~/.config/mtm-marketing-request-desk/url`.
- The key can add, update and note requests. It **can't** delete, manage logins/types, or open the web app.

## Security notes
- Passwords hashed (PBKDF2). Sessions last 30 days, renew while used, and a password change or reset signs out old sessions and revokes that user's keys.
- Only the seeded admin (allie@mtmbuilt.com) picks her password on first sign-in. **Sign in right after deploying.** Everyone else gets a temporary password from an admin.
- Browser writes must be JSON (blocks cross-site form posts). The site is `noindex`.
- **Trello:** Allie's Trello API key + token are Cloudflare secrets (`TRELLO_KEY`, `TRELLO_TOKEN`) and exist nowhere else (not on the Mac, not in the vault). The token can read and write her whole Trello account; to cut it off, revoke it in Trello account settings or delete the Trello app "MTM Marketing Request Desk" at `https://trello.com/apps/admin`. The OAuth 2.0 client secret Trello issued when the app was saved is not used.

## Source + deploy
- **Source:** `~/Desktop/mtm-marketing-request-desk/` (`src/worker.js` server · `dist/js/app.js`, `quick.js`, `css/style.css` · `d1-setup.sql`)
- **Build:** `python3 tools/build.py v<N>` → `mtm-marketing-request-desk-v<N>.zip` (keep old zips for rollback)
- **Preview:** double-click `start-preview.command` → `http://localhost:8790/app`
- **Deploy:** `DEPLOY.md` (Pages project `mtm-marketing-request-desk`, D1 `mtm-marketing-request-desk` bound as `DB`, secret `SESSION_SECRET`)
- **Maintenance:** no tokens expire on their own. Keys last until revoked. No scheduled jobs.

## Tested 2026-11-04 (local)
First sign-in + wrong password · create (minimal, by type name, by checklist label) · bad type/date/checklist item rejected with a clear message · patch + history · cross-site form post blocked · Claude key: create/update/note OK, admin/delete/web app blocked, bad key rejected · logins: add, member blocked from admin, reset signs out, can't remove self or last admin · type checklist rename keeps answers, used type can't be deleted, reorder · screenshots of board, request, calendar, list, settings, quick-add (desktop + phone width).

## Discuss with + meeting agenda (v2)
- Every request has **Discuss in a meeting with** (pick a person; list + default in Settings → **Discuss with**, MJ first = default). Also on phone quick-add and `/desk` ("discuss with MJ").
- New type **Discussion** (checklist: *What needs deciding*) for topics that aren't a deliverable.
- **Every morning at 7:00** the [[desk-agenda]] job puts open "Discuss with MJ" items into the upcoming Marketing Management note (own sections, calendar picks the note) and marks them **"In M/D note"** on the desk. A Discuss-with item doesn't count "Due date" as missing until then; the job sets the due date to the meeting.
- **After the meeting:** tell the Marketing Management station the outcome → it updates the note and the desk item.
- Only MJ is automatic for now; other names are tracked/filterable only.
- Board/List/Calendar filter: **Any meeting / Discuss with …**.

## Suggestions inbox + morning scan (v3)
- **Suggestions** tab (red count in the top bar): each item shows the ask, who, source date, guessed type / Discuss-with / due date, the exact words, why it was flagged, and a link to the email or note (opens Obsidian).
- **Add** opens a prefilled new request to check; saving links it and returns to Suggestions. **Dismiss** = never suggested again (Dismissed tab has **Restore**). **Added** tab links to the request.
- Fed every morning at 8:45 by the [[desk-scan]] job (meeting notes + Gmail, everyone, incl. Allie's own commitments).

## Not-active statuses, Needed vs nice-to-know, Claude-filled details (v4)
- **On radar** (awareness, no action now) and **Parked idea** (with **Revisit in** month; comes back as **New** that month automatically) live in a second board row, **Not active right now**. **Waiting on someone** now has a **Waiting on (who)** field.
- **Missing-info flags only on New / In progress**, and only for core fields (Type, Requested by, Due date) + checklist items marked **Needed** in Settings → Request types. Everything else is "nice to know" (shown in a grey line, not flagged). All items started as nice to know (Allie, 2026-11-05).
- **Claude fills details from the vault + Gmail** (morning scan, `/desk`, `/desk fill #N|all`). Each Claude-filled field shows **"Claude filled this from: <source>"**; the card shows **Claude filled N**. Editing the field clears the marker. Answers only, never "not specified" (enforced in code); background goes to Notes.
- **List view:** tick rows → **Move to…** (bulk status, with revisit month for Parked).

## Speak a request (v5)
- **Tap to talk** on phone quick-add: tap, say the request, tap again; it saves straight to the desk as spoken. Falls back to the keyboard microphone where the phone's browser has no speech feature.
- **Siri shortcut** ("Desk this"): Dictate Text → POST `voice_text` to `/api/requests` with a desk access key. Steps in `DEPLOY.md`.
- Spoken requests are marked **added via voice**. The title stays exactly as spoken (first 140 characters; longer goes to Notes).
- **Sorting runs on the Mac, not in the app** (Allie chose this over a paid API key, 2026-11-10): `~/mtm-desk-scan/voice_sort.py` fills Requested by, Type, Due date and Discuss with from the spoken words only, into blank fields only, marked "Claude filled this from: voice". launchd `com.mtm.deskvoice` runs **weekdays hourly, 7:15–18:15** (loaded 2026-11-10; first live run clean). Details: [[desk-voice]].

## Send to Trello (v8)
- **Send to Trello** on a saved request: pick who it's for, then either **Create card now** (editable card text built from the request) or **Have Claude write the brief**.
- Routing (Allie, 2026-11-10): **Merve → list "Search"**, **Yeddah → list "Social"**, **Merve + Yeddah → list "Campaigns - All"** on the MTM Marketing board; the card is assigned to that person (or both) and carries the request's due date (5pm Central).
- After the card exists the request moves to **Waiting on someone** ("Waiting on: Merve"), with a **Trello card** link.
- **Claude-written brief:** the hourly Mac job (`trello_brief.py`, same schedule as [[desk-voice]]) researches the vault, writes a 120–250 word brief and hands it to the desk, which creates the card. No review step (Allie approved the plan as fire-and-forget); the prompt keeps out financials, staff/vendor matters, Uptime Club and the lease partner's name.
- Trello access = Allie's API key + token as Cloudflare secrets `TRELLO_KEY`, `TRELLO_TOKEN` (classic "Trello Auth" key, not OAuth 2.0). Nothing flows back from Trello to the desk.
- **Confirmed live 2026-11-10:** first card created from request #15 (Merve, list Search), and the Butler "assigned to card" rule posted its Google Chat alert for it.

## Timeline
- **2026-12-23:** morning scan fixed (no app deploy): notes from meetings more than 14 days old are skipped, so vault cleanups no longer bring back old asks. Details: [[desk-scan]].
- **2026-11-13: v9** built (live by 2026-12-18): drag a card from one Board column to another to change its status. Dropping on Waiting on someone or Parked ideas opens a popup for who / revisit month, with Skip. Needs info is not a drop target because the desk fills it automatically. Computer only; the phone board is unchanged. No database change. Tested with real drags in a local preview copy.
- **2026-11-10: v8** built (awaiting deploy): Send to Trello. Tested in the local preview against a stand-in Trello, including one real Claude-written brief. **Deployed 2026-11-10**; Allie created her first real Trello card from the desk the same day. The Claude-written brief path has not run against the real board yet (Allie has not tried it as of 2026-11-10).
- **2026-11-10: v7** deployed: every Delete button (request, login, access key, request type) failed with "JSON only"; fixed. Voice sorter switched on (weekdays hourly) and added to [[health-check]].
- **2026-11-10: v6** deployed; Allie confirmed Tap to talk works on her phone (test request #16). Allie's first phone test of Tap to talk froze on "Listening… tap when done": the phone never reported that listening had ended, and the button waited on that. Now the second tap finishes by itself, and a 6-second check gives the button back if the phone never starts listening.
- **2026-11-10: v5** built (speak a request: Tap to talk, Siri shortcut, voice sorter). No migration. Tested in the local preview. **Deployed 2026-11-10** (live build confirmed v5); microphone and Siri still need a test on Allie's phone; sorter job not loaded yet.
- **2026-11-05: v4** deployed. One-time pass filled 22 blank fields on 10 requests (sourced) and, with Allie's approval, moved #1, #2, #5 to Waiting and #9 to On radar → **Needs info went from 10 to 0**. Built: On radar + Parked (revisit), waiting-on, Needed flags, Claude-filled markers, bulk move (`migration-v4.sql`); scan + `/desk` now research the vault/Gmail to fill details.
- **2026-11-04: v3** built and **deployed**: Suggestions inbox (`migration-v3.sql`) + [[desk-scan]] job loaded; 2-week first pass run.
- **2026-11-04: v2** built: Discuss with (pick a person, default MJ) + Discussion type + agenda API + Settings tab; `migration-v2.sql`. **v2 deployed**; morning [[desk-agenda]] job loaded, first live run clean.
- **2026-11-04: v1** built and **deployed** (board, calendar, list, request page, settings, phone quick-add, `/desk`). `/desk` connected; first request = MJ's dealer communication email.

## Not built yet (on purpose)
"Log this" in regular claude.ai chats (connector) · forward-an-email · department request forms. Phone notification for new suggestions: Allie decides 11/5.

**Open after 2026-11-10:** the **Siri shortcut** ("Desk this") is supported by the app but Allie has not set it up on her iPhone yet (steps: `DEPLOY.md` → Updating to v5, step 4). Not built: a review step before a Claude-written brief becomes a card (offered, not requested) · a Settings screen for the Trello people/lists (they are constants in `src/worker.js`) · anything flowing back from Trello.
