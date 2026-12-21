---
type: workflow
status: active
tags: [website, wordpress, landing-page, promo, workflow, cultivate]
created: 2026-12-03
---

# Workflow: Promo Landing Page Build (WordPress Campaign Kit)

**This is how we build promo landing pages from now on** (Allie, 2026-12-03). Promo pages live on **mtmtrailers.com (WordPress)** using Cultivate's **Campaign Landing Page** template. We no longer use HubSpot LPs or the Privacy Policy template workaround for this.

**To repeat it, tell Claude:** "Build a landing page for the [campaign] promo." Claude should open the kit folder and follow this note without asking you to re-explain.

---

## Where things live

| Thing | Where |
|---|---|
| Kit (working folder) | `~/Documents/mtm-campaign-kit/` (open Claude Code here) |
| Original zip from Mark | `~/Documents/mtm-campaign-kit-original-2026-12-01.zip` (unchanged backup) |
| Kit's Claude instructions | `~/Documents/mtm-campaign-kit/CLAUDE.md` (Cultivate's; don't edit, a new kit version would overwrite it) |
| Starter page | `~/Documents/mtm-campaign-kit/starter/page.html` |
| Each campaign's page | `~/Documents/mtm-campaign-kit/pages/<campaign-name>/page.html` |
| Preview tool | `./preview.sh pages/<campaign-name>/page.html` |
| Source email | Gmail thread "Quick sanity check on a draft page before it goes live" with Mark Wierda (Cultivate), his 2026-12-01 reply with `mtm-campaign-kit.zip` |

---

## Steps

### 1. Start the page
Copy `starter/page.html` to `pages/<campaign-name>/page.html`. One file per campaign. Don't edit the starter itself.

### 2. Build it with Claude
Open `~/Documents/mtm-campaign-kit` in Claude Code and describe the campaign. Claude reads the kit's `CLAUDE.md`. Key rules from it:
- Keep the `<!-- wp:html -->` / `<!-- /wp:html -->` wrapper as the first and last lines. Without them, WordPress adds stray `<p>`/`<br>` tags.
- One `<style>` block at the top. Scope **every** selector to the page's root ID (e.g. `#christmas-2026 .hero`).
- Root element: `<article id="..." class="mtm-campaign" data-campaign ...>` to get the building blocks (`mtm-campaign__section`, `__title`, `__card`, `__band`, `__countdown`, `__grid`, etc., and `light-bg-form` around the Gravity Form).
- Use theme variables: `var(--mtm-red)`, `--mtm-charcoal`, `--mtm-sage`, `--mtm-light-gray`, `--mtm-white`, `--mtm-font` (Montserrat).
- Images from the WordPress Media Library (`https://www.mtmtrailers.com/wp-content/uploads/...`). Upload new ones there first.
- **No scripts in the page.** The template already runs the countdown. If a page needs any other script, send it to Cultivate to add to the template.

Layer MTM's own rules on top: [[Copy Voice & Standards]], use exact approved names, and the promo's own copy rules (e.g. "FREE" in caps, no end dates in public copy when the promo might be extended).

### 3. Set the countdown and end dates (on the root `<article>`)
- `data-campaign-countdown-end`: when the countdown hits zero, the tiles hide and the `data-campaign-countdown-ended` message shows. The page keeps running.
- `data-campaign-offer-end` (optional): after this, an open page shows only the `data-campaign-expired` section ("This offer has ended").
- Always include the Central offset **for that date**: `-06:00` early Nov to mid-March, `-05:00` mid-March to early Nov.
- Replace the starter's 2030 placeholder dates. No deadline → remove both attributes, the countdown, the ended message and the expired section.
- Keep the `hidden` attribute on the ended message and expired section.

### 4. Preview
`./preview.sh pages/<campaign-name>/page.html` opens it in the browser with the live site's styles. Check at about 390px, 768px and 1366px wide. The header and footer are placeholders, and **the form shows as text. That's expected.**

### 5. Put it in WordPress
1. Pages → Add New. Add the title.
2. Page Attributes → Template → **Campaign Landing Page**.
3. Click **Save Draft before pasting anything.** On reload, the editor becomes plain HTML only (no Visual tab).
4. Paste the whole `page.html`. Replace the comment in the quote section with the page's Gravity Forms shortcode (e.g. `[gravityform id="2" title="false"]`).
5. Preview in WordPress, check the real form and header, then publish. Check the published page **logged out** too (caching).

### 6. Schedule the takedown (WordPress, not the page code)
The page dates only change what an open page shows. To actually take the page down, use **PublishPress Future**: the **Future Actions** box on the right of the page editor moves the page to Draft at the cutoff, and a **Redirection** rule sends the address to Get a Quote. Cultivate set this up for Christmas 2026 and can help set it up for each campaign. Confirm the date, timezone and redirect destination, then test it.
- **Extending a promo:** change the date in the Future Actions box.

---

## Editing a live page
WordPress has the current version. Copy the page's code out of the WordPress editor into its `page.html` first, edit with Claude, then paste the whole thing back. Use WordPress **Revisions** to undo a save.

## Troubleshooting
- **Styles disappear after saving:** only Administrators/Editors can save `<style>` blocks (unfiltered HTML). Ask Cultivate to check the account.
- **Needs a new script, theme change or takedown setup:** contact Cultivate (Mark Wierda). Forms are still in-house; Cultivate doesn't own Gravity Forms.

---

## Named effects to ask for

Claude builds a plain layout unless an effect is named in the brief. These three fit MTM pages. Name the one you want when briefing a page.

| Effect | What the visitor sees | MTM use | What it needs |
|---|---|---|---|
| Before/after slider | Drag a divider across one photo to reveal a second | Lo Riser® raised vs. lowered, steel vs. aluminum | Two photos from the same angle. Needs a script, so it goes through Cultivate |
| Exploded view | Scrolling pulls the trailer apart into labeled parts | Product page, Uptime Protection coverage | Layered renders or a 3D model from engineering |
| Image accordion | Hover one photo and it widens while the others narrow | Model lineup, trailer line links | Real trailer photos. Styles only, no script |

- Skip the showy ones (cursor-chasing buttons, particle portraits, text-character video, liquid distortion). They read as corporate polish to haulers.

---

## History
- **2026-11-18:** Christmas Comes Early 2026 page built by hand in WordPress on the Privacy Policy template, with styles and script in the page. Allie asked Cultivate for a sanity check.
- **2026-11-24:** Cultivate built the **Campaign Landing Page** template from that page and showed the Christmas page on it on staging. They asked to keep scripts out of pages.
- **2026-12-01:** Template live on the site. Mark sent the Claude Code kit. The Christmas 2026 page **stays on its current template** through the end of the promo. It goes to Draft and redirects to Get a Quote at 11:59 p.m. Central on Dec 31.
- **2026-12-03:** Kit saved to `~/Documents/mtm-campaign-kit/`. This became the standard process for promo LPs.
- **2026-12-04:** 4D Pull Together Package page built from the kit and published at /pull-together-package/ (page 5079). Created through the WP REST API from the logged-in Chrome session (template slug `template-campaign-landing-page.php`). Images went to the Media Library first.
