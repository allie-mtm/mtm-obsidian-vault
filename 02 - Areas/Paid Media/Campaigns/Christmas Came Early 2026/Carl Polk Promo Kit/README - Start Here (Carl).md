# Polk Promo Send: Start Here

Carl, this kit lets your Claude send the Christmas Came Early promo from **your Gmail** to Brian's Polk list. It goes out in batches so Google doesn't flag your account.

## What's already done
- Brian's two Polk lists (1,834 emails) were combined and checked against HubSpot. **1,012 were removed** because they already got this promo on 12/1, had bounced before, had unsubscribed, or are on our exclusion lists.
- **822 people are left to send to.** They're in this Google Sheet, shared with you:
  https://docs.google.com/spreadsheets/d/13Ztd31qrLnI9GND3wbKrVRqAKXE5Tdxl9nfsy-YebtU/edit
- Allie forwarded the promo email to your inbox. Claude will strip the "Fwd" and Allie's HubSpot tracking out of it before anything goes out.

## One-time setup (about 5 minutes)
1. In Claude, make sure **Gmail** and **Google Sheets** are connected (Settings → Connectors). Log in as carl@mtmbuilt.com.
2. Add the instructions:
   - **Claude desktop / Cowork:** Settings → Capabilities → Skills → upload the `polk-promo-send.zip` file in this folder.
   - **Or a Claude Project:** create a project called "Polk Promo Send" and paste the full contents of `SKILL.md` into the project instructions.
3. Start a chat and type: **"Set up the Polk promo email."**
   Claude will find Allie's forward, clean it, and send *you* a test. Your normal Gmail signature goes at the bottom. Check it on your phone. Then Claude emails Allie a test and a setup report. **Nothing goes to customers until Allie replies approving it.**

## Every weekday after that
Type: **"Run the Polk promo send."** That's it.
- Schedule: 50 emails on day 1, 150 on day 2, then 300 a day. About 4–5 weekdays total.
- Claude checks bounces and replies first, marks everything in the sheet, and gives you a short report. It also emails that report to Allie automatically, so you don't need to forward anything.
- **Replies come to you.** Claude lists them, and you answer them yourself, like any lead.
- If someone replies "unsubscribe", Claude marks them and they never get another email.

## If something looks off
Claude stops on its own if bounces spike or Gmail complains, and it emails Allie right away. Don't push it to keep going. Wait for Allie.
