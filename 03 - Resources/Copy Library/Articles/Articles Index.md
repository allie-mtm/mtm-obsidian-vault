---
type: index
status: active
tags:
  - article
  - copy-library
  - index
last_updated: 2026-06-04
---

# MTM Articles — Index & Conventions

Long-form, SEO/AEO-oriented articles and blog posts. These differ from the channel copy banks (Social, Search, Email): articles are full written pieces tied to a specific build, product story, or capability, and are usually the anchor content that social posts and video clips link back to.

## Articles in This Library

| Article | Status | Product / Topic | Customer | Testimonial |
| --- | --- | --- | --- | --- |
| [[2026-06-04 Hansen — Aluminum Full-Frame Scrap Trailer]] | Draft (capabilities) | Aluminum full-frame end dump (steel tub, spread axle) | Nate Hansen (example build) | Deferred → field piece |
| Hansen Trucking field story *(not yet started)* | Planned | Customer story — trailer in action | Nate Hansen, Hansen Trucking | Capturing on Mississippi trip (Fri — confirm date) |

## Conventions for This Folder

**Naming:** `YYYY-MM-DD [Customer or Topic] — [Short Descriptor]`

**Required frontmatter** (the queryable layer — keep these populated):
- `type: article`
- `status:` `draft` | `review` | `published`
- `tags:` include `article` plus relevant topic tags
- `product:` the build/product line the article centers on
- `customer:` named customer if it's a build story (else omit)
- `slug:` URL slug for the live post
- `primary_keyword:` main SEO target
- `testimonial_status:` `pending` | `received` | `n/a`
- `related:` wiki-links to source Granola notes / interviews

**Structure each article should carry:**
1. Article body (question-style H2s for AEO; a bolded "Short version" lead answer engines can lift)
2. A clearly marked testimonial block (placeholder until the quote lands)
3. FAQ section (standalone answers for rich results / AI citation)
4. SEO/AEO package (slug, title tag, meta description, keywords, schema + internal-link notes)
5. Editorial flags (anything to verify before publishing)

**Source of truth:** Build-story articles should link their source interviews in `related:` so the engineering/product detail can be traced back. For the Hansen piece those are the two Granola notes from May 7 (Dalton) and May 15 (James).
