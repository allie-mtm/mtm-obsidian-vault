---
type: reference
status: active
tags: [automations, hubspot, claude, sales-pipeline]
created: 2026-11-04
---

# hubspot-claude-weekly-check — Friday report on everything AI does in HubSpot

> **Scope since 2026-12-03:** ALL AI activity (Claude + ChatGPT connectors + any other AI-labeled source) by every HubSpot user except Allie. Routine renamed **"Weekly health check – AI in HubSpot (Ken rules + all users)"**; email subject now starts `HubSpot AI weekly check:`.
>
> **Connected as of 12-03 (Settings → Connected apps):** Claude (app 16228553) = Allie, Ken, Daniel (Oct 19), Nick Ballard (Nov 9), MJ (Nov 19), Lexie Mendoza (Dec 3). ChatGPT (app 12360546) = Allie, MJ. Named in the email every week: MJ, Daniel, Nick, Lexie, Bryan, Carl, Bob, Eduardo, Drake, Brian, Patricia Field, Christine Miller (reactivated) + any unidentified AI writer. Allie's own AI is always excluded.

**Purpose:** One email every Friday that tells Allie (1) what Ken Mecum's daily
Claude automation did in HubSpot that week, flagging only things that look
really off, and (2) what every other person's Claude did in HubSpot that week,
logged with no judgment. Allie gave Ken's Claude write access on purpose; the
report exists so she knows what's happening, not to police it.

This is a **Claude cloud routine**, not a script on the Mac. Nothing local runs
it, the vault [[health-check]] does not watch it, and it never writes to HubSpot
(read-only tools only).

## Where everything lives

| Piece | Where |
|---|---|
| The routine | claude.ai → Code → Routines → **"Weekly health check – Claude in HubSpot (Ken rules + all users)"**, id `trig_01AoEKSVMWSUwMMm9LZkgBVx` → https://claude.ai/code/routines/trig_01AoEKSVMWSUwMMm9LZkgBVx |
| Schedule | Fridays 22:00 UTC = **4:00 PM Central** (5 PM during daylight time). Window = the 7 days ending at run time |
| Runs in | Cloud environment **"Default"** (Allie's personal one, shared with her other routines), model `claude-sonnet-5-5`, tools Bash/Read/Write, connector HubSpot only |
| Email | From `onboarding@resend.dev` → `allie@mtmbuilt.com` only, via the Resend REST API. Subject: `HubSpot Claude weekly check: Ken ALL CLEAR | other Claude users: N` (or `Ken X RED / Y YELLOW`) |
| Fallback | If the Resend send fails twice, it sends a Claude push notification with the full report instead |
| Prompt + history | Lives in the routine itself (edit via Routines → ⋯ → Edit, or ask Claude Code to update it). Origin chats: `b8d9de98-…` (Oct 21 build), `347893f4-…` (Oct 26 email fix + Nov 4 all-users expansion) |

## How the email delivery works (easy to break)

Cloud routines **cannot send through the Gmail connector** (its send tool is not
exposed in unattended runs). So the routine writes a JSON payload and runs a
plain `curl` to `https://api.resend.com/emails`. Two settings on the **Default
cloud environment** make that work (claude.ai → Routines → Edit → the
environment's gear icon):

1. **Network access** → level "Limited" → Allowed domains includes `api.resend.com`.
   Without it the sandbox firewall returns a 403.
2. **Network secret** → host `api.resend.com`, type Token, header `Authorization`,
   prefix `Bearer`, value = the Resend API key (kept in Allie's Notes app, note
   "Resend"). The proxy injects the header, so the key never enters the VM and
   the curl must NOT send its own Authorization header.

Resend's free tier only delivers to the account's own signup address, which is
allie@mtmbuilt.com. Don't change the recipient without upgrading Resend. First
email may land in spam; mark it not spam.

## How it detects "Claude did this"

- Every person who connects Claude uses HubSpot's **"HubSpot connector for
  Claude"**, app id **16228553**. Records *created* through it carry
  `hs_object_source_id = 16228553` (filterable with `search_crm_objects`; blocked
  in the SQL tool).
- Each person's Claude connection *edits* under its **own unnamed user id**,
  different from their normal user id. Known: Ken's Claude = `93788518`,
  Allie's own Claude = `91640090` (excluded from the report at Allie's request).
  Human user ids and a short list of legacy unnamed ids are hard-coded in the
  prompt so anything else unnamed gets reported as an "unidentified writer id"
  with sample records, attributed to a person by whose records it touched.
- To confirm who an id is by hand: open a record → Actions → View property
  history. HubSpot shows the person's name + "HubSpot connector for Claude".
- **Who has Claude connected** (as of 2026-11-04): Allie, Ken (Jun 11), MJ Leman
  (Sep 29), Daniel Klumpp (Oct 19). Check live: Settings → Connected apps →
  HubSpot connector for Claude row → "+N more". **Permitted but not connected:**
  Bryan Byers, Carl Puetz, Bob Nason, Eduardo Benitez, Drake Stevens, Brian
  Anderson (Approved apps → install permissions). **Added 2026-12-03:** Lexie
  Mendoza (user 106069534, has requested Claude), Patricia Field (106069369),
  Christine Miller (user 70010950 / owner 225761050). Scope is now ALL Claude
  activity by ANY HubSpot user (except Allie's own): anyone not named still gets
  reported as an unidentified writer ID, attributed to the owner of most of the
  records it touched. The routine cannot see
  connections, only CRM data, so tell Claude Code when someone new connects
  and the "(not connected)" tag gets updated.
- **Not covered:** AI driving the HubSpot website in a browser (looks like
  the person), text pasted in by hand, HubSpot's own Breeze AI (unless it leaves an AI source label). ChatGPT IS covered since 12-03.

## What the email contains

**Section 1 — Ken's Claude this week.** Verdict line, then a compact log: deals
created/moved, contacts created/updated, lead statuses set, secondary owners
set, each with a HubSpot link.

- **RED (really off):** deal moved into Closed Won/Lost or into New Trailer, 4D,
  Service or Parts; primary owner, lifecycle stage, inquiry type, amount or
  close date changed; deal moved backwards; Lead Status set to anything but
  Connected; new contact with an @mtmbuilt.com or finance email; >15 changes or
  >5 creates in one day.
- **YELLOW:** likely duplicate; zero activity all week (automation may have stopped).
- **Explicitly normal, never flagged (Allie, 2026-11-04):** setting Secondary
  Contact Owner on anyone's contact, editing other reps' contacts, creating a
  deal straight into Signed Order/Contract Signed, filling company/name/phone,
  edits with no "Auto-update by Ken's Claude" note.
- Retired 2026-11-04: the old "never touch Erin Montgomery / Dave Ryan" rule.
  It came from Ken's own setup (two contacts being integrated by hand at the
  time, to avoid duplicates). Don't re-add it.

**Section 2 — Claude activity log, other users.** Every name listed every week,
in order: MJ Leman, Daniel Klumpp, Bryan Byers, Carl Puetz, Bob Nason, Eduardo
Benitez, Drake Stevens, Brian Anderson, Lexie Mendoza, Patricia Field,
Christine Miller, then every unidentified writer id. Each
gets its record list or a one-line "no Claude activity this week". No flags.

Two caveats are stated at the bottom: HubSpot only keeps the *last* editor per
record, and HubSpot calculation updates can bump the modified date without
changing the editor.

## Healthy vs broken

- **Healthy:** an email every Friday around 4 PM Central. "ALL CLEAR" with a
  short log is the normal state.
- **No email Friday:** check the routine's run list (Routines page → the
  routine → runs, or ask Claude Code to `list_runs`). A push notification
  instead of an email means the Resend send failed — usually the environment's
  allowed domain or network secret was removed.
- **Ken's section says zero activity:** his daily task may have stopped or lost
  write access; ask Ken before assuming.
- **An "unidentified writer id" shows up:** probably someone new connected
  Claude. Confirm in property history, then have Claude Code add the id to the
  prompt's known list.

## Changing it

Ask Claude Code ("update the Friday HubSpot Claude routine…"); it edits the
prompt through the routines API and the memory file
`ken-hubspot-automation-and-weekly-check` stays in sync. Don't tighten the flag
rules without Allie — the policy is "tell me what happened, flag only what's
really off."

---
*Created 2026-11-04. History: Oct 21 — Ken-only rule audit built (push alert).
Oct 26 — email delivery fixed via Resend + env network secret. Oct 30 — first
emailed run (1 RED on a secondary-owner change, since made normal). Nov 4 —
expanded to all users, flag policy relaxed, Erin/Dave rule retired, per-person
lines added. Dec 3 — Lexie, Patricia, Christine added; scope = ALL users'
Claude; known-human ID list completed (Tasha, Nick, Liberty, Yeddah, Merve, Ikjae,
Bill Barlas, MTM Manufacturing). Later Dec 3 — expanded to ALL AI (ChatGPT app 12360546 + AI-labeled sources), Nick Ballard added (Claude since Nov 9, was missed), Lexie confirmed connected, routine renamed.*
