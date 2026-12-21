---
type: project
status: built-awaiting-deploy
created: 2026-11-04
tags: [app, vibecoded, requests, organization]
---

# MTM Marketing Request Desk

A **personal** dashboard for tracking marketing requests that come at Allie from meetings, emails, and random conversations, so nothing gets lost. A custom app, the same kind as the Uptime Club and Paid Media Tracker apps.

> [!info] Status: v1 built 2026-11-04, awaiting deploy
> Allie deploys with `~/Desktop/mtm-marketing-request-desk/DEPLOY.md`. What exists and how it works → [[MTM Marketing Request Desk — Build Debrief]].

## Why
Requests come in from everywhere (MJ emails, meetings, hallway conversations, texts) and are easy to lose track of. Example that started this: MJ's 11/3 email, *"Dealer communication for marketing promos"* (see [[2026-11-09 Marketing Management]]).

## Decisions so far (2026-11-04)
- **Custom app, not an off-the-shelf tool.** Allie has used Trello and Wrike and they aren't what she wants. HubSpot was considered; the custom app won because of per-type missing-info checks and a usable calendar.
- **Personal first.** No department request forms for now (maybe later).
- **Intake form, filled two ways:**
  - Allie fills it in herself (quick, minimal required fields)
  - Claude fills it from the source (email, meeting, conversation) when Allie says "log this"
- **Flag missing details.** Each request type has a checklist; blanks show as missing, with what to ask and who to ask. Claude never guesses to fill a blank.
- **Dashboard + calendar** both run off the same list.

## Ideas borrowed from existing tools
- **Intake brief fields** (Asana and Wrike marketing request templates): requested by, type, goal, deliverable, channel, due/launch date, approver, assets needed, source link
- **Required fields per request type** (Wrike): drives the "missing" flags
- **Board + calendar from one list** (Asana, Monday)

## Draft shape (not final)
- Board columns: **Needs info** → New → In progress → Waiting on someone → Done; overdue and stale flags
- Calendar: due dates plus launch/run windows (e.g. a promo's full run)
- Filter by requester (e.g. "MJ, open" for Monday meeting prep)
- Later: push open items into the upcoming Marketing Management note; possibly automatic scanning of meetings and email (phase 2)

## Allie's answers (2026-11-04)
1. **Request types:** the starting list is fine (promos/campaigns, ads, email, print/spec sheets, website/landing pages, social, events/trade shows, data/reports, other). Allie must be able to **easily add and edit types herself**, along with each type's checklist.
2. **Dates:** a single **due date**. For promos, the **launch date is one of the details** on the promo checklist (gathered or flagged missing), not a separate date field.
3. **Trigger:** must be **super easy and work from any chat** → decided: **`/desk`** (see build plan). Not "log this", which already means update the vault.
4. **Users:** Allie only for now, plus **future marketing hires** (so individual logins).

## Decisions (2026-11-04, round 2)
- **Name:** MTM Marketing Request Desk (web address/folders: `mtm-marketing-request-desk`). Never shorten to "Request Desk".
- **Phase 1 = A + C:** `/desk` in **Claude Code** chats (terminal, Claude Stations, phone Code tab) + a **phone quick-add form**
- **Not now:** regular claude.ai chat connector (B), forward-an-email, auto-scanning meetings/email. Revisit only if Allie finds a need.
- **Settings:** Allie can add, edit and remove individual logins herself
- MTM is already on the **Claude Team plan** (since 2026-07-20). Nothing in this build depends on a migration.

## Phase 1 build plan (approved 2026-11-04, built as v1)
**Stack:** Cloudflare Pages + D1 database, same as the other apps. Source at `~/Desktop/mtm-marketing-request-desk/`. Claude hands off a zip + SQL + DEPLOY.md; Allie deploys.

**Request fields:** title · type · requested by · source (meeting / email / conversation / text / other) + link or excerpt · due date · status · assigned to · notes · that type's checklist · history of changes

**Views**
- **Board:** Needs info → New → In progress → Waiting on someone → Done; overdue and stale flags
- **Calendar:** month view of due dates
- **List:** filter by requester, type, status, assignee (e.g. "MJ, open")

**Settings (admin = Allie)**
- **Users:** add, edit, remove, reset password; admin or member role
- **Request types + checklists:** add, rename, reorder, hide, edit checklist items. Starting list: promos/campaigns, ads, email, print/spec sheets, website/landing pages, social, events/trade shows, data/reports, other. Promo checklist includes launch date.
- **Claude access key:** lets the `/log` command save requests

**Phone quick-add:** home-screen web app; one text box (+ optional type and due date); stays logged in on the phone

**Trigger in Claude Code = `/desk`:** a global `/desk` command (Allie's main way in). Phrases like **"add this to the desk"** or "desk this" also work. Claude drafts the request from the conversation, saves it, and reports what's missing. Claude can also update an existing request ("/desk update the dealer request: MJ sent the cost").
- **Not "log":** "log this" already means *update the vault*, and `logthat`/`logcmd` run the command logbook. The desk only fires when Allie says **"desk"**. "Add this to the desk and the vault" does both.

**First test:** load MJ's dealer communication request.

## Decisions (2026-11-13: drag cards on the Board)
- **Drag between columns only.** No reordering inside a column: columns stay sorted by due date. Why: manual order needs a database change and would replace the due-date sort.
- **Popup on Waiting on someone and Parked ideas** asking who / the revisit month, with a Skip button. Allie chose the popup over moving the card with the field left blank.
- **Computer only.** The phone board stays tap-to-open. Why: dragging on a touch screen fights with scrolling.

## Decisions (2026-11-10: voice, Trello)
- **Speak a request:** both a mic button on phone quick-add and a Siri shortcut. Spoken requests **save right away**, no review screen.
- **Sorting spoken requests into fields:** done by a job on the Mac under the Team plan, **not** a paid API key in the app. Runs **weekdays, hourly**. Why: no new account or cost, and Allie isn't looking at the fields in the moment anyway.
- **Morning folder alert:** it came from the 8:45 scan (Claude reading the vault on the Desktop). Allie chose to give `claude` **Full Disk Access** in System Settings rather than have the job keep a second copy of the vault. If the alert returns after a Claude update, the vault-copy approach is the fallback.
- **Send to Trello:** Allie picks who it's for each time (no auto-assign). Merve → Search, Yeddah → Social, both → Campaigns - All. She wanted both an instant card and a Claude-written brief that pulls vault context. After the card exists the request moves to Waiting on someone.
- **Claude-written briefs go straight to Trello** with no review step (the approved plan). A review step is available if she asks.

## First request to load once it's live
- **Dealer communication for promos** (MJ, 11/3, cc Bob and Brian)
  - Missing: MTM Capital promo cost (MJ to provide), which dealers, format, date for the meeting with all four, whether it applies to the Holiday promo
