---
type: reference
created: 2026-07-23
---

# Decision Log

A running record of **decisions and the *why* behind them** — especially the
**dead ends** (things we tried or considered and found weren't possible / not
worth it). The point is to stop us re-litigating settled calls and repeating
work we already ruled out.

Newest at the top. Each entry:

- **Decision** — what we settled on.
- **Why** — the reasoning, in a sentence or two.
- **Rejected / not possible** — alternatives we ruled out and why (the part that
  saves us next time). "—" if none.
- **Ties to** — related note, doc, or `[[link]]`.

Tag each entry so it's filterable: `#decision/automations`, `#decision/product`,
`#decision/copy`, `#decision/systems`.

Sibling logs: [[System & Command Log]] (what commands were run + why) ·
`04 - Archive/Retired System/Handoffs/` (end-of-session handoffs). This log is for *decisions*, not
commands or transcripts.

> *Seeded 2026-07-23 from existing project knowledge (memory, automation docs,
> and this session). Pending Allie's review — edit freely.*

---

## 2026-12-17 — Uptime Club is public but paused `#decision/product`
**Decision:** The Uptime Club launched publicly in July 2026 and is now paused. It is not confidential. No new Club copy unless Allie revives it.
**Why:** The launch did not land well, so Allie paused it.
**Replaces:** the "Confidential" line in the 2026-05-27 ESA entry below.
**Ties to:** `01 - Projects/Parked/Uptime Club/`, `CRITICAL_FACTS.md`

## 2026-11-11 — The 7-year warranty covers 2027 models only `#decision/product`
**Decision:** The 7-year warranty (Uptime Protection) is tied to **2027 model** end dumps. 2026 and earlier are 5-year. Never write "2027+", "2027 and forward", "permanent" or "evergreen", and say nothing about 2028 coverage.
**Still true:** first 3 years at 100%, then prorated. Proration is not the warranty shrinking.
**Replaces:** the 2026-05-27 "evergreen" entry below.
**Ties to:** `Copy Voice & Standards.md`, `CRITICAL_FACTS.md`

## 2026-12-03 — Promo landing pages are built with Cultivate's WordPress Campaign Kit `#decision/systems`
**Decision:** From now on, promo LPs are built on mtmtrailers.com with the **Campaign Landing Page** template, starting from Cultivate's Claude Code kit at `~/Documents/mtm-campaign-kit/`. Each campaign gets its own `pages/<name>/page.html`. Takedowns are scheduled with PublishPress Future plus a Redirection rule to Get a Quote.
**Why:** Allie keeps full design control (HTML and scoped CSS live in the page), while the header, footer, building blocks and countdown come from a version-controlled template that Cultivate maintains and tests.
**Rejected / not possible:** HubSpot LPs for promos. The Privacy Policy template workaround (Christmas 2026 stays on it through Dec 31 only). Scripts inside the page: they go to Cultivate to add to the template, because they can act differently for visitors under caching and optimization and can break the form or tracking.
**Ties to:** [[Promo Landing Page Build (WordPress Campaign Kit)]]

## 2026-11-20 — Rental & Used lead tasks carry the customer's form comment `#decision/automations`
**Decision:** All 4 Create task actions in HubSpot workflow *Lead Assignment (Rental & Used)* (1797039726) now include `Customer comments: {{ enrolled_object.message }}`.
**Why:** The form's "Questions" box (= contact property **Message**) holds info leads leave for the rep, and Ken's tasks weren't showing it (e.g., Mauricio Ortiz's trade-in note).
**Rejected / not possible:** — (Limit: the value is captured at task creation, so a quick resubmission's added text won't appear.)
**Ties to:** [[HubSpot — Lead Assignment (Rental & Used) Workflow]]

## 2026-10-26 — Quote-Sent auto-close: branch one day under the delay; protect recently contacted deals in cleanups `#decision/automations`
**Decision:** The auto-close workflow's branch checks "entered Quote Sent more than **59** days ago" while the delay runs to 60 days. When stranded deals are bulk-closed, deals with a contact logged in the last 30 days are left open.
**Why:** HubSpot reads "more than 60 days ago" as before the start of the day 60 days back. A deal released at exactly 60 days always failed that check, so the workflow closed **nothing** from at least 9/22 to 10/26 (proof: ISBTrucking23RB run log took "None met" on 10/13). Protecting recently contacted deals (Allie's call, same as 9/28) keeps active conversations from being closed.
**Rejected / not possible:** Waiting for the stuck deals to clear themselves. Deals that end on "None met" never re-enroll, so they had to be bulk-closed by hand (127 closed, 34 protected). Re-enrolling all 161 through the workflow was offered but would have closed the 34 protected deals too.
**Ties to:** `_Meta/Automations/hubspot-quote-autoclose.md`; check routine `trig_016Lk4PpoLn1yY4yQGuXZd4d` (Wed 10/28)

## 2026-07-23 — Retired the vault Dashboard + Home; kept the brand CSS `#decision/systems`
**Decision:** Deleted `Dashboard.md`, `Vault Dashboard.base`, `Home.md`, and the `MTM Visual Style.md` swatch page. **Kept** the `mtm-brand.css` snippet (vault stays on-brand).
**Why:** Allie never referenced the dashboard — a dashboard only earns its keep as a starting point, and it wasn't one (orphaned, nothing linked to it, didn't open on startup). Home.md was an empty, redundant second "command center." The swatch page was a demo with no real content.
**Rejected / not possible:** Making the dashboard a startup page to drive adoption — Allie doesn't want it at all. The `fresh`/`aging`/`stale` aging-callout system stays defined in the CSS but is deliberately **unused** (no forced workflow); revisit only if an action-tracking habit is wanted.
**Ties to:** files moved to macOS Trash (recoverable); [[System & Command Log]]

## 2026-07-23 — Health-check is recovery-aware (stops stale re-alerts) `#decision/automations`
**Decision:** An error / `claude failed` line only counts as a live problem if **no clean run completed after it**. Once a later run finishes clean, the stale error stops alerting.
**Why:** A one-time transient hiccup (e.g. a single `claude failed`) that the next run already recovered was re-pinging the phone for up to 26h — nuisance alarms erode trust in the watchdog.
**Rejected / not possible:** Simply widening/narrowing the 26h window — wouldn't distinguish "recovered" from "still broken." A genuinely broken job (latest run ended dirty) still alerts.
**Ties to:** `_Meta/Automations/health-check.md`, [[System & Command Log]]

## 2026-07-23 — Copy-sync uses ORIGINAL Social Copy columns, ignores "Revised" `#decision/copy`
**Decision:** When the Social Copy sheet tab has `Revised Headline/Body/Description`, the sync writes the **original** columns; the Revised columns are ignored.
**Why:** Allie's call — the vault Copy Library is the approved-original bank. The revised section is used for working draft variations, not final approved copy. 
**Rejected / not possible:** "Prefer revised, else original" and "write both, labeled" were both offered and declined.
**Ties to:** `_Meta/Automations/copy-sync.md`. NOTE: the sheet header is matched *exactly* — adding/renaming/reordering columns silently skips the whole tab (logged as WARNING, no alert). This is exactly what happened 2026-07-20 → 2026-07-23.

## 2026-07-22 — Granola scrub is verbatim-delete-only (never rewrites) `#decision/automations`
**Decision:** The personal-content scrubber only deletes exact verbatim spans the model returns; it never paraphrases or rewrites. Untouched originals (note + transcript) are copied to `~/mtm-granola-private-originals/` (OUTSIDE the vault) before any edit.
**Why:** Rewriting risks silently altering meeting facts; delete-only is auditable and reversible. Originals live outside the synced vault (the vault syncs across devices via Obsidian Sync) so removed personal content isn't re-synced.
**Rejected / not possible:** Letting the model rewrite/summarize sensitive passages — too easy to corrupt the record with no audit trail.
**Ties to:** `_Meta/Automations/granola-scrub.md`

## 2026-07-10 — Failure alerting must NOT depend on Claude `#decision/automations`
**Decision:** The health-check alerts via **ntfy phone push + Mail.app email**, with zero Claude/AI involvement.
**Why:** The most likely failure is a dead Claude CLI login (e.g. the Team-plan migration) — a Claude-based alerter would be dead too and stay silent.
**Rejected / not possible:** **ntfy's email bridge** (would've avoided needing a Mail account) — requires a **paid** ntfy plan. Also learned: **Mail.app silently drops mail if no enabled account is signed in** (it once reported success while dropping the message) — so the script now pre-checks for an enabled account.
**Ties to:** `_Meta/Automations/health-check.md`

## 2026-07-10 — launchd jobs run the venv python binary directly (no shell wrapper) `#decision/systems`
**Decision:** Every vault-touching launchd plist invokes its venv `python` directly, never via a `run.sh` wrapper. The two Granola jobs share one Full-Disk-Access-granted interpreter (`~/mtm-granola-verify/venv/bin/python`).
**Why:** macOS grants Full Disk Access to the *launched binary*. A shell wrapper would be the launched binary, so the Python underneath wouldn't inherit FDA and vault writes would fail.
**Rejected / not possible:** Convenient `run.sh` wrappers in the plists — break FDA.
**Ties to:** `_Meta/Automations/README.md`

## 2026-07-10 — verify.py: single-instance lock + Sunday backstop; never casually --backfill `#decision/automations`
**Decision:** verify has a single-instance lock; its standalone launchd job is a **Sunday 07:30 backstop** (moved off Friday 08:00). It effectively runs daily anyway via the filer's verify-first pass.
**Why:** The old Friday 08:00 slot **raced the filer**; the lock + backstop prevents two verifies clobbering each other. `verify.py --backfill` re-verifies EVERYTHING = heavy Opus spend, so it's never run casually.
**Rejected / not possible:** Running verify as a second daily job independent of the filer — caused the race.
**Ties to:** `_Meta/Automations/granola-verify.md`

## 2026-07-10 — Filer aborts filing if scrub-first or verify-first fails `#decision/automations`
**Decision:** If scrub or verify fails, the filer stops — no note leaves `_Granola Inbox/` unscrubbed/unverified.
**Why:** A note must never be filed into the vault with personal content still in it or an uncorrected transcript.
**Rejected / not possible:** Filing anyway and fixing later — risks personal content landing in shared/organized folders.
**Ties to:** `_Meta/Automations/README.md`, `granola-filer.md`

## 2026-07-09 — Drive PDF re-branding: stage in My Drive, then copy_file `#decision/systems`
**Decision:** To push a locally-edited PDF back into a Drive folder, write it into the **local My Drive mount**, let it sync, find its fileId, then server-side `copy_file` into the target folder. Edit PDFs locally with PyMuPDF (`fitz`).
**Why:** `create_file` with inline base64 **fails for files >~100KB** (base64 blows the output-token limit). "Shared with me" folders **aren't mounted locally** (only My Drive + Shared drives), so you stage in My Drive and copy into the shared target.
**Rejected / not possible:** Direct base64 upload of real PDFs (too big); writing straight into a shared folder locally (not mounted).
**Also:** the brand logo SVG uses CSS-class fills — **fitz ignores `<style>` classes and renders it black**; string-replace the class fills to inline `fill="#…"` before rasterizing.
**Ties to:** [[drive-pdf-branding-workflow]], [[mtm-brand-assets-and-render-workflow]]

## 2026-07-09 — Don't drop deliverables straight into shared/live Drive folders `#decision/systems`
**Decision:** Stage or send deliverables for review first; don't write into shared/live Drive folders without approval.
**Why:** Shared folders aren't locally mounted, and the Drive MCP can't delete or move — a wrong drop can't be cleanly undone.
**Rejected / not possible:** Treating shared folders like a scratch space.
**Ties to:** [[review-before-touching-live-folders]]

## 2026-06-02 — Copy-sync defaults to LIVE (opposite of the Granola scripts) `#decision/automations`
**Decision:** `sync.py` runs LIVE by default and needs `--dry-run` to test. (The Granola scripts are the reverse: dry-run by default, `--write` to act.)
**Why:** Sync is append-only and idempotent — a live run with nothing new appends nothing, so a safe default is fine. The Granola scripts *modify* notes, so they default to dry-run.
**Rejected / not possible:** —
**Ties to:** `_Meta/Automations/copy-sync.md` ⚠️ this opposite-convention is a known foot-gun; check the mode before running by hand.

## 2026-05-27 — ESA (Extended Service Agreement) aborted; "Uptime Protection" is the public warranty name `#decision/product`
**Decision:** The ESA concept is **dropped**. The 7-year limited warranty is now **standard** on all 2027 end dumps (not ESA-delivered). Its approved public brand name is **"Uptime Protection."**
**Why:** ESA was too regulated/complex to deliver. Do **not** treat "ESA" as a live product or use the term in any material.
**Rejected / not possible:** ESA as a sellable product.
**Replaced 2026-12-17 (Club is public but paused; see that entry).** Original: **Confidential (not public):** the **Uptime Club**, the **loaner program**, and **membership pricing** stay confidential until launch — distinct from the public warranty brand.
**Ties to:** `04 - Archive/Uptime Club — ESA Concept (Aborted).md`

## 2026-05-27 — The 7-year warranty is evergreen, not a promo `#decision/product`
**Replaced 2026-11-11: the 7-year warranty covers 2027 models only. Do not use "2027+" or "evergreen". See that entry.**
**Decision:** The 7-year warranty is a **permanent** standard on **2027+ end dumps**. **2026 models and earlier stay on the prior 5-year warranty** (forward-looking only). Coverage: first **3 years at 100%**, then **prorated** over the remaining term.
**Why:** Allie's correction — the *proration of coverage value* is NOT the *warranty phasing out*. Never describe it as temporary or "phasing out."
**Rejected / not possible:** Framing it as a limited-time promo.
**Ties to:** `Copy Voice & Standards.md`

## Standing — Team-plan migration breaks CLI auth + connectors `#decision/systems`
> **Update 2026-11-04:** MTM is on the Team plan (Allie migrated 2026-07-20). The lesson still applies to any future account change or forced re-login.
**Decision / known fact:** Migrating the Claude account to the MTM Team plan **kills the CLI OAuth login and connectors**; both Granola jobs fail until `claude` is re-logged-in. Runbook: `~/mtm-migration/preflight.sh` → migrate → re-login → `postflight.sh` (probes auth + Opus).
**Why:** The Granola pipeline rides the Claude login session (no API key). copy-sync is unaffected (Google service account).
**Rejected / not possible:** Assuming automations survive the migration untouched — they don't.
**Ties to:** [[claude-team-plan-migration]], `_Meta/Automations/migration-scripts.md`
