---
type: project
status: waiting on Allie
created: 2026-12-28
area: Sales & HubSpot
tags: [callrail, hubspot, automation, design-note]
---

# Real-Time Calls to HubSpot

Brief: [[15 - Real-Time Calls to HubSpot]] · Page: [Calls to HubSpot](https://claude.ai/artifact/CV2tj9pRtSMt6ivHNXpW9t)

## Answer
- **Yes, it can run by itself.** Expect a complete HubSpot lead about 7 minutes after hang-up on a normal call, and a little over 20 at worst.
- **Instant isn't possible.** Everything waits on CallRail finishing the recording.
- **Recommended setup:** a small custom service. CallRail sends a notice, Cloudflare passes the recording to Deepgram and Claude, and the result goes into HubSpot.
- **Cost:** about $15 a month on top of today's CallRail bill.
- **Test result:** on 130 reviewed calls it had not been tuned on, it caught all 106 buyers. It handled 103 by itself and sent 3 for a quick look.
- **Nothing is live.** The test version only reads.

## Decisions for Allie

| # | Decision | Suggested |
|---|---|---|
| 1 | How contacts get created | Automatically when clearly a buyer, quick look when unclear |
| 2 | Who does the quick looks | Allie while testing. About 5 a month |
| 3 | Reminder timing | Rep after 1 business day, Brian Anderson after 3 more |
| 4 | Lead status after a real conversation with a buyer | **Decided Dec 29:** set to Connected \| Qualified automatically. Voicemails go in as New |
| 5 | Can caller emails become marketing contacts automatically | No, only after the caller agrees. See Email and ads |
| 6 | Go to stage 2, which needs the accounts below | After marking the review file |
| 7 | Where it runs | **Decided Dec 29:** company accounts and Cloudflare. Nothing depends on Allie's Mac |
| 8 | Weekly report | **Decided Dec 29:** yes. Suggested for Fridays at 8am, to Brian Anderson and Allie |

## Path from call to lead

| Step | Today | Proposed | Runs by itself? |
|---|---|---|---|
| 1. Get the call | Monthly export by hand | 5 to 6 minutes after hang-up, up to 20 | Yes |
| 2. Transcribe | Script started by hand | Under a minute (estimate, not timed) | Yes |
| 3. Sort the call | Claude, started by hand | About 5 seconds, together with step 4 | Yes |
| 4. Pull the details | Claude, started by hand | Included in step 3 | Yes. Emails and unclear names need confirming |
| 5. Match | By hand | Seconds (estimate) | Yes. Possible duplicates get a quick look |
| 6. Save to HubSpot | CallRail makes a phone-number contact. A rep adds the rest | Seconds (estimate) | Yes |
| 7. Assign and create a task | A rep or Allie | Seconds (estimate) | Yes. Illinois callers with no rep on the call go to Allie |
| 8. Follow up | Nothing automatic | Reminder after 1 business day, Brian Anderson after 3 more | Yes |
| 9. Remarket | Only if an email was entered | When the caller agrees | Needs a person |

- The 5 to 6 minutes comes from 16 of 16 calls logged in HubSpot from Dec 23 to 28 (5.1 to 6.2 minutes). That is CallRail's HubSpot connection. The notice itself hasn't been timed.
- The 20-minute limit is from [CallRail's API documentation](https://apidocs.callrail.com/), read Dec 28, 2026. After 20 minutes the notice goes out even if the recording isn't ready.

## Setups compared

| Setup | Speed | Added monthly cost | Upkeep | Verdict |
|---|---|---|---|---|
| **Small custom service** | About 7 minutes | About $15 | Allie publishes it on Cloudflare. Claude fixes it | **Recommended** |
| Scheduled job on the Mac | Up to an hour or more | About $10 | Mac has to be on and online | Ruled out. It can't depend on a Mac |
| Zapier or Make | About 7 minutes | Make from $12, Zapier from $29.99, plus Deepgram and Claude | Harder to join transferred calls and check for duplicates | Not worth it |
| CallRail's own tools | About the same | Unknown. Needs a plan change | Lowest | Transcripts and summaries only |
| HubSpot's own tools | Not possible | None | None | Can't read these recordings |

- **CallRail:** transcripts through its API need Premium Conversation Intelligence since May 21, 2026 ([API documentation](https://apidocs.callrail.com/)). Public plans that include it start at $150 a month ([pricing](https://www.callrail.com/pricing)). We're on an older $185 plan, and what a switch would cost is not found.
- **CallRail's HubSpot connection** creates leads, adds activity to existing contacts, and can add call summaries ([CallRail](https://www.callrail.com/integrations/hubspot)). Its page doesn't say it picks the owner, checks the real name or makes a task.
- **HubSpot** only transcribes calls for users with a paid Sales or Service seat, and only WAV, FLAC or MP4 files ([HubSpot](https://developers.hubspot.com/docs/api-reference/latest/crm/extensions/calling-extensions/recordings-and-transcriptions)). CallRail recordings are MP3.
- **Zapier:** 750 tasks a month is $29.99 billed monthly ([pricing](https://zapier.com/pricing)). About 250 calls with several steps each would go over that. The price of the next size up is not found.
- **Make:** $12 a month for Core with 10,000 credits shown ([pricing](https://www.make.com/en/pricing)). The page doesn't say if that is the monthly or annual price.

## Monthly cost
Based on Nov 1 to Dec 22: about 250 real calls and 780 minutes a month.

| Item | Estimate | Source |
|---|---|---|
| Deepgram, English and Spanish with name hints | $5 | $0.0052 + $0.0013 a minute, [pricing](https://deepgram.com/pricing), labelled promo pricing |
| Claude | $5 | Test average of 1.8 cents a call |
| Cloudflare | $5 | Paid plan. The free plan may be enough, but limits each run to 10 ms of processing |
| **Total** | **About $15** | |

- CallRail stays as is. The included 1,500 API calls a month cover an hourly check plus the recordings.
- Website pool and Rentals & Used calls have only been recorded since Dec 23, so minutes will go up. Double the volume would be about $25.

## Test results

| Test | Buyers | Handled automatically | Quick look | Missed |
|---|---|---|---|---|
| 130 reviewed calls it was not tuned on | 106 | 103 | 3 | 0 |
| 65 reviewed calls used for tuning | 51 | 50 | 0 | 1 |
| 60 random 2026 calls | 27 | 27 | 0 | 0 |

- **Wrongly added:** none. No non-buyer was handled automatically in any of the three sets.
- **The one miss:** the transcript held only the voicemail greeting, so there was nothing to read.
- **Type of interest:** right on 121 of 121 in the 130-call set.
- **Names:** 68 of 79 matched. Seven of the 11 misses were never said on the call. The other four were spelling or a second person (Cesar and Caesar, Derek and Derik, Rob and Robert, Jim and Tim).
- **Emails:** 10 of 13 matched the email already in HubSpot. All three wrong ones were close, and two of those had been spelled out. So an email is never saved until the rep confirms it.
- **Known duplicates:** of 8 callers the December audit found under a second number, it spotted 4. The other 4 gave a different name, a misheard one, or none.
- **How far to trust this:** the reviewed callers were first found by Claude, then checked by Allie. The 60 random calls were labelled by Claude from shortened transcripts. Allie's marks in the review file are the real test.

### November 2 to December 22, start to finish
- 194 recorded calls, 141 from buyers, 129 different callers
- 51 of those callers had no contact with an owner when they called
- 137 handled automatically, 9 quick looks, 48 no action
- 85 tasks. The rest were calls the contact's own rep had already taken, so they only get the summary

## What it would do in HubSpot

### Avoiding duplicates
- Looks for the phone number first, then email.
- Then looks for the same name in the same state, or the same company, under another number. A hit goes to a quick look.
- Fills in the blank contact CallRail already made instead of adding a second one.
- Joins the two records a transferred call creates. 259 records became 194 calls.

### Protecting what a rep entered
- Fills blanks only. The one exception is the caller ID name on a blank CallRail contact with no owner.
- If the call and HubSpot disagree, the difference goes in the task.
- An existing owner and lead status stay as they are.
- When it sets a status, the call summary says the status was set automatically from that call, with the date. A later audit can see why.

### Who gets it

| Order | Rule |
|---|---|
| 1 | The contact's current owner |
| 2 | Rentals and used: Ken Mecum. Rentals move to Lexie Mendoza in 2027 |
| 3 | 4D: Carl Puetz |
| 4 | The rep the caller was sent to |
| 5 | The rep who had the conversation |
| 6 | Territory, by the state given, or by area code and marked as such |
| 7 | Allie |

### Tasks
- No task if the owner took the call. A repeat call within 5 days adds to the open task.
- Rep's task is due the next business day. If it is still open 3 business days later, Brian Anderson gets an alert.
- Alerts read as "this caller still needs a call back".

### Weekly report
One list of callers still waiting on a call back, so nobody has to go looking.

| Part | Plan |
|---|---|
| When | Fridays at 8am, an hour before the reps' weekly "Update HubSpot" calendar reminder |
| Who gets it | Brian Anderson and Allie, in a Google Chat space with only the two of them |
| At the top | Buyer calls that week, how many are handled, how many are still waiting |
| The list | Callers with an open follow-up task, grouped by rep, newest first |
| Each line | Name, company, what they want, call date, days waiting, HubSpot link |
| At the bottom | Quick looks not done, and callers with no owner |
| Nothing waiting | One line that says so |

- **Wording:** "Callers still waiting on a call back". No scores and no ranking of reps.
- **How a caller comes off the list:** the rep completes the task. Calls from a personal phone don't show in HubSpot, so an open task can mean the call back wasn't logged.
- **Not on the list:** callers whose own rep took the call, because those don't get a task.
- **During the watch-only weeks:** no tasks exist yet, so Allie gets a practice copy listing that week's buyer calls.
- **Added cost:** none expected. It uses the same Cloudflare service.

### HubSpot workflows to watch
- "Assign NE leads to Bob" (1621084687) starts when a state is filled in and can set the status back to New. Northeast rentals and used callers need a test first.
- The Marketing Lead Source workflow (1930878866) already handles lead source, so the service leaves it alone.

## Email and ads
Based on 141 buyer calls from Nov 2 to Dec 22.

- 46 callers gave an email (33%).
- When it was asked for, 33 of 40 gave one.
- It was asked for on 40 of the 141 calls. **Asking on every call is the biggest gain, and it's free.**

| Way to get an email | Fit |
|---|---|
| Rep asks on the call: "What's the best email for your quote?" | Best. Start here |
| Task tells the rep the email is missing | Built into the test version |
| Rep texts a quote form link after the call | Good backup, and the form can ask for permission |
| Automatic text to every caller | Hold until the permission question is settled |

### Permission

| Use | What the source says |
|---|---|
| Marketing email | [HubSpot's policy](https://legal.hubspot.com/anti-spam-policy) asks for "express, verifiable consent". US law ([FTC guide](https://www.ftc.gov/business-guidance/resources/can-spam-act-compliance-guide-business)) focuses on opt-outs, honored within 10 business days |
| Rep's own quote email | HubSpot's consent rule has an exception for transactional messages with no marketing content. Whether a rep's quote counts is not spelled out |
| Marketing texts | Written consent is needed for marketing sent with an autodialer ([47 CFR 64.1200](https://www.law.cornell.edu/cfr/text/47/64.1200)). Ask a lawyer before any automatic text |
| Sales calls to do-not-call numbers | An inquiry covers 3 months, a purchase 18 months (same rule) |
| Meta audiences | MTM Trailers must have "all necessary rights and permissions" ([Meta terms](https://www.facebook.com/legal/terms/customaudience)) |
| Google audiences | Only information collected directly. The privacy policy must say data is shared. Targeting needs 90 days and $50,000 lifetime spend ([Google](https://support.google.com/adspolicy/answer/6299717)) |

- **Marketing contact count:** contacts made this way start as [non-marketing](https://knowledge.hubspot.com/records/default-marketing-statuses-for-created-contacts), so they add nothing at first.
- **Watch this:** workflow 1665545308 turns contacts with an owner and a real email into marketing contacts. Once a rep confirms a caller's email, it would add them. At most about 27 a month, against the 17,000 limit.
- Phone numbers can go to ad audiences without an email if the privacy policy covers it. The MTM Trailers privacy policy hasn't been checked for this.

## When something breaks

| Problem | What happens |
|---|---|
| CallRail's notice never arrives. CallRail doesn't resend | An hourly check picks up any call without a result |
| Deepgram, Claude or HubSpot is down | Tries again, then holds the call for the next hourly check |
| Recording missing | Waits, then lists the call for a quick look |
| Whole service stops | A daily Google Chat message says how many calls came in and were saved. No message means it is down |

## What it can't catch
- Calls and texts on a rep's own cell phone
- Voicemails with no message, and callers who hang up
- Callers who give no name. The task says so
- Someone calling from a new number who gives a different name

## Go-live stages

| Stage | What happens | Needs |
|---|---|---|
| 1. Check the test | Allie marks the review file. Rules get fixed | About an hour of marking |
| 2. Watch only | Runs on real calls for two weeks and writes a list. HubSpot isn't touched | Accounts below |
| 3. Callers with no owner | Fills in or creates the contact, summary, owner and task. **This stops the most leads getting lost** | Allie's yes, and a HubSpot key that can write |
| 4. Everyone else | Adds summaries to contacts a rep already owns | Two clean weeks of stage 3 |
| 5. Reminders and weekly report | Rep first, then Brian Anderson. The Friday list goes to Brian and Allie | Brian's OK on timing |
| 6. Email and ads | Quote form link and audiences | Permission decisions |

## Setup list
- Every account below belongs to MTM Trailers, not to one person, with a second person who can get in.
- The hourly check, daily message and weekly report all run on Cloudflare. Matching looks in HubSpot directly, not in the nightly backup on the Mac.

| Item | Who |
|---|---|
| Mark the review file | Allie |
| CallRail API key and after-call notice | Allie |
| Cloudflare service, published from a zip with steps | Allie |
| Deepgram key (account exists) | Allie |
| Claude API account with billing, separate from the Team plan | Allie, MJ if it needs spending approval |
| HubSpot Service Key. New private apps ended Oct 26, 2026, and Service Keys are in beta. Confirm it can write notes and tasks | Allie |
| Google Chat alert link, plus a space for the weekly report | Allie |
| Pick the second person with access | Allie. Daniel may be the fit |
| Service build, tests, instructions and a written SOP | Claude |

## Paragraph for MJ
> We can make sure no caller gets lost. A few minutes after someone calls about a trailer, their real name, company, what they want and a short summary would be in HubSpot, with the right salesperson assigned and a follow-up task. If nobody has called them back after a few days, Brian gets a heads-up, and every Friday he gets one list of callers still waiting. It runs on company accounts, not on one person's computer. It costs about $15 a month on top of what we already pay CallRail. In testing on 130 past calls, it caught all 106 buyers. What we need from you: approval for the small monthly cost, and support for asking every caller for an email.

## Test version
- Folder: `~/mtm-calls-to-hubspot/` with a README
- Command: `cd ~/mtm-calls-to-hubspot && python3 run.py`
- Review file: `~/mtm-calls-to-hubspot/output/Review - Calls to HubSpot.xlsx`, 255 calls, quick looks at the top
- November and December in full: `Review - 2026-11.xlsx` and `Review - 2026-12.xlsx` in the same folder
- Matching uses the nightly HubSpot backup, so owners and statuses are as of today, not the day of the call.

## Also noticed
- CallRail shows a warning on Website pool: "Numbers swapping too fast. Your leads may not be tracking correctly."

## Five sample calls

### 1. John Reeve, new trailer

| | |
|---|---|
| Decision | Automatic: clear buyer |
| Existing contact | None, so a new contact |
| Contact | First name: John; Last name: Reeve; Company: Reeve Marine Inc.; City: Long Island; State: NY |
| Owner | Bob Nason (had the conversation) |
| Lead status | Connected \| Qualified |
| Summary | John Reeve of Reeve Marine on Long Island wants a steel end dump for large rock, leaning to a half-round tandem around 34 ft, with delivery around January. He runs into Connecticut and Massachusetts. Bob is to send pictures of options, then work on pricing. |
| Task | Follow up with John Reeve, Reeve Marine Inc.: new trailer |
| Task details | Bob to send pictures of elliptical flat floor and round bottom trailers, with aluminum and steel frames, by the day after the call. Also check build lead time.<br>Confirm email, heard as reevemarinecon@gmail.com |
| Due | Dec 15. Brian Anderson alerted Dec 18 if still open |

### 2. Zach Sublett, rental, lease

| | |
|---|---|
| Decision | Automatic: clear buyer |
| Existing contact | Blank CallRail record, gets filled in |
| Contact | First name: Zach; Last name: Sublett; Company: Sublett Excavating |
| Owner | Ken Mecum (handles rentals) |
| Lead status | Connected \| Qualified |
| Summary | Zach of Sublett Excavating wants a ready-to-go 26 ft full frame air ride end dump to rent, and asked for a couple of lease options. Ken Mecum is to call about the rental, and Eduardo will send lease options. |
| Task | Follow up with Zach Sublett, Sublett Excavating: rental |
| Task details | Ken Mecum to call about rental, likely within minutes; Eduardo to email lease options and follow up.<br>Confirm email, heard as zachsublett@gmail.com |
| Due | Dec 14. Brian Anderson alerted Dec 17 if still open |

### 3. Randy Davis, new trailer, used trailer

| | |
|---|---|
| Decision | Automatic: clear buyer, left a voicemail |
| Existing contact | None, so a new contact |
| Contact | First name: Randy; Last name: Davis; Company: Davis Trucking |
| Owner | Carl Puetz (territory: OH (from the area code)) |
| Lead status | New |
| Summary | Randy Davis of Davis Trucking left a voicemail looking for a couple of end dump trailers, aluminum frame with steel bed or possibly another setup. He asked for a call back. |
| Task | Call back Randy Davis, Davis Trucking: new trailer |
| Task details | Carl to call Randy back. |
| Due | Dec 7. Brian Anderson alerted Dec 10 if still open |

### 4. Charlie Mumford, used trailer

| | |
|---|---|
| Decision | Automatic: clear buyer |
| Existing contact | None, so a new contact |
| Contact | First name: Charlie; Last name: Mumford |
| Owner | Ken Mecum (handles used trailers) |
| Lead status | Connected \| Qualified |
| Summary | Charlie Mumford asked about a used four-axle, short-sided trailer and its condition. Carl is having Ken (used and rentals) call him back at the number he called from. |
| Task | Follow up with Charlie Mumford: used trailer |
| Task details | Ken to call Charlie back at the number he called from about the used trailer. |
| Due | Dec 7. Brian Anderson alerted Dec 10 if still open |

### 5. Josh Wells, new trailer, used trailer

| | |
|---|---|
| Decision | Quick look: may already be in HubSpot under a different phone |
| Existing contact | Possible match, shown for a check |
| Contact | First name: Josh; Last name: Wells |
| Owner | Carl Puetz (territory: OH (from the area code)) |
| Lead status | New |
| Summary | Josh Wells left a voicemail saying he is also interested in getting a 23-foot end dump, and that Carl is currently dealing with his dad on one. He asked for a callback. |
| Task | Call back Josh Wells: new trailer |
| Task details | Carl to call Josh back.<br>Same person? Josh Wells, Wells&Sons Paving LLC, owner Carl Puetz: https://app.hubspot.com/contacts/44009009/record/0-1/149872486747 |
| Due | Dec 21. Brian Anderson alerted Dec 24 if still open |
