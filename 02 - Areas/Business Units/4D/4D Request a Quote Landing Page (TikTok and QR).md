---
type: reference
status: active
created: 2026-12-18
last_confirmed: 2026-12-09
tags: [4d, hubspot, landing-page, tiktok, forms]
---

# 4D Request a Quote Landing Page (TikTok and QR)

**Purpose:** 4D "Request a Quote" landing page for TikTok ads and QR scans. Built in HubSpot on 2026-10-08. Mobile-first, on-brand restyle of the EXISTING form. Not a new form.

## IDs

| Piece | Value |
|---|---|
| Portal | 44009009 |
| Template path | `custom/content-mcp/pages/4d-request-a-quote.html` |
| Template ID | 223914278559 |
| Landing page content ID | 223913545638 |
| Slug | 4d-request-a-quote |
| Editor | https://app.hubspot.com/pages/44009009/editor/223913545638 |
| Embedded form | Updated Trailer Inquiry - 2025 |
| Form GUID | 01e6ac7c-f11b-489f-aeb9-fcb05607022b |
| Hero image | `https://crm.mtmtrailers.com/hubfs/LET'S PULL TOGETHER (1).png` |
| Editable source | `~/Desktop/4D-landing-HUBSPOT-LIVE-source.html` |

- The embedded form is the one on the generic Request-a-Quote page. It controls lead routing.

## Status

| Date | Status |
|---|---|
| 2026-10-08 | DRAFT, not published. Awaiting Allie's go-ahead and final slug, domain and SEO. |
| 2026-12-09 | Page republished after the State fix and verified live. |

## Build rules

- Coded template.
- Hero is Allie's hosted image only. The MTM logo, "LET'S PULL TOGETHER" and a trailer photo are baked into it.
- No separate header bar. It would duplicate the image.
- No added hero copy.
- No Four Degree or 4D branding and no marketing headlines in the hero (feedback 2026-10-08: "we are no longer 4 degree").
- Product logos (Lo Riser®, Lift-a-Load®, Wing Jack) were removed from the hero per that feedback.
- Form and charcoal footer are kept.
- Reference a hosted hubfs image URL. Do not inline base64 images. A long inlined base64 string got one character corrupted and the image rendered blank.

## State dropdown fix

### What it does

- The form's State/Region field renders as a radio list of about 60 rows.
- A small JS snippet in the template reads those radios and swaps in a styled `<select>`.
- The select syncs back to the real field, so the CRM submission is unchanged.
- The fix lives in page code. The form itself is not edited.
- The same pattern is reusable on other MTM Trailers landing pages.

### Bug fixed 2026-12-09

- Symptom: State showed as "required" even when a state was picked.
- Cause: the legacy-form fix set `r.checked=on` plus synthetic events. HubSpot's form never registered it and wiped it on submit.
- Fix: native `r.click()` on the matching radio.

| Template | Template ID | Page |
|---|---|---|
| 4d-request-a-quote | 223914278559 | 223913545638 |
| Christmas Came Early 2026 | 229869026708 | 229867158140 |

- Both pages were republished and verified live.

### Rules

- NEVER remove State from the form (Allie).
- Reuse ONLY the `r.click()` version on future landing pages.
- Editing a coded template does NOT update a published page until the page is republished (publish-action schedule-publish).
