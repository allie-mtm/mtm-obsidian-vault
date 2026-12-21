---
type: project
created: 2026-10-06
status: live-test-mode-v10
tags: [app, 4d, lift-a-load, lo-riser, wing-jack, quoting, claude]
---

# 4D Quote Builder — Build Debrief

A web app for quoting **Four Degree trailers** (Lift-a-Load®, Lo Riser®, Wing Jack). It replaces the Excel templates plus the cheat sheet. The steps work like the end-dump Build-a-Trailer configurator (Xait), and the PDF it produces is **fully MTM-branded**, laid out like the end-dump "Trailer Quote Summary."

- **Status:** v1 live on Cloudflare (Allie set it up 2026-10-06) at `mtm-4d-quote-builder.pages.dev`, test mode. **v2 built 2026-10-06** (zip + `migration-v2.sql` ready for Allie to deploy). HubSpot connection is built and waiting on the private app key.
- **Source:** `~/Desktop/mtm-4d-quote-builder/` (README.md = how it works, DEPLOY.md = Cloudflare steps)
- **Preview on the Mac:** double-click `start-preview.command` → http://localhost:8788/app
- **Stack:** Cloudflare Pages (`_worker.js`) + D1, the same as the Uptime Club and Paid Media Tracker apps

## Decisions (Allie, 2026-10-06)
- Fully MTM-branded output. Footer matches the end-dump quote (Kewanee), since that's where the 4D trailers are built now.
- Rep picker on every quote (Carl, Jill, Brian…).
- **Admins:** Allie, Brian Anderson, Jill. Everyone else can build quotes only.
- Admin page for Jill: prices, options per model, discounts, promos, and **adjustable discount guardrails**.
- Trade-in and financing sections like the end-dump quote. FET and sales tax are included for now (may remove).
- HubSpot deal gets created **when the rep starts building** (Preparing Quote) → Quote Sent. Pipeline = "4D New Trailer Sales" (821361052).
- DocuSign stays separate and manual, after the customer agrees.
- **Quote numbers:** TEST-#### until go-live. At go-live an admin sets the **starting number** → Q4D#### and counts up from there.
- **Multi-screen:** Jill works on desktop/laptop. Carl mostly uses his **phone and Samsung tablet**, so the layout adapts to each.

## Before go-live
- [ ] Jill verifies every model's options (Admin → Options by Model). Gaps:
  - Wing Jack has no option list yet.
  - IPG4-516 and the 3-axle IPG6 lists were copied from similar models.
  - Several prices are flagged "verify."
- [ ] Add Brian's and Carl's sign-in emails (Admin → Team).
- [ ] Put it online (DEPLOY.md).
- [ ] Set the starting quote number (Admin → Go-Live).
- [ ] Deploy v2: paste `migration-v2.sql` in the D1 Console, then drag in the v2 zip.
- [ ] HubSpot: create the private app key (6 CRM scopes) → Cloudflare secret `HUBSPOT_TOKEN` → Admin → HubSpot → test → enable.
- [ ] Enter the two partner procurement firms and confirm the partner % / outside % (Admin → Guardrails & Defaults).

## Timeline
- **2026-10-06** — Scoped with Allie, then built v1:
  - 19 models and 292 option/standard lines, seeded from the templates.
  - Approvals with re-approval when a discount goes up.
  - Revisions, next-size-up quote, price snapshots.
  - Print-to-PDF document.
  - Tested on desktop, tablet (800px) and phone (412px).
- **2026-10-06 (v1 deploy)** — Allie set up Cloudflare herself (her preference for every app). The first d1-setup.sql failed in the D1 Console ("Requests without any query are not supported"): the Console splits on every `;`, and comments or `;` inside text create empty pieces. Fix: `tools/console_safe.py` now generates every SQL file console-safe.
- **2026-10-06 (v2)** — Jill's requests:
  - a note field per option (prints under the item)
  - registration only for Illinois customers
  - delivery printed as an ESTIMATE with fine print
  - 🖨 Print buttons on the quotes list and the quote header (opens straight to the print dialog)
  - down payment = 20% of **sale price** only
  - product-line filters on the quotes list (Lift-a-Load / Lo Riser / Wing Jack / Gov bids)

  **Government bids:**
  - A Gov Bids tab where one bid = a government base + a product. Every bidder's quote is grouped under its bid, split into partner and outside bidders.
  - Partner procurement firms get a visible "Partner pricing" discount: 10% by default, admin-set, and it doesn't count toward guardrails.
  - Outside bidders get a markup built into every price: +3% by default, admin-set, never shown as a line. **Jill/Allie to confirm both % and enter the two partner firm names.**

  **HubSpot sync** — see Admin → HubSpot for the field map and log:
  - A deal is created in 4D New Trailer Sales (Preparing Quote) when a quote starts. It finds or creates the contact (by email) and company (by name), sets the rep as owner, and adds a note linking to the quote.
  - Saves update the deal (only when something changed).
  - "Mark sent" moves the deal to Quote Sent and adds a note.
  - Revisions update the same deal. Next-size-up quotes add a note only. Older revisions never overwrite a newer one.
  - Reps can link a quote to an existing deal.
  - Stages only move forward and never touch Won/Lost. TEST quotes don't sync unless turned on.
  - Tested against a mock HubSpot locally. Not yet run against the real portal.
- **2026-10-06 (v3)** — Contacts are entered once, in the quote builder.
  - **Contacts:** picked from HubSpot as Jill builds the quote (search by name, email, phone or company). Anyone not in HubSpot is added in the app and **created in HubSpot automatically** (matched by email first, so there are no duplicates). There can be several contacts per quote; the **primary** prints on the quote. Contacts are only ever *added* to the deal, never removed. Contacts are entered through a Save form, so HubSpot never gets half-typed data.
  - **Company:** HubSpot typeahead that fills the address. A typed company is matched or created only when the deal is created. If the company is renamed later, the rep picks the new one or clicks "Add to HubSpot".
  - **How it remembers:** the HubSpot IDs it has already matched, created or linked live in the `quotes.hs_links` column (migration-v3).
  - **HubSpot key:** Allie is creating a HubSpot **service key** rather than a legacy private app. Same bearer token, no code change.
  - **PDF always fits one page.** Options moved to a full-width section that splits into two columns when there are more than 4. The layout is tighter, and as a last resort the page shrinks itself to fit. Verified with headless Chrome: 12 and 32 option lines both printed as 1 page.
- **2026-10-06 (v4)** — A final step, so the rep isn't left hanging after building a quote.
  - **Finish quote** (Summary step + side panel) saves the quote, checks the guardrails, makes the PDF, and sets the status to **Finished**. With HubSpot on, it also uploads the PDF to HubSpot Files (folder "/4D Quote Builder") and adds a note on the deal with the file attached, so it shows in the deal's **Attachments** card. A done panel follows: Download · Print · Mark as sent · New quote · Back to quotes.
  - **After finishing:** editing a finished quote drops it back to draft and shows "Finish again". "Mark as sent" finishes first if needed, so HubSpot always has the latest PDF.
  - **PDF screen:** separate **🖨 Print** and **⬇ Download PDF** buttons. Download makes a real PDF file (html2canvas + jsPDF, letter, high-res image, named after the quote).
  - **The PDF uses `brand/logo-red.png`**, rendered from the official SVG with headless Chrome, because html2canvas drops the SVG's CSS-class fills.
  - **Logo + "4D QUOTE BUILDER"** in the header start a new quote.
  - The HubSpot key needs the **`files`** scope. Deploy = migration-v4.sql, then the v4 zip.
- **2026-10-06 (v5)** — HubSpot now flows back into the app.
  - **Stage check:** every 15 minutes (cron Worker `mtm-4d-quote-builder-cron`, which posts to `/api/cron/stages` with the shared `CRON_KEY`), the app batch-reads each 4D deal's stage.
    - **Quote Sent, Signed Order or Closed Won in HubSpot** → the quote is marked Sent in the app (never pushed back to HubSpot, so no loops).
    - **The stage shows on the quote and in the quotes list.**
    - **Also runs** when a quote's HubSpot panel opens, and from **Admin → HubSpot → Check stages now**.
  - **Button colors (Allie):** Finish = green, Download PDF = red, everything else white. The builder has a direct **Download PDF** (the same file that's attached to HubSpot).
  - **Fix:** a quote moved to a new or relinked deal links its contacts and company again.
  - **Allie's HubSpot service key scopes:** the 6 CRM read/write scopes, plus `files.read` and `files.write`.
- **2026-10-06 (v6 → v7)** — Carl couldn't sign in. Login returned "Invalid login" both for an unknown email and for an EMPTY password on first sign-in, and Carl's email was never actually saved. v6 added clearer login messages, an admin **Set password** button, and lowercased team emails.
  - **⚠ v6 shipped a broken login page.** `you\'ll` inside a template literal became a JS syntax error, so nobody new could sign in. v7 fixed it within the hour, and v6's zip was deleted. **Lesson:** after every build, render `/login` and parse its inline script. (tools: `node -e` check in the session notes.)
- **2026-10-06 (v8)** — Fixes from a full code review. Each was verified locally against a mock HubSpot.
  - **Data and saving:**
    - Saves are serialized, so edits typed during a slow save aren't lost.
    - Two-screen conflicts get a 409 and a "Changed somewhere else" warning instead of a silent overwrite.
    - A deleted quote can't be brought back by a stale save.
    - Edits made right after a quote is created now stick.
    - The quote isn't created from a half-typed company name.
    - Unsaved edits are sent on page close (keepalive).
    - Sessions renew while in use.
  - **HubSpot:**
    - Only one sync runs per quote at a time (new `hs_lock` column), so no duplicate deals or contacts.
    - A revision keeps its deal stage, so the stage check no longer locks a fresh revision of a sent quote. Only a *move* into Sent/Signed/Won marks a quote sent.
    - A revised alternate stays an alternate.
    - "Mark sent" only moves a deal out of Preparing Quote.
    - "Sent" twice no longer double-posts.
  - **Pricing and approvals:**
    - The server re-checks promo and gov-partner lines, so the browser can't fake a guardrail-exempt discount.
    - An approval is refused if the discount rose since the admin opened the quote.
    - Finished approved quotes no longer print the DRAFT watermark.
  - **Smaller fixes:** the PDF waits for the logo, and discount labels are no longer double-escaped.
  - **Open (not changed):**
    - Any rep can edit any quote (team-shared by design).
    - First-sign-in "claim" means anyone who knows a person's email could set that person's password first. Mitigation: admins use Set password for everyone.

## v9 — BUILT 2026-10-07 (the to-do list below is done)
- [x] **Remove the Approvals tab and the approval block completely.** Any discount can be finished and sent. Remove the discount guardrails, "Request approval", the DRAFT-not-approved watermark, the approval checks on finish/sent, and the Guardrails settings. Brian approves on a different platform.
- [x] **Promos:** remove the Promos admin tab and promo buttons. Add a simple optional text field on the quote, "Promo campaign name / code". It goes to HubSpot or specs if useful; the sales dashboard handles promo reporting.
- [x] **Paint, all in one place (Standard Equipment step):**
  - Keep the standard color choices.
  - Add a **"Custom color"** choice with a write-in box for the color, plus a price box. The price is pre-filled from that model's old Special Paint price where there was one, and is editable.
  - Remove "Special Paint" from the Options step.
  - The PDF prints the custom color name under Paint/Finishes.
- [x] **One finish button, and the statuses Draft / Final / Sent** (decided 2026-10-07):
  - **Draft:** being built and editable. No Download, Print or Preview.
  - **✓ Finish quote (green, the only finishing action):** locks the quote and sets it to **Final**. It makes the PDF and attaches it to the HubSpot deal, and does **not** change the HubSpot stage.
  - **Sent:** set only when the deal is at Quote Sent or later in HubSpot. The rep moves it there after actually emailing the quote, and the app picks it up within 15 minutes or when the quote is opened.
  - After Finish, the red **⬇ Download PDF** and white **🖨 Print** appear.
  - **Revise** works on Final or Sent quotes and makes a .2 Draft.
  - Remove: the "Mark as sent" button, the Finished chip, the approval statuses, preview-before-finish, and the app pushing deals to Quote Sent.
  - A deal marked Quote Sent in HubSpot whose quote was never finished gets Final+Sent, and its PDF is attached the next time someone opens the quote.
- [x] **Stage labels:** show the real stage name for deals in other pipelines (not a number). Closed Lost only shows the label.
- [x] Paint price box: keep (confirmed).
- [x] **PDF in HubSpot:** confirmed working (Attachments card), but it takes a few minutes to appear. Add "can take a few minutes to show on the deal" to the Finish done message.
- **2026-10-07 (v9)** — Simpler quote flow, built from Allie's list.
  - **Statuses:** Draft → one green **Finish quote** → **Final** (locked; PDF attached to the HubSpot deal; the app never moves the stage) → **Sent** once the deal is at Quote Sent or later in HubSpot.
  - **Before Finish:** no preview, download or print. **After Finish:** red Download and white Print.
  - **Revise** makes a .2 Draft.
  - **One deviation from the plan:** drafts never auto-lock, even if their deal is moved in HubSpot. They just show the HubSpot stage line.
  - **Approvals, guardrails and the Promos admin tab are removed.** Promo is now a text box, and it goes to HubSpot in Concatenated Specs plus the started note. HubSpot has no promo deal property.
  - **Custom paint color** (write-in + price) is on the Standard Equipment step. Special Paint is hidden from Options.
  - **Stage names** cover every pipeline (pulled once a day).
  - **Deploy:** migration-v9.sql (old approval statuses → draft), then the v9 zip.
- **2026-10-07 (v10)** — Statuses settled with Allie: **Draft** and **Done**, nothing else.
  - **Finish** sets Done: locked, PDF attached to HubSpot.
  - **The app never marks a quote "sent".** HubSpot is the source of truth for deal stage, which shows on quotes and in the list as read-only info ("HubSpot: Quote Sent"). The 15-minute check only refreshes that label.
  - **Migration-v10:** old approval statuses → draft, and sent → final.
  - **Lesson:** my v9 plan quietly re-added a third status after Allie had said Draft + Sent. Flag any change to something she already decided, instead of letting it ride inside a list.
- **2026-10-07** — v10 deployed by Allie. Verified live: the sign-in page script parses, /app redirects to login when signed out, and the API + cron endpoint reject unauthenticated calls.
- **2026-10-08 (v11)** — Carl's first live quote didn't reach HubSpot, and his Finish errored. **Root cause:** v8's "wait for the logo" (`img.decode()`) never resolves inside the hidden Finish frame, so Finish hung and timed out ("Making the PDF took too long"). Fixed: every wait now has a time limit. Verified at phone size, where Finish completes in about 2s.
  - **Errors** now stay on screen in a box instead of a 3-second toast, and are filed automatically to Admin → Feedback (area "Automatic error report": who, quote, screen, device, build). Duplicates within 10 minutes are combined.
  - **Phones/tablets:** lighter PDF render (scale 1.7), a 90s limit, and one automatic retry.
  - **Catch-up:** the 15-minute check (and "Check now") retries up to 8 recent quotes with no deal or a failed last sync.
  - **PDF catch-up:** a Done quote whose PDF never reached HubSpot gets it attached automatically when opened, and there's an "Attach PDF to HubSpot" button. New `/api/quotes/:id/attach`.
  - **Still open:** Carl's quote showed no deal in HubSpot because the sync itself was skipped (most likely a TEST quote with test-sync off, or sync off). After v11, opening it (with sync allowed) creates the deal and attaches the PDF.
- **2026-10-08 (v12)** — Kieffer Electric (Q4D0300, live) never reached HubSpot, and Sync now did nothing visible. **Suspected cause:** a missed migration step (likely v8's `hs_lock`). That makes every HubSpot sync fail at the lock step, and the Sync now button had no error handling, so it went dead silently. To be confirmed from the "schema.repair" entry in Activity after deploy.
  - **Fix: the app checks its own database on first use** and adds any missing quote columns, tables and default settings. It logs `schema.repair` with what it added. Migrations can't be "missed" anymore.
  - **Sync now** has full error handling. Every "won't sync" case returns a plain reason (no token, sync off, TEST quote, no model, deleted), shown in the sticky error box. A failure at the lock step is logged and returned.
- **2026-10-08 (v13)** — Carl only filled Company, so the Kieffer deal had no contact. Allie linked Chase by hand. Contact rules, as agreed with Allie item by item:
  - **Customer step order:** Customer type → **Contact** → Company.
  - **One contact per quote.** The contact is inline like Company: a name box that searches HubSpot, plus title, email and phone. Picking a contact fills all four, and fills the company and address from HubSpot if Company is empty.
  - **HubSpot is the source of truth:**
    - A typed email that's in HubSpot automatically uses that contact *and its HubSpot details*.
    - A matching phone asks "Do you mean X?" (No = a new person; a "No" isn't asked again).
    - **No name matching** (the father/son problem).
  - **New contacts are created only at Finish.** The app never edits existing HubSpot contacts or companies.
  - The server-side name matching started earlier was removed.

## v14 — 2026-10-19 (price override, draggable options, HubSpot PDF visibility)
- **Bug fixed — Jill couldn't see quote PDFs on deals.** Root cause: the app uploaded every quote PDF to HubSpot Files with `access: PRIVATE`. A Private file is viewable only by its owner + Super Admins; the integration owns these, so only Super Admins (Allie, Bill Barlas) saw them. Jill (Core seat, Marketing + Files perms, not Super Admin) saw an empty Attachments card. **The "Share internal link" setting is NOT the lever — "File URL visibility" is.**
  - Fix: upload code now uses `access: PUBLIC_NOT_INDEXABLE` ("Public - noindex") — same as every other MTM file; reachable only via the long random HubSpot link, never indexed. Existing PDFs were switched to Public-noindex by hand in the File Manager.
  - Note: HubSpot has no "internal team only" tier for files — the only non-Super-Admin-viewable options are the two "Public" ones.
- **Price override** (any rep), Pricing step: toggle to set the exact sale price per trailer + **required internal reason**. Replaces the list/discount math (discounts ignored while on). Down payment still = 20% of (overridden) sale price. Reason is internal: shows in-app and on the deal's `concatenated_specs`, never on the customer PDF. Guarded at Finish both client- and server-side.
- **Draggable options** in Admin → Options by Model: grip handle replaces the Sort number box; drop renumbers sort (10,20,30…) and PUTs changed rows.
- Verified locally against mock HubSpot: override totals (deal amount = override×qty), both Finish guards, drag persistence, and PUBLIC_NOT_INDEXABLE in the bundle. Build parses (worker ESM + app/print/calc).
- Still open in the Feedback list: remove Solar Charger + Steel Side Boards from Lift-a-Load EPT4-314/316/514/516 (Jill, via Admin → Options); the old `hs_lock` error (v11) is resolved by v12 — safe to mark Done.

## v15 — 2026-11-06 (revisions always use today's prices)
- **Incident:** Q4D0301.4 (Bigfoot Forklift, IPT4-816) showed the 2-1/2" Pintle Hitch at **−$73**; total $30,109.50 vs $30,175.20 on .3 (−$73 × 0.9 after the 10% discount).
- **Root cause (traced in the live data + Activity log):** the −$73 came from the IPT4-816 Excel template's Options tab (its Proposal page says N/C) and was carried into the setup data. Q4D0301 froze that price list on Oct 8. .1–.3 never picked a hitch, so the default ball coupler ($0) priced. Jill set the pintle to $0 in Admin on Oct 16. On Nov 5 the revision copied the Oct 8 frozen list, Jill picked the pintle, and −$73 applied. The "price list has changed" warning only checked the base price, so nothing flagged it.
- **Fix (Allie chose: revisions use today's prices):** Revise/Duplicate/Next-size-up always load the current price list and record what changed (note on Pricing + Summary). Drafts get a line-by-line warning (every equipment/option line in use, not just base) with "Update to current prices", which records what moved. Done quotes never change. Setup file −$73 removed.
- **Tested locally:** replayed the exact scenario (−$73 → finish → set $0 → revise → pick pintle) = $0, spare-tire change recorded, Done quote untouched, duplicate + next-size-up OK, draft warning + Update button verified on screen.
- **Not fixed by the app:** Q4D0301.4 itself — Allie/Jill correcting it manually. Q4D0300 (Done) also sits on older option prices (10K winch, spare tire & wheel, D-ring); only matters if revised, and v15 handles that.

## v16 — 2026-12-02 (Activity logs every catalog edit) · Jim Streitmatter added as Admin · LIVE 12-02
- **Trigger:** [[03 - Resources/People/Engineering & Product/Jim Streitmatter|Jim]] emailed (12-02, "4D Option P/N's") after Jill showed him the app. He wants to check that option part numbers match Acumatica and are on each trailer's BOM (op 0030 "4D Finishing – SELECTABLE OPTIONS"). Jill's old spreadsheets had wrong entries before. Allie replied that the app doesn't sync to Acumatica and inherits any template errors.
- **Access:** Jim added 12-02 as **Admin**, title Lead Engineer, *not* in the rep picker (`can_quote=0`). He picks his own password at first sign-in. Allie chose Admin so he can fix P/Ns himself.
- **Why v16:** before v16, Activity logged only price changes, copies, settings and users. **Part-number, description and add/delete edits were invisible.** v16 logs every model/option edit field by field (old → new, who). Adds, removes and list copies are logged with model names. Reorders aren't logged. A "Catalog edits only" filter was added. Activity shows as cards on phones. No database step.
- **Baseline before Jim's access:** `data/catalog-snapshot-2026-12-02.txt` in the app folder (all 19 models + 296 items, pulled live 12-02). Diff against it for anything changed before v16 went live.
- **Cross-check, live catalog vs Jim's "Current Master List 4DG 5-9-2024" (options chart is older than Jill's current prices, so P/Ns only):**
  - All 19 model P/Ns match.
  - **EZ-Track:** the app uses new P/Ns 17190/17191/17192 (Jim's IPT4-816 BOM screenshot confirms 4D-17192). The sheet still shows 11867-xx. **EPT4-514 is still 11867-14 in the app** while EPT4-314 (same 14' size) is 17191, so probably a miss. EPT4-716 EZ-Track is $3,400 vs $4,350 on the other 16' models.
  - **Extra D-Ring:** the app uses P200120 everywhere except IPT4-716 (06383). The sheet says 06383.
  - **3-axle IPG6:** special paint 15461 in the app vs **15399** on the sheet; 5th-wheel ball 15459 vs **16026** (920/1020; the sheet says the 1120 has none); Star Trac + 8K winch offered in the app but NA on the sheet; spare tire 12954 vs **12544** on the 920/1020.
  - **8K winch 12785** offered on IPT4-816 + IPG4-816, but the sheet says NA (they get the 12K, 12919). Jim's IPT4-816 BOM lists only 12919, 17192, 12519, 06634, 12954.
  - **Aluminum wheels:** IPT2-312 06669-2, IPT4-516 "6669-4", IPG4-516/616 06669-4. The sheet says 06669 for Lo Riser.
  - IPG4-716 Star Trac: app 12519 vs sheet "21519" (likely a sheet typo).
  - Not on the sheet: Remote Power Cord 12783 and Barricade 12510 (all Lo Riser), 10K winch 17185 (EPT4-516). Steel Side Boards are gone from every Lift-a-Load, and Solar from all but EPT4-716 (Jill's Feedback item, done).
  - Leading-zero inconsistency: some P/Ns are stored as 6634/6669-4/6203 vs 06634/06669-4/06203 elsewhere.
- **12-02:** v16 deployed by Allie. She emailed Jim (cc Daniel) the sign-in steps, where the part numbers live in Admin, and the mismatch list above as things to check. Jim is asked to check with Jill before changing prices.
