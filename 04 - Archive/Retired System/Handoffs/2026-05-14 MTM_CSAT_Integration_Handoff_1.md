# MTM Trailers — JotForm → Make → HubSpot CSAT Integration
## Handoff Document | May 2026

---

## What We Are Building

A 4-module Make.com scenario that:
1. Listens for a JotForm survey submission (webhook)
2. Finds the contact in HubSpot by email
3. Updates the contact record with all survey responses

**Deal association is planned for a future phase. Not part of this build.**

---

## Current Status

- ✅ HubSpot custom properties: COMPLETE
- ✅ JotForm form updates: COMPLETE
- ⬜ Make scenario: NOT STARTED — this is where the next session begins

---

## HubSpot Setup

### Property Group
- Group name: **Customer Survey**
- All 12 CSAT properties belong to this group

### All Properties — Confirmed Complete

**Dropdown — Purchase satisfaction scale:**
Options: Not Satisfied / Somewhat Satisfied / Neutral / Somewhat Satisfied / Very Satisfied

| Property Label | Internal Name |
|---|---|
| CSAT: Trailer Quality | csat_trailer_quality |
| CSAT: Customer Experience | csat_customer_experience |
| CSAT: Sales Process | csat_sales_process |

**Dropdown — Staff satisfaction scale:**
Options: Very Unsatisfied / Unsatisfied / Neutral / Satisfied / Very Satisfied

| Property Label | Internal Name |
|---|---|
| CSAT: Staff Friendliness | csat_staff_friendliness |
| CSAT: Staff Knowledge | csat_staff_knowledge |
| CSAT: Staff Quickness | csat_staff_quickness |

**Number fields:**

| Property Label | Internal Name |
|---|---|
| CSAT: Recommend Score | csat_recommend_score |
| CSAT: Work Again Score | csat_work_again_score |

**Multi-line text:**

| Property Label | Internal Name |
|---|---|
| CSAT: Why Choose MTM | csat_why_choose_mtm |
| CSAT: Feature Requests | csat_feature_requests |

**Dropdown — Lead source:**
Options: Facebook / Instagram / TikTok / YouTube / LinkedIn / Google / Web Search / TruckPaper / Referral / Dealer / MTM Sales Rep / Tradeshow / AI Chat / Other

| Property Label | Internal Name |
|---|---|
| CSAT: Lead Source (Self Reported) | *(confirm exact internal name in HubSpot before Make session)* |

**Single-line text:**

| Property Label | Internal Name |
|---|---|
| CSAT: Lead Source Other | csat_lead_source_other |

---

## JotForm Survey — Field Mapping

Form is a multi-page survey. All fields and their HubSpot mappings:

| JotForm Field Label | Field Type | Maps To HubSpot Property |
|---|---|---|
| Name | Name field | firstname + lastname |
| Email | Email | email |
| Trailer Quality (matrix row) | Matrix | csat_trailer_quality |
| Customer Experience (matrix row) | Matrix | csat_customer_experience |
| Sales Process (matrix row) | Matrix | csat_sales_process |
| Staff Friendliness (matrix row) | Matrix | csat_staff_friendliness |
| Staff Knowledge (matrix row) | Matrix | csat_staff_knowledge |
| Staff Quickness (matrix row) | Matrix | csat_staff_quickness |
| Why did you choose MTM over the competition? | Long text | csat_why_choose_mtm |
| Would you recommend MTM to a friend or colleague? | Number (score) | csat_recommend_score |
| How likely would you work with MTM again? | Number (score) | csat_work_again_score |
| What other trailer options would you like to see MTM offer? | Long text | csat_feature_requests |
| How did you hear about MTM Trailers? | Single Choice | csat_lead_source_self_reported *(confirm internal name)* |
| Other, please specify | Short text (built into Single Choice) | csat_lead_source_other |

**Notes on JotForm field setup:**
- Lead source field type is Single Choice (radio buttons), not dropdown — all 14 options visible, no scrolling
- Other option uses JotForm's native built-in Other with text input — no conditional logic needed
- No description/subtitle on the lead source question
- Lead source question label confirmed: "How did you hear about MTM Trailers?"

---

## Make.com Account

- Plan: Free
- Operations available: 1,000/month
- Active scenarios available: 2
- This build uses 1 scenario, ~4 operations per submission (~250 submissions/month before hitting limit)

---

## Make Scenario — Build Plan (Next Session Starts Here)

**4 modules in order:**

1. **Webhooks > Custom webhook** — trigger that listens for JotForm submission
2. **HubSpot > Search for contacts** — finds contact in HubSpot by email from form
3. **HubSpot > Update a contact** — writes all survey field values to contact properties
4. *(Future phase)* Deal association layer

**Steps for next session:**
- Open Make.com
- Create a new scenario
- Start with Module 1: Webhooks > Custom webhook
- Ask Claude to walk through each module step by step

---

## Decisions Made

- **Deal association:** Deferred to future phase. Contact properties will overwrite on repeat submissions — acceptable for now.
- **Lead source options:** 14 options — kept Google and Web Search as separate options.
- **Lead source field type:** Single Choice (radio buttons) instead of dropdown — better UX, all options visible.
- **"Salesperson Cold Visit"** renamed to **MTM Sales Rep** — customer-facing language.
- **Property naming convention:** CSAT: prefix on label, csat_ prefix on internal name. Grouped under "Customer Survey."
- **No CSAT: Last Survey Date property** — kept simple, can add later.
- **Lead source question label:** "How did you hear about MTM Trailers?"
- **No description/subtitle** on lead source question.

---

## Before Starting Make Session

- [ ] Confirm exact internal name HubSpot generated for CSAT: Lead Source (Self Reported) — go to Settings → Properties, find it, write down the exact internal name string
- [ ] Have Make.com account open and ready
- [ ] Have HubSpot open in another tab — you will need to connect it to Make

---

*Context for new chat: Allie Mikenas, Head of Marketing at MTM Trailers (mtmtrailers.com, Kewanee IL). Building a JotForm → Make → HubSpot integration to sync customer satisfaction survey responses to contact records. No prior Make or webhook experience. HubSpot properties and JotForm are fully set up. Next session starts the Make scenario build at Module 1: Webhooks > Custom webhook.*
