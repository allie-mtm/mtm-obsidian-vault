---
type: project
status: active
created: 2026-10-22
tags: [website, cro, seo, cultivate, triage]
related:
  - "[[2026-10-20 GA4, CRO & GEO — Master Project Plan]]"
  - "[[2026-10-07 GA4 Key Events & Website Optimization — Compiled Notes]]"
---

# Website Optimization — Triage List

Website-optimization work pulled from the two audits (Tyler Lane / Session Interactive, and Nate Tower / AI Visibility). GA4/tracking items live separately (Merve's list); content/outreach strategy lives in the GEO plan. Suggested owners are a starting point — fill the **Owner** column during the Cultivate conversation.

> **Forms are Gravity Forms, which Cultivate does NOT own.** Anything touching form fields, routing, or thank-you pages is in-house.
> **Pattern:** Cultivate can build almost all of this, but is blocked until we hand over content (FAQs, category copy, bios, social proof). Sequence = we produce content → Cultivate implements. Genuine hire-out candidates = schema, cannibalization fix, mobile/CRO audit (the technical gaps Cultivate was flagged weak on).

## Technical / SEO foundation
| Item | Notes | Suggested | Owner |
|---|---|---|---|
| ⚠ AI search crawler access (robots.txt) | **HubSpot AEO flagged this High (2026-10-30).** Confirm robots.txt isn't blocking AI crawlers — GPTBot, OAI-SearchBot, PerplexityBot, ClaudeBot, Google-Extended. **Cultivate added bot protection summer 2026** — likely a conversation, since that protection may be blocking the very crawlers AEO needs. AI engines can't cite pages they can't crawl, so this gates the whole GEO effort. | Cultivate (verify + allowlist AI bots) | |
| HTTP/HTTPS canonicalization | Both versions indexed, splitting authority → 301 + canonical tag | Cultivate / SEO spec. | |
| Schema markup | FAQPage, Article, Product, Organization — largely absent. Verify Cultivate's claim it exists | Hire/specialist | |
| Steel + aluminum category pages | True category pages (FF/QF/frameless under steel; aluminum parallel), not product groupings | Cultivate (needs copy) | |
| "End dump trailer" cannibalization | Two pages competing (pos 4 & 16) — consolidate | SEO specialist | |
| Internal linking / content-hub structure | Link product + resource pages into clusters | Cultivate / specialist | |
| Distribute traffic off homepage | Homepage takes 27–59% of organic; route to product pages | Cultivate | |
| Team-member profile URLs | Dedicated pages for MJ, James as internal experts | Cultivate (needs bios) | |
| Core Web Vitals | Already clean — no action | — | |

## Conversion (CRO)
| Item | Notes | Suggested | Owner |
|---|---|---|---|
| Homepage hero CTA | Video hero has no clickable CTA above the fold | Cultivate | |
| Consistent CTA style | One red "Get a Quote"; today 4 competing styles, green looks clickable but isn't | Cultivate | |
| Persistent CTA on scroll | Desktop + mobile | Cultivate | |
| Social proof placement | Fleet references on entry + next to forms | Cultivate (supply proof) | |
| Surface MTM Capital + differentiators | Financing buried in nav; surface early | Cultivate | |
| Newsletter to footer | Currently mid-page | Cultivate | |
| Category entry points in hero | Steel + aluminum | Cultivate | |
| Product page template | Add persistent CTA, per-trailer social proof, FAQ section | Cultivate (supply FAQ) | |
| Replicate /trailers-for-sale | Converts at 1.41% — copy its pattern to other product templates | Cultivate | |
| Get-a-Quote page layout | Form above the fold, one click from product pages (now two-click, below fold) | In-house (Gravity) | |
| Confirmation/thank-you UX | Next-steps + response-time expectation ("24hr") | In-house (Gravity) | |
| Humanize the quote ask | Named contact / team photo on form | In-house | |
| Minimal form fields | Fewer fields up front, qualify after submit | In-house | |
| Mobile nav parity + mobile CRO | Mobile nav differs from desktop; 65% of clicks are mobile | Cultivate + CRO spec. | |
| Spanish translation | Only works on homepage, reverts elsewhere | Cultivate | |

## On-page content structure (serves SEO + AI visibility)
| Item | Notes | Suggested | Owner |
|---|---|---|---|
| Brand language in titles/H1s/meta | Product pages ~0% brand attribution vs. 53% homepage | In-house (CMS) / Cultivate | |
| FAQ sections | Product + category pages, phrased as real buyer questions | In-house writes, Cultivate places | |
| Comparison pages | Steel vs. aluminum, frame vs. frameless (page builds) | In-house content → Cultivate build | |
