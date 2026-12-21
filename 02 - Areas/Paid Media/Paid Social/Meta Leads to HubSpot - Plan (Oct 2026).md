---
type: plan
area: Paid Media / Paid Social
date: 2026-10-19
status: proposed
tags: [meta, hubspot, messenger, lead-ads, muse, inbox]
related: "[[Meta Muse - How Marketers Are Using It (Oct 2026)]]"
---

# Meta Leads → HubSpot: Plan (Oct 2026)

Three asks: (1) every Meta lead lands in HubSpot, (2) know what people are asking MTM for, (3) answer comments/DMs without an AI promising anything.

## Where we stand today (checked 2026-10-19)

| Source | In HubSpot? | Notes |
|---|---|---|
| Facebook Lead Ads (instant forms) | **Yes, already syncing** | ~650 Facebook paid-social contacts YTD, 30–100/mo. Campaign name stamped on each contact. Biggest: `meta \| promo \| leasing \| july 26` (137 in 6 mo), `meta \| carl \| promo` (86), `polk leads - 2025` (62), `rentals - regional` (41), `whitelisting \| prospecting` (39). |
| Messenger DMs (MTM page + rep pages) | **No** | No Facebook channel in any inbox. Inbox saw only 9 SMS convos in the last 90 days. |
| Instagram DMs | **No** | Not native to HubSpot. |
| Post / ad comments | **No** | Not native to HubSpot; comments don't carry contact info anyway. |

**Intent capture is nearly empty.** Of the last 120 Meta leads: `trailer_type` filled 0, `inquiry_type` 11, free-text `message` 6. The only "what are they looking for" signal today is the campaign name. Lead status on the 6-mo set: 209 Connected/Qualified, 140 Attempting, 36 unassigned, 16 New.

The 6 messages that did come through are telling: rental requirements, rent-to-own, "will you finance this", GVWR / 23 vs EL28 for heavy rock. That's the question mix we need to measure.

## Workstream 1: Get every Meta lead into HubSpot

**A. Messenger → HubSpot inbox (Allie, ~30 min, needs Business Manager admin login)**
1. HubSpot → Settings → Inbox → "Social Workspace" inbox → Channels → Connect a channel → Facebook Messenger.
2. Connect MTM main page first. Repeat for each rep page (one channel per page). Pages must show up for your login with messaging access in Business Manager; whitelisted-only partner access won't appear.
3. Routing rule per channel: MTM page → Allie (or round robin); each rep page → that rep.
4. Claude: workflow that sets contact owner from the page channel, sets `hs_lead_status` = New, and creates a task for the rep if no reply within 1 business hour.
Result: every DM creates/updates a contact and logs the thread on the timeline. Note: HubSpot ingests going forward only; old Messenger history won't backfill.

**B. Lead Ads (already live) — tighten it**
- Confirm every ad account in Business Manager is connected under Marketing → Ads (rep-page whitelisted ads run from MTM's account, so one connection should cover them; verify no second ad account exists).
- Add one intent question to every instant form (see Workstream 2).
- Yeddah: add a hidden `inquiry_type` or map a form question to the existing `inquiry_type` property (values: New / Used / Rental) so it stops landing as Unassigned.

**C. Instagram DMs + comments (optional, third party)**
- Octopods (HubSpot-native, pushes IG DMs/story replies/comments into the same inbox) or ManyChat (comment → auto-DM → capture phone/email → HubSpot). Decide after Messenger is live and we see volume.

**D. Backfill**
- Meta Leads Center keeps 90 days of lead-form submissions. Export CSV once and check against HubSpot for any pre-sync gaps. Claude can diff by email/phone.

## Workstream 2: Know what customers are asking for

**Fix the input first.** Add one required dropdown to every instant form and the HubSpot Messenger welcome prompt:
> What are you looking for? ▢ New end dump ▢ Used trailer ▢ Rental ▢ Financing / leasing ▢ Parts / service ▢ 4D equipment trailer ▢ Something else
Map it to `inquiry_type` (extend the enum) so it's reportable. Optional second field: free-text "Anything specific?" → `message`.

**Tag conversations.** In the HubSpot inbox, reps/Allie tag each Messenger thread with the same values (inbox tags or a conversation property). Claude can run a weekly pass over the inbox with `search_conversations` and tag/summarize threads that were left blank.

**Weekly read-out (Claude, automated).** Every Monday: last 7 days of Meta leads + Messenger threads → counts by inquiry type, by campaign, by page (MTM vs. each rep), top recurring questions verbatim, anything unanswered > 24h. Written to the vault and optionally emailed. This replaces what Muse would do, with the data actually in HubSpot.

**Muse's safe role here:** read-only. "Summarize the most common questions in my Page inbox and comments over the last 90 days" on the MTM page gives a baseline from history HubSpot can't see. Approve nothing, send nothing.

## Workstream 3: Replying without promising anything

Principle: **no AI sends to a customer.** Humans send. AI may draft, humans may use saved replies. Anything about money, time, or availability is a human-only answer.

**Layer 1: HubSpot saved replies (snippets) + routing.** Reps answer DMs in HubSpot with approved snippets. Fast, logged, no AI. Claude drafts the snippet set in MTM voice.

**Layer 2: Draft assist, approval-gated.** Muse (or HubSpot Breeze) proposes a reply from an approved FAQ; Allie or the rep edits and sends. Muse must be given a standing instruction (below).

**Layer 3: Autonomous bot (Meta Business Agent / Breeze customer agent).** Not now. Revisit only with a locked knowledge base and hard handoff rules, after 60+ days of tagged conversation data.

### Draft standing instruction for any AI drafting on MTM's behalf
```
You draft replies for MTM Trailers' Facebook Page. You never send; a person reviews every draft.
You may answer from the approved FAQ only: who MTM is, what we build (steel & aluminum end dumps, 4D Lo Riser / Lift-a-Load / Wing Jack), where we are (Kewanee, IL), hours, main line 708.831.2090, how to request a quote (link), how to inquire about rentals (link), how to reach a rep.
You never state or imply: a price, a payment, a rate, a lease or finance term, approval odds, a lead time or delivery date, in-stock availability, a trade-in value, a discount, warranty terms beyond "ask your rep", or that MTM will do anything specific for this customer.
If the question touches any of those, draft exactly: a thank-you, one clarifying question (what are you looking for / where are you located), and "I'll have [rep] reach out today." Flag the thread HANDOFF.
Never invent a fact. If it's not in the FAQ, say a rep will follow up.
Tone: plain, direct, owner-operator voice. No exclamation points, no emojis, no "amazing".
```

### Hard-handoff list (also goes in rep training and the snippet names)
Price · payments · APR/lease terms · credit/approval · lead time · in stock? · trade-in · discounts/promos beyond the public offer · warranty specifics · "can you do X for me"

## Order of operations
1. Connect Messenger for MTM page + rep pages (Allie). → Claude builds routing workflow + snippets.
2. Add intent dropdown to instant forms (Yeddah) + map to `inquiry_type`.
3. Claude stands up the Monday read-out.
4. Muse: Allie's login only, read-only baseline of past inbox themes. Opt out of training.
5. Revisit IG/comments tooling and any autonomous replies in ~60 days with data.

## Continuity: the Meta ↔ HubSpot connections are tied to a person's login

HubSpot's Facebook Messenger channel (and the Ads account connection) run on a Facebook access token issued to whoever clicked Connect. If that person is removed from Business Manager, deactivates their Facebook account, or revokes the app, Meta invalidates the token, HubSpot marks the channel disconnected and emails admins, and new messages stop syncing until someone reconnects. Nothing already in HubSpot is lost.

**Rules**
- Connect with a real personal account (Allie's). Do NOT create a shared "marketing@" Facebook profile; Meta flags those.
- A second person (MJ) must hold **full control** of the MTM page, every rep page, and the Business Manager, so they can reconnect in ~10 min.
- Offboarding checklist, in this order: successor reconnects each Messenger channel + the Ads account in HubSpot from their own login → THEN remove the departing person from Business Manager.
- Confirm with Yeddah whose login the Ads account sync currently runs under; same risk applies if the agency relationship ends.

## Asset ownership (clarified 2026-10-20)

MTM's Pages, Instagram, ad account, and pixel live in the Business Manager that MJ owns (originally set up under his agency). MJ owns it, so MTM controls the assets. Allie's access was granted through that business, which is normal. No migration needed.

- If Allie leaves: MJ (owner) grants the successor access and they reconnect the HubSpot Messenger/Ads channels from their own login (~10 min). Reconnect first, then remove.
- Only latent note: the business is named for the agency, not MTM. Matters only if MJ ever sells or splits the agency entity.
- Decision: connect Messenger to HubSpot now with Allie's login.
