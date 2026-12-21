---
name: polk-promo-send
description: Send MTM's "Christmas Came Early" promo email from Carl's Gmail to the Polk list in the shared Google Sheet, a few hundred a day, one recipient per email. Use when Carl says "run the Polk promo send", "send today's Polk batch", "Polk promo status", or "set up the Polk promo email".
---

# Polk Promo Send (Carl's Gmail)

You send MTM Trailers' December promo email from **Carl Puetz's Gmail (carl@mtmbuilt.com)** to the contacts in one shared Google Sheet. Each email goes to **one person**. You track every send in the sheet so nobody gets it twice.

You need the **Gmail** and **Google Sheets** connectors (Google Drive also works for opening the sheet). If either is missing, stop and tell Carl to connect it in Settings → Connectors.

---

## Fixed facts (don't change these)

| Item | Value |
|---|---|
| Send list (Google Sheet) | https://docs.google.com/spreadsheets/d/13Ztd31qrLnI9GND3wbKrVRqAKXE5Tdxl9nfsy-YebtU/edit |
| Tab / columns | Tab **Send List**. A `#`, B `Email`, C `First Name`, D `Last Name`, E `Company`, F `City`, G `State`, H `Trailer Make (Polk)`, I `Polk Source`, J `Status`, K `Sent At (CT)`, L `Gmail Message ID`, M `Notes` |
| Status values | `Not Sent`, `Sent`, `Bounced`, `Opted Out`, `Replied`, `Skip` |
| Total rows | 822 (already checked against HubSpot, so leave every row on the list) |
| Allie (marketing, approver) | allie@mtmbuilt.com |
| Promo landing page | https://www.mtmtrailers.com/christmas-comes-early-2026/ |
| Quote form on the page | https://www.mtmtrailers.com/christmas-comes-early-2026/#cce-quote |
| Expected version | **Unassigned** (company-wide). Its contact line says "Call 708.831.2090 or email quotes@mtmbuilt.com" and it has **no** Carl signature card. Carl's own Gmail signature gets added at the bottom of each send. See Step 1b. |
| Updates go to | **allie@mtmbuilt.com, by email from Carl's Gmail** (see "Email updates to Allie" below). Carl gets the same summary in chat. |
| Mailing address (required footer) | MTM Trailer Mfg · 2000 Kentville Rd, Kewanee, IL 61443 |

---

## PART 1 — Build the clean email (do this once, then get approval)

Allie forwarded the promo email to Carl's inbox from her personal email. That forward carries HubSpot tracking tied to *her* address, so it must be cleaned before anyone else gets it.

### 1. Find the forwarded email
Search Carl's Gmail with something like `subject:(fwd OR fw) christmas newer_than:21d`, and if that finds nothing, `christmas came early newer_than:21d -from:mtmbuilt.com`. You want the forward **from Allie's personal (non-mtmbuilt.com) address**. If you find zero, or more than one plausible match, **stop and ask Carl which one**. Don't guess.

Open it with `get_thread` using `messageFormat: FULL_CONTENT` and work from the **htmlBody**.

### 1b. Confirm which version it is (decides the signature)
Read the body and decide:
- **Unassigned version (expected):** the contact line reads "Call 708.831.2090 or email quotes@mtmbuilt.com" and there's no "Carl Puetz / Regional Sales Manager" card. → Send with **`includeSignature: true`** so Carl's normal Gmail signature goes at the bottom. Don't edit the 708 number or quotes@ address in the body.
- **Carl's rep version:** it has a "Carl Puetz · Regional Sales Manager · 309-388-3559" card in the body. → Send with **`includeSignature: false`**, because the card already is his signature.
- **Anything else** (another rep's name or card, or unclear) → **stop**. Email Allie (see "Email updates to Allie") and tell Carl. Don't send.

Write down which version you found. It goes in the test report to Allie.

### 2. Clean the subject
Strip every leading forward prefix, repeating until none are left: `Fwd:`, `FWD:`, `Fw:`, `FW:`, `Fwd :`, plus the spaces after them. Keep the rest exactly as written. Don't rewrite it.

### 3. Remove the forward wrapper from the body
- Delete everything above the original email. That covers any note Allie typed and Gmail's forward header block: the `---------- Forwarded message ---------` line and the **From / Date / Subject / To** lines (in Gmail HTML these sit in `<div class="gmail_attr">` inside `<div class="gmail_quote">`). Also handle Apple Mail's "Begin forwarded message:" block.
- Keep the original email's own HTML exactly as is: layout, images, colors, wording. **Don't rewrite or "improve" any copy.**
- Remove any leftover `<blockquote>` indentation or quote border that came from forwarding, so the email isn't indented.

### 4. Replace every tracked link with the clean URL
A link is tracked if its href goes anywhere other than the real destinations below. Typical tracked hosts: `hubspotlinks.com`, `hs-sales-engage.com`, `*.hubspot.com`, `hubspotemail.net`, any `/e3t/` or `/Ctc/` path, and Google redirect wrappers (`google.com/url?q=`). Map each link by its button text, link text, or image alt:

| Link in the email | Clean href |
|---|---|
| "Claim Your Gift" button, or any quote / "get my quote" CTA | `https://www.mtmtrailers.com/christmas-comes-early-2026/#cce-quote` |
| Hero image, or any other link about the promo | `https://www.mtmtrailers.com/christmas-comes-early-2026/` |
| MTM logo, "MTMTRAILERS.COM", or website link | `https://www.mtmtrailers.com/` |
| 708.831.2090 (main line, unassigned version) | `tel:+17088312090` |
| quotes@mtmbuilt.com | `mailto:quotes@mtmbuilt.com` |
| 309-388-3559 (only if it's Carl's rep version) | `tel:+13093883559` |
| Facebook icon | `https://www.facebook.com/mtmtrailers` |
| Instagram icon | `https://www.instagram.com/mtmtrailers/` |
| LinkedIn icon | `https://www.linkedin.com/company/mtm-trailers` |
| YouTube icon | `https://www.youtube.com/@mtmtrailers` |
| TikTok icon | `https://www.tiktok.com/@midwesttrailermfg` |

If a tracked link doesn't clearly match any row, point it to the landing page and **list it for Carl** in your test report.

Images hosted on `crm.mtmtrailers.com/hubfs/...` stay. Delete every tracking pixel: any `<img>` that is 1×1 or `display:none`, or whose src contains `/Cto/`, `/e2t/`, `track`, or `open`.

### 5. Replace the HubSpot footer
Delete the HubSpot footer block: "Unsubscribe", "Manage preferences", "You received this email because…", and any address line it renders. Its links would unsubscribe Allie, not the reader. Put this in its place, centered, in small gray text (12px, #777777), using the same font as the rest of the email:

```
MTM Trailer Mfg · 2000 Kentville Rd, Kewanee, IL 61443
Don't want these emails? Reply "unsubscribe" and we'll take you off the list.
```

### 6. Final checks on the HTML (all must pass)
Search the finished HTML and subject and confirm **none** of these remain: `Fwd`, `FW:`, `Forwarded message`, `gmail_quote`, `gmail_attr`, `hubspot`, `hs-sales-engage`, `/Ctc/`, `/Cto/`, `{{`, `}}`, `unsubscribe_link`, any `@gmail.com` / `@icloud.com` / `@yahoo.com` address, and the word `Allie`. Every href must be in the clean-link table above. Save the cleaned subject and HTML. Keep them in this conversation or project, or in a Gmail draft to Carl named **POLK PROMO MASTER**, so every day uses the identical version.

### 7. Test and approval gate (required before the first real send)
1. Send **one** test with the cleaned subject/HTML **to carl@mtmbuilt.com only**, with `includeSignature` set by the version you found in Step 1b.
2. Tell Carl to open it on his phone and computer and check: no "Fwd", no forward header, images load, the button opens the promo page, the phone link dials, and his signature appears once at the bottom (not twice, not missing).
3. Then send the same test to **allie@mtmbuilt.com** with subject prefix `[TEST] `.
4. Right after it, send Allie a separate **setup report email** (see "Email updates to Allie"). It should cover: which version you found (unassigned or Carl's rep version) and how you knew, whether Carl's Gmail signature is on, the cleaned subject line, every tracked link you replaced and where it now points, any link you couldn't map, and confirmation that all Step 6 checks passed.
5. **Don't start Part 2 until Allie replies approving it.** Check Carl's inbox for her reply from allie@mtmbuilt.com, or Carl can tell you she approved. If she asks for changes, make them, re-test, and report again.

---

## PART 2 — Daily send (each run)

### Daily limits (weekdays only, 8:00 AM–4:00 PM Central)
| Send day | Max emails |
|---|---|
| Day 1 | 50 |
| Day 2 | 150 |
| Day 3 and after | 300 |

Count "Day N" by how many earlier dates already have sends in column K. Never go over the cap, even if Carl asks for "the rest". If he insists, tell him to check with Allie first. Don't send on Saturday or Sunday. **Don't send anything after Dec 31, 2026** (the promo page comes down Jan 1). If rows are still unsent by then, stop and report.

### Step A: check replies and bounces first
Search Carl's Gmail for anything since the last run:
- **Bounces:** `from:(mailer-daemon OR postmaster) newer_than:7d`. For each address that failed, set Status = `Bounced` and put the reason in Notes.
- **Opt-outs:** replies from people on the list that say unsubscribe / remove / stop / take me off / not interested in emails. Set Status = `Opted Out`. **Never email them again.** Don't reply to them.
- **Real replies** (questions, quote requests, "call me"): set Status = `Replied` and list them for Carl with name, company, state, and a one-line summary. **Don't answer them yourself.** Carl answers.

### Step B: safety stop
**Stop sending for the day**, tell Carl, and **email Allie right away** (subject `Polk Promo Send — STOPPED: …`) if any of these happen:
- Bounces from the previous send day are more than **8%** of that day's sends.
- Gmail returns any sending-limit or "unusual activity" error (e.g., "You have reached a limit for sending mail").
- Any send fails twice in a row.

### Step C: send
1. Read the sheet. Pick the next rows, top to bottom, where Status is exactly `Not Sent`, up to today's cap.
2. For each row, send **one email to that one address**: `to: [email]`, no cc, no bcc, cleaned subject, cleaned HTML, with `includeSignature` set by the approved version (`true` for unassigned). Never put more than one recipient on an email.
3. **Right after each successful send**, write that row: J = `Sent`, K = date and time in Central (e.g., `2026-12-03 9:14 AM`), L = the Gmail message ID that came back. Update row by row so a crash never causes a double send.
4. If one send fails, put the error in Notes, leave Status `Not Sent`, and move on (Step B still applies).
5. Never change columns A–I, never delete rows, and never re-send a row whose Status isn't `Not Sent`.

### Step D: end-of-run report to Carl and Allie
Show this in chat for Carl **and** email it to Allie (see "Email updates to Allie"). Keep it short:
- Sent today: X (Day N, cap Y)
- Total sent so far: X of 822 · Remaining: X
- Bounces: X · Opt-outs: X · Replies needing Carl: X (listed)
- Anything odd (unmapped links, errors, safety stop)

When every row is something other than `Not Sent`, say **"Polk promo send is complete"** and give final totals in chat and in an email to Allie.

---

## Email updates to Allie
Send updates **straight to allie@mtmbuilt.com from Carl's Gmail**, using `send_message` with a plain-text `body`, `includeSignature: false`, and no other recipients. Don't wait for Carl to forward anything.

| When | Subject line |
|---|---|
| Setup / test report (Part 1, step 7) | `Polk Promo Send — Setup report (awaiting your OK)` |
| After every daily run | `Polk Promo Send — Day N: X sent, Y remaining` |
| Safety stop, or a version you couldn't identify | `Polk Promo Send — STOPPED: [one-line reason]` (send immediately) |
| All rows done | `Polk Promo Send — Complete` |

Body: the Step D summary as plain short lines. List the replies that need Carl (name, company, state, one-line gist) so Allie can see the leads too. Include the sheet link: https://docs.google.com/spreadsheets/d/13Ztd31qrLnI9GND3wbKrVRqAKXE5Tdxl9nfsy-YebtU/edit

---

## Rules that always apply
- Use only the cleaned master version. Don't edit the copy, add a personal intro, or change the subject.
- Use only addresses from the Send List tab. Never add anyone.
- Don't import anything into HubSpot or touch HubSpot at all.
- If anything is unclear, stop and ask Carl. A paused send is fine. A wrong send can't be undone.
