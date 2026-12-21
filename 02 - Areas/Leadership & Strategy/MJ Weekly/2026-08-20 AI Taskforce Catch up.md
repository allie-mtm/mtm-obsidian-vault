---
granola_id: not_QpUbbdTVCpaazM
title: AI Taskforce Catch up
type: note
created: 2026-08-20T18:02:19.665Z
updated: 2026-08-21T06:23:14.086Z
attendees:
  - Allie Mikenas
  - Mjleman
  - Nick
  - Daniel
web_url: https://notes.granola.ai/d/b9019f0c-582e-4ae6-8315-c1a149f33617
transcript: "[[_Granola Inbox/Transcripts/2026-08-20 AI Taskforce Catch up-transcript.md]]"
scrubbed_on: 2026-08-21
scrubbed_against: 2026-08-21T06:23:14.086Z
scrubbed_removed: 0
---
# Allie’s AI Journey: Wins and Lessons

- 3D model viewer built as Acumatica customization
  - Works in any browser, no plugins needed
  - Triggered by viewing a part with a STEP file attached
  - Inspired by Nick’s MES implementation
- Multi-level BOM decomposition report solved a 4+ year problem
  - Existing report (CBiz-built) excluded items like floor sheets from trailer costs
  - AI reverse-engineered the existing C# report logic, then rebuilt material-only extraction
  - First test: material cost bumped 1.2% vs. Rachel’s report, confirming prior report was inaccurate
  - Rachel piloting across more trailers to validate
  - Goal: extend to production-order-based report to capture change order variance
- IT policy rewrite: AI produced a cleaner, more concise draft from a bloated starting point
- Failure: AP document recognition app
  - Scope far larger than anticipated: OCR model, HTML frontend, Cloudflare hosting, cloud API, Acumatica API integration, continuous model training
  - Rule base of 7,200 coding rules generated, but model underperformed on real invoices
  - Decision: stop; existing vendors have years of model training advantage
  - Key learning: enterprise app development needs developer oversight for security, code quality, and maintainability

# Nick’s Engineering Portal

- Dashboard suite covering sales order BOMs, EC quality, and engineering change tracking
  - Sales order BOM dashboard: 15-minute daily check reduced to \~2 minutes
  - EC quality dashboard: grades engineering changes against 22 rules; \~90% there, degraded slightly after moving script from local to Cloudflare
  - Engineering change dashboard: replaced a spreadsheet; surfaced 100 in-process ECs, triggered a cleanup pass
- “Can We Build It?” tool: newest release
  - Checks top-level BOM/EC for component availability, open work orders, PO status
  - Surfaces the critical-path shortage immediately
  - Includes a Gantt-style chart if work order and PO dates are populated
  - Real example: found two parts with open work orders and no raw material; substitute material found in-house, kept EC moving
- Manufacturing engineering cost savings tracker: moved from Excel to app
  - Ethan and Nick update weekly; tracks proposed vs. actual savings, carryover by quarter
- Weight estimator: still in training, not yet production-ready
  - Weekly retraining loop: human-in-the-loop feedback exported as zip, fed back into model
  - Recent accuracy: within 1–12% of actual weights

# Daniel’s Media Tracking App

- Rebuilt a large manual spreadsheet into a Cloudflare-hosted app
  - Media buyers (Mary, Yeta) enter weekly ad stats; Daniel manages back end
  - Alerts fire if weekly entry is missed, creating accountability
  - Public read-only view for leadership: no login required, date-range toggle
- API integrations with Meta, TikTok, Google planned for Q4
  - Requires developer verification with each ad platform
  - Will eliminate manual entry; keeping manual for now to build team habits
- Security layer still basic: password + Cloudflare secrets only
  - Two-factor authentication being considered; not yet implemented
  - Turkey access issue: Merve must use a US VPN to reach Cloudflare dev links; custom domain reportedly resolves this
- Feedback button built into apps: users submit bugs or ideas, Claude reviews and proposes updates
- Local-only HTML map tool built for sales trip planning (Texas, Mississippi/Louisiana)
  - Single self-contained HTML file, no hosting needed
  - Building a similar tool for Nick and Carl’s upcoming Michigan trip
- Claude browser extension used for ad account deep dives
  - Pulls historical campaign data without editing anything
  - Used to generate analysis questions for media buyers, stimulating accountability conversations

# AI Use Case Risk Framework

- Proposed risk tiers (low to high):
  - Research and meeting summaries: low risk, verify sources
  - Data summarization and manipulation: low-medium; ensure external sharing is off
  - Agentic automations: medium risk (yellow); high value but needs guardrails against unintended writes/deletes
  - Customizations: medium-high; bad code on top of Acumatica could corrupt base system; thorough testing critical
  - Enterprise app development: high risk; security, code quality, maintainability, and integration concerns
- Key cautions for app development:
  - AI code can accumulate patches instead of refactoring cleanly
  - Database performance at scale not guaranteed
  - Integrating homegrown apps into enterprise systems carries security risk
  - Recommendation: developer oversight for any app used department-wide or enterprise-wide
- Nick’s practice: maintain a version log of old code to roll back and diagnose regressions

# Token Efficiency and Chat Management

- Group hitting token limits faster: likely a combination of Claude tightening token definitions and growing chat history
- Strategies discussed:
  - Keep chats short; use /clear and pass a markdown handoff file to a new chat
  - Convert PDFs to Word/Excel for iterative work; PDFs are token-heavy and slow to update
  - For large folders pointed at a project, Claude reads the entire folder unless directed otherwise
- In practice:
  - Long chats work fine for repetitive deployment tasks or app builds
  - Short chats more important for creative/copy work, where context drift causes repetition
  - MJ has one months-long deployment chat; suggestion to replace with an instruction file and periodic /clear

# Next Steps

- **Pilot multi-level BOM report with Rachel across multiple trailers**

  Validate accuracy beyond the initial single-trailer test before broader rollout.
- **Send decision framework doc to Daniel**

  Daniel hasn't received it yet; was flagged during the call.
- **Build Michigan trip map tool for Nick and Carl** (Daniel)

  Same format as the Texas and Mississippi/Louisiana local HTML tools.
- **Register for Meta, TikTok, and Google developer API access** (Daniel)

  Planned for Q4; will automate media buyer weekly data entry once live.
- **Restore EC quality dashboard to previous state** (Nick)

  Degraded after moving from local script to Cloudflare; Allie to assist with domain setup.

---

Chat with meeting transcript: [https://notes.granola.ai/t/646c2876-6916-4d29-86e7-dcb9adc263f0](https://notes.granola.ai/t/646c2876-6916-4d29-86e7-dcb9adc263f0)
