# GEO Partner Intro Calls — Technical Question Bank

Use these questions to tell real experts apart from bluffers. Ask 4–5 per 30-minute call. Rotate in **Q1–Q3** with every firm, because those are the ones bluffers fail most often.

How to judge an answer:
- A **strong** answer is specific. It names mechanisms and tools, and it admits what it doesn't know.
- A **weak** answer is vague, promises outcomes or reaches for buzzwords.

---

## Crawling & access (MTM's site sits behind Cloudflare and is run by Cultivate)

**1. "Our site is behind Cloudflare, and our web agency tightened bot restrictions this summer. How would you check whether AI engines can actually reach and read our pages?"**
- **Strong:**
  - Separates AI *search/user* bots (OAI-SearchBot, ChatGPT-User, PerplexityBot) from *training* bots (GPTBot, Google-Extended, ClaudeBot).
  - Checks Cloudflare's AI-crawler settings and its WAF/bot-fight rules, plus robots.txt.
  - Verifies with server/CDN logs or live fetch tests, not just by reading robots.txt.
  - Knows that blocking the training bots doesn't remove us from live answers, but blocking the search bots does.
- **Weak:** "We'll add an llms.txt file." "AI can read everything if Google can." No mention of logs or of the differences between bots.

**2. "Should we allow or block the AI training crawlers? What's the trade-off?"**
- **Strong:** treats it as a business decision with a clear trade-off. Explains that training access may shape future model knowledge of the brand, while search-bot access affects today's answers. Recommends allowing the search bots at a minimum.
- **Weak:** a blanket "allow everything," or no knowledge that there's a distinction.

**3. "Does anything on our site depend on JavaScript to render? Why would that matter for AI engines specifically?"**
- **Strong:** many AI crawlers don't execute JavaScript, so content injected client-side can be invisible to them. Would test this with a raw HTML fetch.
- **Weak:** "Google renders JS, so it's fine."

## How AI engines pick sources

**4. "When someone asks ChatGPT or Google AI Mode 'best end dump trailer for aggregate hauling,' walk me through how the answer gets built and where we can influence it."**
- **Strong:**
  - Covers query fan-out (the engine breaks the question into sub-queries).
  - Covers retrieval from a search index (Bing for ChatGPT, Google's index for AI Mode) and passage-level selection.
  - Explains that answers draw on third-party sources: directories, dealers, forums, YouTube, trade press.
  - Says influence comes from being present and well described on those sources, plus clear, specific pages of our own.
- **Weak:** "We optimize your content for AI." No mention of retrieval or third-party sources.

**5. "Google says AEO/GEO is 'still SEO.' Where do you agree and where do you disagree?"**
- **Strong:** agrees that strong organic search is the foundation, and that AI citations drop when organic drops. Then names the real differences: off-site mentions weigh more, citations and recommendations are different things, each engine relies on different sources, and AI Mode and AI Overviews cite different URLs.
- **Weak:** "SEO is dead," or "it's exactly the same thing."

**6. "What's the difference between being *cited* and being *recommended*? How do you move us from one to the other?"**
- **Strong:** a page can be used as a source while the brand still isn't named as a pick. Getting recommended comes from consistent third-party descriptions and comparisons, not just from owning the page.
- **Weak:** treats the two as the same thing.

**7. "Does schema markup or an llms.txt file get us cited?"**
- **Strong:** schema is good hygiene but not a lever. Controlled tests found no citation lift. Google says no special markup or llms.txt is needed for its AI features.
- **Weak:** sells either one as a core deliverable. That is a red flag.

## Measurement

**8. "AI answers change every time you ask. How do you measure our visibility in a way we can trust?"**
- **Strong:**
  - Runs each prompt many times and reports *appearance rate* with ranges, not a rank.
  - Tracks each engine separately, with AI Mode and AI Overviews as two different engines.
  - Says whether it reads the API or the real app.
  - Knows that brand *order* is noise and the brand *set* is more stable.
- **Weak:** single screenshots, or a "you're #3 in ChatGPT" style rank.

**9. "We're already running HubSpot's AEO tool on 25 prompts a week. How would your data line up with it, and can we export your raw data?"**
- **Strong:** expects some differences between tools and explains why. Will hand over raw data or an export and reconcile against our HubSpot results.
- **Weak:** "Our tool is the only accurate one," or the data stays locked in their dashboard.

**10. "How would you show that this work led to leads or sales, when AI sends almost no clicks?"**
- **Strong:** AI's influence tends to show up later as branded search and direct traffic. Would track those trends together with HubSpot and CallRail, and is honest that attribution will be directional.
- **Weak:** promises clean AI-referral ROI numbers.

## Off-site mentions & tactics

**11. "Which websites do AI engines cite for trailer and hauling questions today, and how would you get MTM mentioned there?"**
- **Strong:** would run a citation-source audit first, before claiming to know the answer. Then plans authentic work on the sites that come out of it: trade press, directories, dealer and rental pages, YouTube, forums.
- **Weak:** names a generic set of tactics without checking which sites actually show up for trailer questions, or offers "guest posts at scale."

**12. "What's your approach to Reddit and forums?"**
- **Strong:** real, disclosed participation from real people, or no Reddit work at all. Aware that Reddit has been cracking down on brand manipulation.
- **Weak:** aged accounts, "seeding," or anything undisclosed. Walk away.

**13. "Do you publish 'best X' lists, or get clients placed on them?"**
- **Strong:** explains the risk. Self-promotional listicles have been tied to visibility losses since early 2026, and they often hand the recommendation to competitors.
- **Weak:** makes listicles a core tactic. That is a red flag.

## Being at the cutting edge

**14. "What have you tested yourselves in the last six months, and what surprised you?"**
- **Strong:** a specific experiment or dataset they ran, with a finding that went against what they expected.
- **Weak:** repeats industry headlines and has nothing of their own.

**15. "What's changing in AI search over the next 6–12 months that we should get ahead of?"**
- **Strong:** concrete developments, such as AI Mode's rollout, agentic browsing and shopping agents, changes in the sources engines cite, and Bing's AI performance reporting.
- **Weak:** "AI is the future."

**16. "Can you guarantee results?"**
- **Strong:** "No." Then explains what they *can* commit to: the work delivered, the measurement method and the reporting cadence.
- **Weak:** any guarantee of rankings or citations. That is a disqualifier.

---

## Ask every firm (business terms)
- **Entry offer:** a paid audit or pilot with a fixed fee and a defined deliverable?
- **Term:** the minimum length and the notice period to exit.
- **Ownership:** who owns the prompt set, the data and the content?
- **Who does the work:** who would actually work on our account? Are they the people who publish the research?
- **References:** one client reference we can call.
