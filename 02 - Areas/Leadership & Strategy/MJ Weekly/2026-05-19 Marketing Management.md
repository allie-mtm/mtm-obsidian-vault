---
type: meeting
status: raw
created: 2026-05-18
attendees:
  - "[[Allie Mikenas]]"
  - "[[MJ Leman]]"
project:
area:
tags:
---

# 2026-05-19 Marketing Management

## Context
*What is this meeting about and why does it matter?*

### SQLs
- YoY
	- Year to Date
		- 2068 Leads - 92.0% increase
		- 675 SQLs - 35.8% increase
		- We had quite a few delayed SQL conversions come thru this month from earlier in the year
	- May
		- 140 > 208 Leads - 48.6% increase
		- 70 > 73 SQLs - 4.3% increase
			- Expecting delayed conversions due to manual update to SQL
	- 

### Hubspot
- Need to upgrade to next tier of reports
	- ~ $200/mo
	- Should be within the amount I had Daniel budget for for 2026
- 
### Post Purchase Flow 
- ENROLLMENT - Manual Trigger (for now)**  
	- Allie pulls the trailers shipped report weekly and manually enrolls contacts into the workflow. A 7-day delay fires before Email 1 to allow time for delivery and initial days with the trailer. All email days below are counted from after that delay.  
		- Create a `Post-Purchase Enrolled Date` property on the contact record to track enrollment date and prevent re-enrollment on future triggers.
- Email 1 — Rep Thank You
	- Day 0 | From: Contact owner (rep) | Personalized (similar to how we split the welcome flow by sales rep)
- Email 2 — On The Road: MTM Resources
	- Day 5 | From: MTM branded
- Email 3 — MTM Capital Support - dont send to everyone
	- Day 7 | From: MTM branded | Sends to ALL contacts for now  
		- Will eventually have a custom property from Xiat to Hubspot to signal if the deal is being financed through MTM Capital  
			(Stub in MTM Capital conditional branch — both paths send same email until property is ready)
- Email 4 — CSAT Survey
	- Day 16 | From: MJ  
	- CSAT Score` number property must write back to contact record on submission  
- Email 5 — UGC Ask
	- Day 30 | Conditional
		- CSAT Score` = Satisfied or Somewhat Satisfied → send  
		- CSAT Score` = Neutral, Somewhat Unsatisfied or Not Satisfied → skip, trigger low-score flag  
		- CSAT Score` unknown → hold pending confirmation??
- Email 6 — Rep Check-In
	- Day 75 | From: Contact owner (rep) | Personalized (from the each sales rep)
		- Add internal reminder that this email is going out 
- LOW CSAT FLAG
	- Score 1–3 → unenroll from sequence → create task assigned to [TBD] → due within 2 business days
### Texas
- Dedicated LP for texas specs
	- Claude WIP: [HERE](https://crm.mtmtrailers.com/texas-asphalt-spec-draft?hs_preview=oQxBciml-213140422456)
- [Armor Lite Competitive Analysis](https://docs.google.com/document/d/1DUO2KDYvauQGBvOQFnVMDxCTxasW7OgzAt00DyFle80/edit?tab=t.0)
- [Texas Trucking Show](https://texastruckingshow.com/)

### CSAT Survey
- Integrated with hubspot
- Options for flagging Negative Reviews when they come in
	- Google Chat notification
	- Hubspot Task 
		- follow up by the sales person? CS? QC?
	- Email notification

### Acumatica CRM
- Daniel had me sit in the webinar for their CRM service
### Collaborations/Partnerships
- Web/LinkedIn Articles on both sides
	- promote back links and ai mentions for both parties

### MTM Folders
- Have arrived, hand out? Keep them until people ask?
### AI Demos
- [Al Pipeline Report](https://drive.google.com/file/d/1xmNqe3Gi1bB2zB68i8REaJ4u1s4-jhcF/view?usp=sharing)
- [Kansas & Missouri Market Report](https://drive.google.com/file/d/1OXBBEvAXu9vj-UTtkgBmn--cRX7jZZJ0/view?usp=sharing)
- [Cubic Yard Chart ](https://drive.google.com/file/d/1Hf6tWlY1YdblVJAHapKMZR6149SO6pBv/view?usp=sharing)- Rebranded
	- [Landing Page with MTM Branded Calculator](https://crm.mtmtrailers.com/cubic-yards-calculator)
- Landing page creation?

### ESA
- America's Trucking Warranty
	- [Trailer Terms](https://americastruckingwarranty.com/images/Website/Terms/Sample-ATWTRL4.8.25.pdf)
	- [Quotes](https://americastruckingwarranty.com/quote/list/003Jx00001W2Uf0)
- National Trailer Source
	- Supposed to be sending quote by end of today

### Water Tower
- Reached out to Jared for water tower specs/prints
	- Getting to me this week
- inquiries have been sent out

## Notes

## Decisions

## Action Items
- [ ] 

## Related

---

## Granola Recap
**Granola ID:** edb64a87-431f-4275-848d-a62309aab4cc  
**Recorded:** 2026-05-19  
**Attendees:** [[03 - Resources/People/Leadership/MJ Leman|MJ Leman]]

### Sales Operations & Credit Processing
- Customer wants 13 trailers at 4.99% financing, needs immediate pickup
	- Requires deposit and credit verification before approval
	- $7,000 loan amount needs justification if credit score comes back at 700
	- Brian likely promised 4.99% rate without credit check
- Inventory complications
	- Some sold trailers not physically available
	- One trailer customer selected is currently in rental fleet
	- Ken's customer picked up trailer today
- Managing sales team expectations while handling backend issues
	- Keeping sales excited about traction
	- Large MTM Capital investment made without Christina's consultation

### Marketing Performance & HubSpot Management
- SQL conversions tracking ahead of last May
	- Several delayed conversions from earlier this year surfaced
	- Lead activity increased over past 1.5 weeks
	- Manual review found missed sales qualified updates from previous year
- HubSpot reports upgrade needed
	- Currently maxed at 100 custom reports ($200/month for next tier)
	- Need to audit and delete unused reports before upgrading
	- Many initial reports from Daniel/Tea setup likely unused
	- Email report distributions need review for relevance
- Post-purchase workflow integration
	- C-Sat survey integrated with HubSpot
	- Manual trigger setup until Acumatica integration complete
	- Flow includes: personalized thank you → resources → MTM Capital support → customer survey → UGC request → 75-day check-in
	- Internal notifications needed for sales rep follow-ups and negative survey responses

### AI Tools & Competitive Analysis
- Texas market research using Claude
	- Armor Lite identified as top market share competitor
	- Full competitive analysis completed for targeting and positioning insights
- Landing page improvements using AI
	- Created Texas asphalt spec page with professional design
	- Significantly better visual quality than current HubSpot templates
	- HTML generation and module creation took ~15 minutes
- Cubic yards calculator prototype
	- Built from Bob's reference tool for aluminum trailers
	- Needs engineering factors for round bottom/elliptical conversions
	- Could serve dual purpose: internal tool and customer resource
- Partnership content strategy
	- Plan to create branded content for dealers/resellers
	- Improve backlinks and AI mentions through dealer blog posts
	- Pilot with 915 Facebook presence and Johnny (south dealer)

*Full transcript: [[_Granola Inbox/Transcripts/2026-05-19 Marketing Management-transcript]]*