---
type: workflow
status: ready, not live
created: 2026-12-29
tags: [hubspot, callrail, sales, workflow]
---

# Weekly HubSpot Update Report

Reminds each rep about trailer buyers who called and aren't finished in HubSpot. A week later, anything with no update goes to Brian Anderson. Rules and test results: [[2026-12-29 Weekly HubSpot Update Report]]

**The easy way:** do step 1, then open the project 16 station and say "run the weekly HubSpot report".

## Thursday
1. **Export from CallRail.** Recordings and call log, covering calls through Wednesday. Steps: [[CallRail Call Transcription (Deepgram)]]
	- First run (January 7): export December and January, so calls from December 22 on are included
2. **Transcribe and add them to the monthly files.** Same note. Costs about $1 to $2

## Friday, before 9:00 am
3. **Run it:** `cd ~/mtm-weekly-hubspot-report && python3 run.py`
4. **Read the last lines.** If it says NOT CHECKED, some calls had no transcript or the call log is too old. Fix that first
5. **Open `Weekly report.xlsx`** in `output/<Friday's date>/`
	- **New reminders:** check every name with something in "Look at this first". Search HubSpot by phone, name, company and email
	- **Goes to Brian:** look each one up in HubSpot, in case the rep finished it this morning
	- **Ask the rep:** the record changed but nothing was logged. Ask before it goes to Brian
6. **Take off anyone who doesn't belong:** `python3 run.py skip 5635550100 "reason"`, then run it again
7. **Allie approves the list.** Then Claude makes one Gmail draft per rep, one for Brian, and one HubSpot task per caller, due in a week
	- A caller with no HubSpot contact needs one added before the task can be linked
8. **Allie sends the emails**
9. **Start the clock:** `python3 run.py sent`

## During the week
- When a rep replies "handled": `python3 run.py handled 5635550100 "what they said"`

## Rules
- Brian never hears about a caller whose rep hasn't had a reminder. The one exception is a caller with no rep
- No counts by rep, no rankings
- Say "may have been missed" and "no update found since the reminder"
- Leave credit details and complaints out
- Never set anyone to Connected | Qualified from this report

## If something breaks

| Problem | Fix |
|---|---|
| "The call log stops on..." | Export CallRail again |
| No new HubSpot backup | Check `~/HubSpot-Backups/daily/` for today's date |
| A skipped week | Nothing. The next run picks up where the last one stopped |
| Rules changed | Run `python3 test_paths.py`. Every line should say ok |
