---
type: reference
status: active
created: 2026-12-18
last_confirmed: 2026-11-04
tags: [4d, hubspot, sales-template, landing-page, form, carl-puetz]
---

# Carl 4D Cold Outreach (Template, Demo Form, Landing Page)

**Purpose:** Carl's cold outreach for the 4D line (Lo Riser®, Lift-a-Load®, Wing Jack). Built 2026-11-04.

## Goal

- Introduce MTM Trailers to people who have never heard of the company.
- Surface real interest.
- Collect locations so Carl can plan demo routes.

## Sales template

| Piece | Value |
|---|---|
| Location | HubSpot Templates, folder "Carl" |
| Sharing | Shared with everyone |
| Owner | Allie |
| Name | 4D Cold Intro - Request a Demo (Lo Riser, Lift-a-Load, Wing Jack) |
| Subject | Have You Seen Our Hydraulic Heavy Equipment Trailers? |
| First-name token fallback | there |
| CTA link | https://crm.mtmtrailers.com/4d-request-a-demo |
| Local copy | `~/Desktop/Leasing, Rentals & 4D/4D-demo-landing/carl-4d-template-body.html` |

### Body

- Copy is Allie-approved and used verbatim.
- Order: intro, acquisition Oct 31 2025, MTM promise and support, 3 lines with photos, demo CTA, "Let's Pull Together, Carl".
- A cold email must introduce MTM Trailers before any action line. "Let's load your equipment" cannot open a cold email.

### Photos (hubfs)

- `lo-riser-banner-mobile.jpg`
- `LAL_4 Wheel_Up_Dock copy.jpg`
- `wing-jack-03.jpg`

## Form

| Piece | Value |
|---|---|
| Name | 4D Demo Request - Carl Outreach 2026 |
| Editor | New form editor |
| Form ID | 72a934e1-12f7-4d8b-89f8-7f2e6fd10245 |
| Status | PUBLISHED (2026-11-04) |
| Notifications | Carl, Allie and the contact owner |
| Spam protection | reCAPTCHA v3 |

### Fields

- Name, email and phone are required.
- Company.
- `trailer_specs_2025`, limited to the 3 4D options. Required.
- City and state are required.
- Message field label: "What will you be hauling?"

### Rules

- The form does NOT set contact owner. Setting it would overwrite other reps.

### Data privacy block

- Implicit processing consent.
- One REQUIRED checkbox for the Marketing Information subscription.
- The checkbox label is copied from the "Updated Trailer Inquiry - 2025" form, including the autodialer/SMS text and the terms and privacy links.
- The new editor REQUIRES consent-to-communicate and process text, so the HubSpot defaults are used.

## Landing page

| Piece | Value |
|---|---|
| Content ID | 226485857338 (draft) |
| Slug | 4d-request-a-demo |
| Indexing | noindex |
| Custom template ID | 226486560150 |
| Template path | `custom/content-mcp/pages/4d-request-a-demo.html` |
| Source | `~/Desktop/Leasing, Rentals & 4D/4D-demo-landing/4D-demo-landing-source.html` |

### Copy

- Brand voice ("we").
- No mentions of Carl.
- Trust line is "Secure & spam-free." only.
- The landing page intro replaced the form's intro text. Allie removes that text from the form.

### State dropdown

- The page includes the State radio-to-dropdown fix, rewritten for NEW-editor forms.
- Radio name is "0-1/state", with hsfc classes.
- Uses a MutationObserver and copies the text-input styling.
- Tested on the draft form preview.

## Status (2026-11-04)

- Form is PUBLISHED.
- Allie approved the form and the landing page.
