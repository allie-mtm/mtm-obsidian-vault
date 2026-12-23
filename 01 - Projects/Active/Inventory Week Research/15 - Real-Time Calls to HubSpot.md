---
type: project
status: ready
created: 2026-12-23
outcome: A tested design that puts every real buyer who calls into HubSpot within minutes, without waiting on a rep
deadline: 2027-01-08
area: Sales & HubSpot
tags: [project-brief, callrail, hubspot, automation]
---

# 15 - Real-Time Calls to HubSpot

## Goal
Work out how to get every real buyer who calls into HubSpot within minutes of the call: right name, what they want, an owner, a lead status and a follow-up task. It should not depend on a rep remembering to enter it.

**Why it matters**
- The December call-back list found 157 callers who needed follow-up: 142 conversations or short handoffs, and 15 voicemails. Of the 97 added from transcripts, 54 had no HubSpot contact.
- A caller who isn't in HubSpot can't be remarketed to by email or targeted ads.
- The rep loses track of the lead, and nobody else can see it to pick it up.

**Decisions it supports:** which setup to build, what it costs, and how much HubSpot can do on its own.

## What we know

### How it works today

| Step | Who | Manual? |
|---|---|---|
| 1. Export recordings and the call log from CallRail, one month at a time | Allie | Yes |
| 2. Unzip and drop Cherry Tree Kitchens calls | Script on Allie's Mac | Started by hand |
| 3. Transcribe with Deepgram | Script on Allie's Mac | Started by hand |
| 4. Check the transcripts against HubSpot | Claude | Started by hand |
| 5. Review and approve HubSpot fixes | Allie | Yes |

- This suits a weekly or monthly run. MJ would like it as close to real time as possible.
- November 1 to December 22 was 194 transcribed calls, about 960 minutes, for an estimated $5 in Deepgram credit.

### What makes it look possible
- CallRail's help center says it can send a notice (a webhook) when an inbound call ends, with the duration, answer status and recording link.
- Third-party guides say that notice can wait up to 20 minutes for the recording and transcript. Check this in CallRail's own documentation.
- CallRail sells its own transcripts as a paid add-on. Published prices conflict, and we haven't checked what our plan includes.

### Recording
- Website pool and MTM - Rentals & Used are now recorded, as of December 23, 2026.
- MTM Trailers plays its own recording consent message on our side, not through CallRail. This is settled.

### Known obstacles
- **The CallRail to HubSpot connection has been partly broken since May 26, 2026, about 10:40 am.** Full numbers and settings checked: `02 - Areas/Business Units/Sales/HubSpot — Missed SQL Audit (2026 Leads).md`, under the CallRail line table.
  - Before that time, 558 of 564 calls since April 2 reached HubSpot. After it, 377 of 2,209 did.
  - No first-time caller's call has been logged in HubSpot since then from Website, Website pool, East Coast - Paid, Rentals & Used, 4D, or the Marketing lines for Eduardo, Carl and Bryan Byers (0 of 601).
  - CallRail still creates some contacts, mostly from the older lines. Some callers with no call logged are already in HubSpot from a form, a rep or an earlier contact, so check for an existing contact before counting anyone as missing.
  - **Cause: a CallRail integration filter.** HubSpot only gets first-time callers, over 30 seconds, on 9 chosen numbers. Allie added a separate HubSpot row with all numbers and all calls on December 23, 2026. Confirmed the same day on Website pool and Eduardo - Marketing: the contact appeared within seconds and the calls were logged about 7 minutes later, but the contact had no owner and only a placeholder @call.com email.
  - Check whether this is fixed before designing anything. A working connection creates the contact, but not the email, the qualification or the rep follow-up.
- Website pool and MTM - Rentals & Used calls have audio only from December 23, 2026, when recording was turned on.
- Calls and texts on reps' own cell phones never reach CallRail.
- The CallRail account is shared with Cherry Tree Kitchens.
- When a call does create a HubSpot record, it uses the caller ID name, which is often not the caller's real name.
- A rep may update HubSpot an hour after the call, so an instant alert could flag work that is about to get done.

## What it should do after each call

| Step | Result |
|---|---|
| 1. Get the call | Recording and caller details arrive without an export |
| 2. Transcribe | Text is ready within minutes |
| 3. Sort | New, used, rental, 4D, parts, service, or not a customer |
| 4. Pull the details | Name, company, phone, email if given, location, trailer wanted, timing, financing |
| 5. Match | Finds an existing contact first, so it doesn't make duplicates |
| 6. Save to HubSpot | Creates or fills in the contact, with a call summary and lead source |
| 7. Assign | Right rep for the territory or trailer type, plus a follow-up task |
| 8. Follow up | Reminds the rep, then tells someone else if nothing happens |
| 9. Remarket | Contact becomes available for ads and email, where the rules allow it |

This is the target, not a fixed design. Show which steps can run by themselves and which need a person.

## Questions to answer
1. How fast can each step really be, from hang-up to HubSpot?
2. What can CallRail and HubSpot already do with settings we haven't used, and what would an upgrade cost?
3. Which setup is best on speed, cost, reliability and upkeep?
4. How accurately can it sort calls and pull names, numbers and emails from a transcript?
5. Which contacts are safe to create automatically, and which need a quick look first?
6. How does it avoid duplicates and avoid overwriting what a rep already entered?
7. Most callers may never give an email. How often do they, and what is the best way to get one (rep prompt, text with a link, quote form)?
8. What permission do we need before emailing or texting a caller, or using their phone number for ad audiences? What would it add to our HubSpot marketing contact count?
9. When should a rep be reminded, and when should it go to someone else?
10. Why did some lines stop creating HubSpot contacts, and what would fix it?
11. What happens when it breaks, and how would anyone notice?

## Setups to compare
A starting list. Add or drop as the evidence suggests.

| Setup | How it would work |
|---|---|
| CallRail's own tools | CallRail transcribes and tags calls, its HubSpot connection creates the contact, and HubSpot workflows assign it |
| Small custom service | CallRail sends a notice, a Cloudflare service gets the transcript, Claude sorts it and pulls the details, and the contact and task go into HubSpot |
| Off-the-shelf connector | Zapier or Make links CallRail, a transcriber, Claude and HubSpot |
| HubSpot's own tools | HubSpot's call features and workflows, if they can read these recordings |
| Scheduled job | The current scripts run by themselves every hour or so. Slower, but closest to what exists |

## Sources
- `~/mtm-call-transcripts/` (current scripts: `unzip_mtm.py`, `transcribe.py`, `build_monthly.py`)
- `~/Desktop/CallRail Transcripts/` (finished transcripts and call logs, for testing)
- `02 - Areas/Business Units/Sales/HubSpot — Missed SQL Audit (2026 Leads).md` (rules for what counts as missed, and the table of lines not creating contacts)
- `02 - Areas/Business Units/Sales/HubSpot — CallRail Duplicate Contact Audit.md`
- `02 - Areas/Leadership & Strategy/MJ Weekly/2026-12-22 Marketing Management.md`
- `_Meta/Cherry Tree Kitchens (Sister Company, Shared CallRail).md`
- `_Meta/Automations/README.md` and `_Meta/Automations/social-inbox-digest.md` (an existing Google Chat alert to learn from)
- [Customer Call-Back List - December 2026](https://docs.google.com/spreadsheets/d/1Ta2nvVFOMhpu_CBruBeCiAVk_HtWumXB8IvnfjfbAv4/edit): 157 callers already found by the manual process, read only
- Public: CallRail API and help center, https://apidocs.callrail.com, Deepgram, HubSpot and Cloudflare documentation and pricing
- CallRail and HubSpot settings, look only

## How to run it
1. Read the current scripts and the audit rules. Write down every decision a person makes today.
2. Look at the CallRail account: plan, HubSpot connection settings per line, whether new Website pool and Rentals & Used calls have audio, existing integrations, and whether API access is available.
3. Confirm timing and limits in official documentation. Don't rely on third-party guides.
4. Compare the setups on speed, monthly cost at our call volume, upkeep, and what Allie can run without help.
5. Test sorting and detail-pulling on transcripts we already have. Use the December call-back list and the audit's reviewed callers as the answer key, and report how many it catches, misses and wrongly flags.
6. Draft the HubSpot record, the rep's task and the follow-up rule, including the wait times.
7. Write the build plan in stages, starting with whatever stops the most leads from getting lost soonest. Put quick fixes, such as the lines not creating contacts, first.

If real time isn't practical, say what the fastest realistic version is and what stands in the way.

## Deliverable
- **Design note:** `02 - Areas/Business Units/Sales/`, dated
- **Contents:** yes or no on real time, recommended setup, step-by-step timing, monthly cost, test results, risks, build stages
- **Sample results:** five past calls, each shown as the HubSpot contact, summary and task it would have created
- **One paragraph for MJ:** what it does, what it costs, what we need from them
- **Setup list:** each account, key or setting needed, and who has to do it

### Artifact
Follow the artifact rules in `00 - Start Here.md`.
- **Top of the page:** the path from call to HubSpot contact and follow-up, with the time each step takes, today vs. proposed
- **Each item that opens:** one step, or one setup compared
- **Filters:** setup, status (works today, needs setup, needs a decision)
- **Note:** show the sample contacts with made-up names and numbers, and say they are examples

## Limits
- **Design and offline testing only.** Don't turn anything on, change CallRail or HubSpot settings, or create live integrations.
- Don't transcribe anything or use Deepgram credits. Test with existing transcripts.
- Don't buy, upgrade or start a trial.
- Don't put API keys in the vault, the artifact or the chat.
- Allie does all Cloudflare setup and publishing.
- In anything reps or leadership will see, describe it as making sure no caller gets lost, not as a report on who dropped a call.

## Ask Allie (phone)
1. How should contacts get created? **A)** Automatically when it's clearly a buyer, with unclear ones sent for a quick look **B)** All automatically **C)** All approved first. *Default: A*
2. Who gets unclear calls to check? **A)** You **B)** The rep **C)** Brian. *Default: A while testing*
3. If a rep hasn't followed up, who hears about it? **A)** The rep, then Brian **B)** The rep, then you. *Default: A*
4. Are you a CallRail admin, or is someone else? *Default: check the account*

## Done when
- Every step from call to HubSpot has a real time and is marked automatic or needs a person, backed by official documentation
- One setup is recommended, with its monthly cost and what it can't catch
- Sorting and detail-pulling have been tested against calls Allie already reviewed
- There is a plan for getting emails and for using these callers in remarketing
- Allie could approve the first build stage from the note
