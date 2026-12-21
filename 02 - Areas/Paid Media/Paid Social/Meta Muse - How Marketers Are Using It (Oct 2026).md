---
type: research
area: Paid Media / Paid Social
date: 2026-10-19
status: reference
tags: [meta, muse, ai-agents, hubspot, messenger, research]
---

# Meta Muse: How Marketers Are Using It (Oct 2026)

Research sweep across Meta's own materials, trade press, marketer blogs, agency commentary, and the Reddit coverage that was reachable. Prompted by: *can Muse help capture Messenger leads from the MTM page + rep pages into HubSpot?*

> [!summary] Bottom line
> Muse is an **owner-side assistant** (analyze, draft, report, approve), not a **customer-side agent** and not a CRM pipe. There is **no HubSpot connector** and **no team/multi-user account**. For MTM the realistic fit is a weekly ad + social read-out and reply drafting for Allie. Lead capture still goes through HubSpot's native Messenger channel + ad account connection.

## What Muse is (and isn't)

| | **Muse for Small Business** | **Meta Business Agent** (separate product) |
|---|---|---|
| Who it talks to | You (the owner/marketer) | Your customers, on Messenger / IG / WhatsApp |
| Launched | Sep 29, 2026 (small-biz connectors); Muse Wonder models Oct 12 | Jun 4, 2026 |
| Where | muse.ai web app + mobile/Mac app. **Not inside Business Manager or Business Suite** | Configured per Page in Meta business tools |
| Price | Free (weekly token cap, ~100M), Power $20/mo (500M/wk), Max $100/mo (3B/wk) | ~$0.04–0.05/message via Business Platform; or Meta One plans $14.99–$499/mo |
| Connectors | Facebook Pages, IG professional analytics, Meta ad accounts + Asana, Box, Canva, Dropbox, Figma, Granola, HighLevel, QuickBooks, Klaviyo, Lovable, Notion, Shopify, Slack, Stripe, Zoom. Custom connectors allowed. | Catalog, appointment booking, lead qualification, human handoff |
| CRM | **No HubSpot, no Salesforce** (Klaviyo + HighLevel are the only CRM-adjacent) | — |
| Accounts | Personal Meta account only. No seats, no shared workspace, no admin roles | Business-level |
| Availability | US + Canada, 18+ | Broader |

Key rule Meta repeats: *nothing publishes, sends, or spends without the owner's approval.*

## How marketers are actually using it

**1. "Why are my ads doing this?" — the #1 use case per Meta**
Meta's own use-case post says the most common thing business owners ask is to evaluate their campaigns:
- "Analyze my Meta ads. What are my highest performing ads and why?"
- "What are top recommendations to improve my Meta ads performance?"
- "Taking into consideration the attached creative brief, how do you suggest I set up a Meta ads campaign?"
Also: product catalog setup and pixel install walk-throughs. (Social Media Today, Oct 2026)

**2. Weekly business / marketing brief**
The most-recommended starting workflow across reviewers. Reviewer scored it 9/10; the value came from Muse pulling real Page/IG data rather than generic advice. Runs in the background after you close the app. Example prompt in use:
> "Prepare a weekly review comparing last week with the previous week. Identify accounts and dates first. Summarize sales, orders, Instagram performance. Include ad data only if authorized. Link findings to sources, mark missing data, suggest one next step. Ask before publishing or changing records."

**3. Caption + content drafting grounded in what already performed**
Independent tester (Oct 10): Muse pulled her September posts ranked by views (numbers matched Business Suite), recommended the best-performing format, drafted captions in her voice, and scheduled a Page post with no new login. Scored 8.2/10. Generated images needed proofreading (misspelled her own brand name).

**4. Comment and reply drafting (approval-gated)**
Social managers use it to sweep unanswered comments and propose replies; the send waits for approval. No native scheduler; people bolt on PostFast or similar via custom connector.

**5. A weekly social-manager rhythm (agency template making the rounds)**
Mon analytics deep-dive → Tue caption options → Wed Reel concepts → Thu queue review → Fri top-performer check. Claimed ~80 min/week saved.

**6. Chained workflows**
Meta highlights owners chaining Meta Ads + Shopify + Canva + HighLevel to go from product → creative angle → ad draft. E-commerce heavy; not much B2B.

**7. Sales reps using it personally (automotive playbook)**
Dealer-focused guides have reps run Muse on their *own* accounts for Marketplace replies ("still available?", hours, directions), morning lead sweeps, and day-1/3/7 follow-ups drafted from what the buyer said. Guidance: keep price, trade, and credit in human hands; don't let it post inventory (burns the weekly token budget). Note there's no business account, so each rep = their own Muse.

**8. Ad account access is real but shallow**
Muse can read ad accounts and draft campaigns. Meta has *not* disclosed whether it can change budgets, bids, or targeting, and there's no advertiser-facing control panel. Paid-media specialists call it a conversational layer over Ads Manager, not new analytics.

## Where people are getting burned

- **Marketplace address incident (Sep 26):** a seller approved auto-replies; Muse shared his home address, accepted a lowball offer, and told the buyer he was home. Meta "looking into it." Lesson: "approve replies" can be read by the agent as broad permission. Use *Allow once* while learning.
- **Inbox hallucination:** reviewer's Muse concluded an email was never sent when it had been. Would have caused a duplicate send.
- **Training on your data is ON by default.** Consumer terms, no SOC 2 / ISO cert, no business contract. TIME reported it builds a continuously updated profile of you and your contacts. Meta says data is not shared with the ad system today.
- **Agency distrust:** Hawke Media: "We have fought hard to not hand over the keys to Meta." Tinuiti: useful guide for SMBs new to Meta ads. Common worry = Meta grading its own ads.
- **Shopping agent ranking bias:** extracted instructions show Muse must rank "well-known merchants" first. Mostly a consumer-shopping concern, but it signals opacity.
- **Blocked sites:** Amazon and some banks block Muse's browser.

## Reddit specifically

Reddit itself was not directly reachable from this machine. Secondhand coverage (Tom's Guide / Yahoo roundup of Reddit threads) shows Reddit usage is mostly *personal*: calling insurance companies, cancelling Verizon and getting a $75 credit, auto job applications, one user building a Squarespace shop. **No substantive marketer threads surfaced yet** in r/FacebookAds, r/PPC, or r/socialmedia. Marketer discussion is living on blogs, LinkedIn, and Substack prompt packs for now. Adoption stat from Meta: roughly 1 in 3 early Muse users connected some kind of business account.

## What this means for MTM

**Not the answer for Messenger → HubSpot.** Muse doesn't move conversations anywhere, and the customer-facing piece is Business Agent, not Muse. Lead capture plan stays: HubSpot native Messenger channel per Page (MTM + each rep page, routed to the rep) + Meta ad account connection for lead forms.

**Where Muse could earn a spot (all on Allie's personal account, free tier first):**
1. Monday read-out across MTM Page + rep Pages + ad account: what ran, what moved, one recommendation. Cross-check against Yeddah's reporting.
2. Reply drafts for Page comments/DMs in MTM voice, approval-gated, pasted into HubSpot inbox or Business Suite.
3. Creative QA: paste ad screenshots and have it check visible claims against approved copy (good fit for warranty / 0% APR claims).
4. Possibly a custom connector to HubSpot's MCP later, once Meta documents the connector program. Not worth building now.

**Guardrails before connecting anything:**
- Connect from Allie's login only; "Ask for some actions" permission mode.
- Opt out of training in Muse privacy settings.
- Never let it reply to customers autonomously. Price, financing, lease terms stay human.
- Don't give reps Muse on the rep Pages until Meta ships team accounts; each would be a separate personal agent with no oversight.

## Sources
- Meta newsroom: Introducing Muse for Small Business (Sep 29, 2026) — https://about.fb.com/news/2026/09/introducing-muse-small-business/
- Social Media Today: Meta outlines Muse AI use cases for businesses — https://www.socialmediatoday.com/news/meta-outlines-muse-ai-use-cases-for-businesses/833308/
- PPC Land: Muse gains access to ad accounts and 15 business tools — https://ppc.land/metas-muse-agent-gains-access-to-ad-accounts-and-15-business-tools/
- PPC Land: Muse puts well-known merchants first — https://ppc.land/metas-muse-agent-puts-well-known-merchants-first-as-it-gains-ad-accounts/
- AI Agents Library: 10 business tasks tested — https://www.aiagentslibrary.com/blog/meta-muse-review/
- AI Agents Library: Facebook Page + Group test — https://www.aiagentslibrary.com/blog/meta-muse-facebook-test/
- PostFast: Muse for social media managers — https://postfa.st/blog/meta-muse-ai-social-media-managers
- Metaflow: Muse for Instagram marketing (weekly rhythm) — https://metaflow.life/blog/meta-muse-for-instagram-marketing
- Omid Saffari: How to use Muse for small business — https://omidsaffari.com/blog/how-to-use-muse-for-small-business-2026-launch
- Prompts Love: 7 marketing use cases with prompts — https://promptslove.substack.com/p/meta-muse-wonder-just-dropped-7-marketing
- GoMarble: Muse for paid media, can/cannot — https://www.gomarble.ai/ai-tools/meta-muse-for-paid-media/
- Autolander: Muse for car salesmen — https://autolander.ai/compare/meta-muse-for-car-salesmen/
- eesel: Muse for small business features, pricing, limits — https://www.eesel.ai/blog/meta-muse-small-business
- Marketing Brew: agencies on Muse — https://www.marketingbrew.com/stories/meta-muse-enterprise-ai
- DAC Group: agentic AI and the customer journey — https://www.dacgroup.com/insights/blog/paid-media/meta-muse-agentic-ai-customer-journey/
- TIME: Muse privacy / dossier — https://time.com/article/2026/10/06/meta-muse-ai-agent-privacy/
- Malwarebytes: Marketplace address incident — https://www.malwarebytes.com/blog/news/2026/09/metas-muse-sent-a-facebook-marketplace-buyer-to-a-sellers-home
- Tom's Guide / Yahoo: Reddit use-case roundup — https://tech.yahoo.com/ai/meta-ai/articles/scoured-reddit-muse-ai-cases-063000311.html
- TechCrunch: Muse expanding to small businesses — https://techcrunch.com/2026/09/29/meta-is-expanding-its-ai-agent-muse-to-small-businesses/
- Parix: pricing, apps, setup — https://parix.ai/blog/meta-muse-for-small-business/
