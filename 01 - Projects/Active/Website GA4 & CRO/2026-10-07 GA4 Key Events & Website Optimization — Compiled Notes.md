---
type: project
status: superseded-by-master-plan
created: 2026-10-07
tags: [website, ga4, gtm, cro, seo, geo]
related:
  - "[[2026-05-14 MTM Trailers × Session Interactive _ Strategic Review]]"
  - "[[Allie Mikenas and Tyler Lane  Session Interactive]]"
  - "[[2026-05-05 Marketing Management]]"
  - "[[2026-09-24 Marketing Planning]]"
  - "[[2026-09-28 Demand Gen & Lead Source Research (MJ Homework)]]"
  - "[[2026-10-01 Marketing Presentation — Slides & Talk Track]]"
  - "[[2026-08-05 SimpleTexting Inventory Pop-up Removed]]"
---

# GA4 Key Events & Website Optimization: Compiled Notes

> **2026-10-20:** Execution now lives in [[2026-10-20 GA4, CRO & GEO — Master Project Plan]] (owners, instructions, phases). This note stays as the audit source.

**Sources:** Session Interactive *Digital Growth Program* deck (May 2026), Tyler Lane's Apr 23 discovery-recap email (saved as the mislabeled "Nate Tower" docx), Perrill *AI Visibility Report* (Apr 2026), plus the vault notes linked above. Original files are in ~/Downloads.

> **Who's who (corrected 2026-10-22):** Session Interactive = Tyler Lane (CEO): the Digital Growth Program deck (GA4 / CRO / SEO). **Perrill = Nate Tower (President, ntower@perrill.com)**: the AI-visibility/GEO report (Apr 23, 2026, after the Digital Summit consultation), **no GA4 content**. The written SEO/CRO report saved as "MTM Report- Nate Tower - Session Interaction.docx" is **Tyler Lane's (Session Interactive) email of Apr 23, 2026, "MTM Trailers: SEO/GEO Discovery Recap"**, verbatim; the filename's "Nate Tower" is a mislabel (confirmed by Gmail cross-check 2026-10-22). Cultivate = the web agency on retainer (WordPress site). **Cultivate does NOT own Gravity Forms (confirmed by Cultivate, noted 2026-10-07). MTM handles forms in-house.**

## 1. GA4: what's broken (Session audit, May 2025 to May 2026)

| Event | Fires? | Key Event? | Notes |
|---|---|---|---|
| `trailer_inquiry` | ✓ 1,022 | ✗ | Primary lead event (dynamic Gravity Form on trailer pages) |
| `get_a_quote_inquiry` | ✓ 228 | ✗ | Probably the static form on /get-a-quote (confirm with Cultivate) |
| `contact_form_submission` | ✓ 122 | ✗ | General contact |
| `generate_lead` | ✗ not firing | — | Configured, no data |
| `newsletter_signup` | ✓ 324 | ✗ | Engagement signal (secondary) |

- **Zero Key Events**, so no conversion baseline for any channel and nothing feeding Google Ads bidding from GA4.
- **Build-a-trailer configurator:** no completion tracking.
- **No source/medium attribution verified on form submissions.** No landing page → form → sales funnel view.
- Tyler (5/14): keep unique forms as **separate Key Events** instead of merging them. Consider a **unique thank-you page per form** (e.g. `/trailer-inquiry/thank-you`) so the destination URL works as a clean conversion signal. Allie: one thank-you page exists today, tied to the configurator, and it needs testing to see whether it covers all forms.
- **Heatmaps:** Hotjar or **Microsoft Clarity** (Clarity is free; Session quoted $5–10/mo for Hotjar). Set it up alongside the Key Events. Use it for rage-clicks, scroll depth to the CTA, and form-field abandonment.
- Session framed all of this as a **"configuration fix, not a rebuild," Month 1 / Priority 0.**

### Caveats to keep in mind
- Session's "Paid Social = 87.87% of traffic, converts 0.07%" and "Organic = 2.42% of sessions, 1.14% key-event rate" figures use **GA total sessions, which are bot-spam polluted** (see Paid Media Tracker debrief; it's why the tracker shows organic only). GA also logged 863,981 "direct" sessions in 12 months. Don't repeat the paid-social number to MJ until a bot filter is in place.
- Where conversions actually close is offline (sales team). The GA4 Key Event is the *form submit*; HubSpot remains the source of truth for leads/SQLs (`hs_lead_status = CONNECTED`).

### Related existing issues found in the vault
- **GTM container `GTM-WV4SJ6R`** (we have access; removed the SimpleTexting tag 2026-08-05). Leftover trigger "Trailer Inventory Pages" can be deleted.
- **Thank-you page phone number** routed to a recording (6/30). Should be the main line 708.831.2090. Verify it's fixed.
- **Gravity Forms** (8/4): needs a Rental/Used routing filter, and a **state-property sync bug between HubSpot ↔ Gravity Forms**.
- **AI referral traffic** (GA4 exploration, 4/13): ~145 AI sessions / 12 mo (ChatGPT 125, Perplexity 8 high-engagement). Treat it as a floor and check quarterly.

## 2. CRO findings (Session deck + Nate report + 5/14 call)
- **Homepage:** video hero with **no CTA/clickable element**. Social proof sits below the fold, financing (MTM Capital) is buried in the nav, the newsletter is mid-page, and there's no persistent CTA on scroll. Green elements *look* clickable but aren't, so heatmaps would show rage clicks.
- **CTA chaos:** four competing CTA styles (red/white/blue/green). Recommendation: one consistent red "Get a Quote."
- **Get-a-Quote page:** two-click path, form below the fold behind a jump link, no confirmation UX, no response-time expectation ("24-hr turnaround"), no human element, fields not prioritized. Recommendation: form above the fold, minimal fields up front, a named contact or team photo, and fleet references next to the form.
- **Product pages:** no trailer-specific social proof, no persistent CTA, no FAQ section, no schema.
- **/trailers-for-sale converts at 1.41% organic** (the best on site). Replicate its pattern on the product templates.
- **Mobile:** 65% of GSC clicks, but the mobile nav is structurally different from desktop and neither has a persistent CTA. Needs its own audit.
- **Spanish translation** only works on the homepage and reverts to English on other pages. Core pages first.
- **Homepage = 27–59% of organic sessions** (deck vs report). Traffic needs pushing to product/category pages.

## 3. SEO / technical (supporting, mostly not GA4)
- **HTTP + HTTPS homepage both indexed** (splitting authority). Fix: 301 + canonical.
- 148 indexed / 14,181 crawled-not-indexed / 13,366 redirect pages.
- **Schema almost absent** (FAQPage, Article, Organization, Product). Note the 5/5 discrepancy: Cultivate claims schema exists. Verify.
- **Cannibalization:** two pages compete on "end dump trailer" (pos 4 & 16; GSC avg 10.3, 15,775 impr, 33 clicks, 0.21% CTR).
- Gaps: "dump trailers" 9,900/mo (pos 67), "used dump trailer for sale" 4,400 (pos 94), "aluminum dump trailer" 1,000 (30+), "end dump trailers for sale" 1,000 (pos 13 / not top 50).
- **Build steel and aluminum category pages** (parent → FF/QF/frameless).
- Core Web Vitals are clean, so speed isn't the problem.
- 121 referring domains, Authority Score 10 (low).

## 4. GEO / AI visibility (Perrill + Session)
- MTM is **#1 of 15 at 26.1% visibility** (East 9.6%), 11.7% first-position, **64% sentiment** (lowest of the visible competitors).
- 21 of 49 prompts get zero visibility. The biggest gap is **steel vs. aluminum comparison** (14 prompts). Also aggregate hauling, construction hauling, and direct-to-customer.
- Product pages carry ~0% brand attribution (homepage 53%). Add explicit brand language to titles/H1s/meta.
- The LinkedIn pulse article earns 26 citations. Keep doing it.
- Outreach targets: constructiontrailerspecialists, YouTube, thetruckersreport, midcosales, kenfeagin, haulit, wallworktrucks, forconstructionpros, Reddit.
- Content asks: steel vs. aluminum page, frame vs. frameless guide, factory-direct explainer, aggregate-hauling series.

## 5. Where this sits in the 2027 plan
- "Fix GA4 key events" is listed under **Optimize Collateral** (10/1 presentation) and as **Q4 2026 step 2** in the MJ demand-gen homework: *"Nothing else can be measured properly until this is done."*
- GEO/AI website agency partner = Q4 pilot, partner in 2027 (Brooke Weller / Marketspire are also on the list).

## 6. Proposed split (draft, to discuss, 2026-10-07)

### Merve (Google media buyer): GA4 / GTM / Ads admin
- [ ] Audit the GA4 property and GTM `GTM-WV4SJ6R`: what each event's trigger is, and why `generate_lead` isn't firing
- [ ] Mark `trailer_inquiry`, `get_a_quote_inquiry`, `contact_form_submission` as **Key Events** (keep them separate). `newsletter_signup` = secondary
- [ ] Configurator completion = a GTM trigger on the **existing configurator thank-you page** URL, marked as a Key Event
- [ ] Map which thank-you URL each form lands on. If forms share one page, tell them apart by the form event (or a form ID/URL parameter), not by the page alone
- [ ] Verify source/medium attribution carries through on form submits
- [ ] Turn on GA4 internal and bot traffic filters, then re-check Session's channel numbers
- [ ] Install **Microsoft Clarity** via GTM (free)
- [ ] Link GA4 ↔ Google Ads. Import Key Events as **secondary** conversions first; making them primary changes bidding
- [ ] Clean up the leftover "Trailer Inventory Pages" GTM trigger

### MTM in-house (Allie / Merve): Gravity Forms
- [ ] Confirm which form fires which event (dynamic trailer form vs. static /get-a-quote form vs. contact)
- [ ] Thank-you pages **already exist** (form submission + configurator). Confirm the URLs, whether they're unique per form, and that the phone number = main line 708.831.2090 (the 6/30 issue)
- [ ] Fix the HubSpot ↔ Gravity Forms state-property sync, and add the Rental/Used routing filter

### Cultivate (site only)
- [ ] CRO: CTA in the homepage hero, one consistent red "Get a Quote," persistent CTA on scroll, quote form above the fold, mobile nav parity with desktop
- [ ] Technical: HTTP→HTTPS 301 + canonical; verify Cultivate's claim that schema exists

### Allie
- [ ] Decide the primary conversion event
- [ ] Review Clarity data after ~30 days
- [ ] Steer content (steel vs. aluminum page, product-page FAQs) and choose the GEO/SEO agency partner

### Open questions
1. Does Merve have Editor/Admin on GA4 + GTM, or does access need to be granted first?
2. Is Google Ads currently optimizing to its own conversion tag, or to nothing? This decides whether the Ads import is safe now or needs a careful switchover.
3. ~~Per-form thank-you pages vs. GTM-only~~ **Resolved 2026-10-07:** thank-you pages already exist (forms + configurator). Remaining question: does each form have its own thank-you URL, or do they share one? This decides whether Merve tracks by URL or by form event.
4. Who in-house owns Gravity Forms changes (the sync bug, routing): Allie, Merve, or a WP contractor?

## 7. Ask for Merve (high-level, she self-selects what she can take)
Simple list, not step-by-step. Whatever she can't take, Allie does.

**GA4 / GTM**
- Mark the form submission events as Key Events (trailer inquiry, get a quote, contact)
- Track configurator completions (configurator thank-you page)
- Figure out why `generate_lead` isn't firing (fix it or remove it)
- Make sure form submissions carry the right traffic source
- Filter bot/spam and internal traffic out of GA4
- Install Microsoft Clarity (heatmaps)
- Connect the Key Events to Google Ads
- Clean up old/unused GTM tags and triggers

**Gravity Forms**
- Fix the state field not syncing from Gravity Forms to HubSpot
- Add Rental/Used routing
- Confirm which thank-you page each form lands on, and that the main line 708.831.2090 is on it
