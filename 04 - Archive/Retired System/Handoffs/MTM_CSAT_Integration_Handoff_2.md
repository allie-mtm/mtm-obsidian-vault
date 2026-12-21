# MTM Trailers — JotForm → HubSpot CSAT Integration
## Handoff Document 2 | May 2026

---

## Context
**Who:** Allie Mikenas, Head of Marketing at MTM Trailers (mtmtrailers.com, Kewanee IL)
**Goal:** Sync customer satisfaction survey responses from JotForm directly into HubSpot contact records
**Experience level:** No prior Make or webhook experience
**Session status:** Make scenario approach ABANDONED. Next session begins with JotForm's native HubSpot integration.

---

## What Was Completed (Do Not Redo)

### ✅ HubSpot Custom Properties — COMPLETE
All properties are built and confirmed. Group name: **CSAT: Post Purchase Survey**

| Property Label | Internal Name | Field Type |
|---|---|---|
| CSAT: Trailer Quality | csat_trailer_quality | Dropdown |
| CSAT: Customer Experience | csat_customer_experience | Dropdown |
| CSAT: Sales Process | csat_sales_process | Dropdown |
| CSAT: Staff Friendliness | csat_staff_friendliness | Dropdown |
| CSAT: Staff Knowledge | csat_staff_knowledge | Dropdown |
| CSAT: Staff Quickness | csat_staff_quickness | Dropdown |
| CSAT: Recommend Score | csat_recommend_score | Number |
| CSAT: Work Again Score | csat_work_again_score | Number |
| CSAT: Why Choose MTM | csat_why_choose_mtm | Multi-line text |
| CSAT: Feature Requests | csat_feature_requests | Multi-line text |
| CSAT: Lead Source | csat_lead_source | Dropdown |
| CSAT: Lead Source Other | csat_lead_source_other | Single-line text |
| CSAT: Referral Name | csat_referral_name | Single-line text |

**Note on csat_referral_name:** This property was created mid-session after discovering JotForm's survey contains a question ("Know someone who might be interested in MTM Trailers?") that had no corresponding HubSpot property. This was missed in the original handoff document — it should have been caught during the initial property planning phase.

### ✅ JotForm Survey — COMPLETE
Multi-page CSAT survey is fully built. Field reference:

| JotForm Field | JotForm Question Label | Maps To |
|---|---|---|
| q21_name | Name | firstname + lastname |
| q22_email22 | Email | email |
| q10_howHappy[] | Purchase satisfaction matrix | csat_trailer_quality, csat_customer_experience, csat_sales_process |
| q3_howSatisfied[] | Staff satisfaction matrix | csat_staff_friendliness, csat_staff_knowledge, csat_staff_quickness |
| q5_whyDid | Why did you choose MTM over the competition? | csat_why_choose_mtm |
| q9_wouldYou | Would you recommend MTM? | csat_recommend_score |
| q17_howLikely | How likely would you work with MTM again? | csat_work_again_score |
| q12_whatOther | What other trailer options would you like MTM to offer? | csat_feature_requests |
| q26_howDid | How did you hear about MTM Trailers? | csat_lead_source |
| q26_howDid → other (sub-field) | Other, please specify | csat_lead_source_other |
| q23_knowSomeone | Know someone who might be interested in MTM? | csat_referral_name |

**Important note on matrix fields:** The purchase satisfaction and staff satisfaction questions are JotForm matrix questions. These send data as arrays (all rows bundled together), NOT as individual fields. This caused significant problems in Make (see Time Wasted section below). Confirm whether JotForm's native HubSpot integration handles matrix arrays correctly BEFORE setting it up — research this before starting.

### ✅ Lead Source Dropdown Options — CONFIRMED
HubSpot internal names for csat_lead_source dropdown options match labels exactly:
Facebook, Instagram, TikTok, YouTube, LinkedIn, Google, TruckPaper, Web Search, Referral, Dealer, MTM Sales Rep, Tradeshow, AI Chat, Other

---

## Current Status — Make Scenario

A Make.com scenario was partially built but is being **abandoned**. Do not continue building it. The approach failed due to the JotForm matrix field problem described below.

**Make scenario current state (for reference only):**
- Module 1: Webhooks > Custom webhook — ✅ Working
- Module 2 (inserted): JSON > Parse JSON — ✅ Working (parses rawRequest)
- Module 3: HubSpot CRM > Search for CRM Objects — ✅ Working (finds contact by email)
- Module 4: HubSpot CRM > Update a Contact — ⚠️ Partially built, broken on matrix fields

The Make scenario can be deleted or left as-is — it is not being used going forward.

---

## What Went Wrong — Time Wasted This Session

This section documents every wrong path taken so the next session does not repeat them.

### 1. Make was recommended without researching JotForm's native HubSpot integration
**Time wasted:** Entire session
**What happened:** Claude recommended building a Make.com webhook scenario without first checking whether JotForm has a native HubSpot integration that could handle the same task without middleware. JotForm does have a native HubSpot integration that supports custom properties and updates existing contacts by email match. This should have been the first suggestion. It was not researched or mentioned until Allie raised it herself near the end of the session.

### 2. JotForm matrix fields were not researched before recommending that field type
**Time wasted:** 45+ minutes of Make mapping attempts
**What happened:** The JotForm survey uses matrix questions for the 6 satisfaction rating questions (3 purchase satisfaction, 3 staff satisfaction). Claude did not research how matrix fields transmit data through webhooks before recommending this approach. Matrix questions in JotForm send all rows as a single array (e.g., q10_howHappy[] = [row1answer, row2answer, row3answer]), not as individual fields. Make cannot cleanly map array indexes to individual HubSpot properties using the standard variable picker — typed syntax (e.g., {{3.q10_howHappy[2]}}) sends the full array instead of the indexed value. This fundamental incompatibility was not caught until deep into the Make build.

### 3. Webhook deletion was incorrectly suggested
**Time wasted:** ~10 minutes
**What happened:** When the JotForm webhook data came through as a bundled "pretty" string instead of individual fields, Claude incorrectly suggested deleting the webhook and replacing it with a Make-native JotForm integration. This was the wrong fix. The correct solution was adding a JSON Parse module to unpack rawRequest. Allie pushed back before deleting anything.

### 4. rawRequest was incorrectly suggested as an email filter value
**Time wasted:** ~10 minutes
**What happened:** When setting up the HubSpot Search module email filter, Claude instructed Allie to use rawRequest as the value. This is a long JSON string, not an email address, and would never work as a filter value. The correct variable was q22_email22 from the parsed JSON module, which only became available after the JSON Parse module was added.

### 5. HubSpot module was configured before JSON Parse module was ready
**Time wasted:** ~15 minutes
**What happened:** Claude had Allie configure the HubSpot Search module before the JSON Parse module had been run and its fields were available. This created a chicken-and-egg situation where Make required HubSpot to be set up to run, but running was needed to generate the JSON field variables. The correct sequence was to remove the HubSpot module temporarily, run the scenario to populate the JSON fields, then re-add HubSpot. Allie identified this solution herself.

### 6. Matrix field mapping proceeded without confirming it would work
**Time wasted:** ~20 minutes
**What happened:** Claude provided a mapping table using typed syntax (e.g., {{3.q10_howHappy[2]}}) for the matrix fields before confirming this syntax actually resolves individual array indexes in Make. It does not — Make sent the entire array for those fields, causing a HubSpot API error. This was caught during the test run.

### 7. "Know someone" referral question was not in original handoff
**Time wasted:** ~5 minutes mid-session discovery
**What happened:** The original handoff document did not include the referral name question from the JotForm survey, and no corresponding HubSpot property was built for it. This was discovered during the Make mapping phase. The property (csat_referral_name) was created during this session.

---

## Where Next Session Starts

**Approach: JotForm native HubSpot integration**

BEFORE starting, research the following (do not skip):
- [ ] Confirm JotForm's native HubSpot integration supports updating existing contacts (not just creating new ones)
- [ ] Confirm how JotForm's native integration handles matrix question fields — do they map as individual rows or as arrays?
- [ ] If matrix fields are still a problem in the native integration, determine whether the matrix questions need to be converted to individual dropdown questions in JotForm before proceeding

**If matrix fields must be converted:**
- Change the 2 matrix questions (purchase satisfaction and staff satisfaction) to 6 individual dropdown questions in JotForm
- The HubSpot properties do NOT need to change — they are already set up correctly
- The dropdown option values in JotForm must match HubSpot dropdown internal names exactly (they currently do for lead source — confirm satisfaction scale values match too)

**Steps to set up JotForm native HubSpot integration (once matrix question issue is resolved):**
1. In JotForm form builder → Settings → Integrations → search HubSpot
2. Authenticate with HubSpot account
3. Select action: Update Contact (contacts already exist — do not use Create Contact)
4. Map each JotForm field to the corresponding HubSpot property using the field reference table above
5. Complete integration and test with a real submission using allie@mtmbuilt.com

---

## Dropdown Option Value Matching — Critical Note

JotForm's native HubSpot integration requires that dropdown values in JotForm **exactly match** the internal option values in HubSpot. Confirm the following before mapping:

**HubSpot satisfaction dropdown options (purchase scale):**
Not Satisfied / Somewhat Satisfied / Neutral / Somewhat Satisfied / Very Satisfied

**HubSpot satisfaction dropdown options (staff scale):**
Very Unsatisfied / Unsatisfied / Neutral / Satisfied / Very Satisfied

These must match exactly what the JotForm matrix (or converted individual dropdowns) sends. Verify this during setup.

---

## Make.com Account — For Reference
- Plan: Free
- Operations used this session: ~10-15 test runs
- Remaining: Approximately 985 operations for the month
- Active scenarios: 1 (the abandoned scenario)

---

## Instruction Prompts to Add to Project
Add the following to the Claude project instructions before the next session:

"Before recommending any tool, integration, or technical approach, you must web search to verify it works for the specific use case — including known limitations — before suggesting it. Do not recommend anything based on assumed knowledge.

When building form-to-CRM integrations, research how the specific form field type (matrix, dropdown, etc.) is transmitted and whether the receiving platform can parse it cleanly before recommending any approach."

---

*Context for new chat: Allie Mikenas, Head of Marketing at MTM Trailers (mtmtrailers.com, Kewanee IL). Building a JotForm → HubSpot integration to sync CSAT survey responses to contact records. HubSpot properties and JotForm are fully set up. Make.com approach was abandoned due to JotForm matrix field array problem. Next session uses JotForm's native HubSpot integration. Research matrix field handling before giving any instructions.*
