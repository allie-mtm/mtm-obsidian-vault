# MTM Warranty Center — Cloudflare setup, click by click

Same drag-and-drop pattern as the Uptime Club, Paid Media Tracker and 4D Quote Builder. Use the **MTM Cloudflare account**. Budget about 30 minutes. Nothing is installed on your Mac; everything is done in the Cloudflare dashboard and, for one secret, in HubSpot.

When it is done the app lives at **https://mtm-warranty-center.pages.dev/app** and the public claim form at **https://mtm-warranty-center.pages.dev/claim**.

**Files you will use from this folder (`~/Desktop/mtm-warranty-center/`):**
- `mtm-warranty-center-v6.zip` — the app (drag into Pages)
- `cron-worker/worker.js` — the 15-minute automation Worker (copy/paste)
- `d1-setup.sql` — fallback only; the app creates its own tables on first open

**Names to type exactly** (they are case-sensitive and the app looks for them by name):

| Where | Name |
|---|---|
| Pages project | `mtm-warranty-center` |
| D1 database | `mtm-warranty-center` |
| R2 bucket | `mtm-warranty-center-uploads` |
| D1 binding variable | `DB` |
| R2 binding variable | `UPLOADS` |
| Secrets on the Pages project | `SESSION_SECRET` · `CRON_KEY` · `HUBSPOT_TOKEN` |
| Optional secrets | `TURNSTILE_SECRET` · `RESEND_API_KEY` |
| Cron Worker | `mtm-warranty-center-cron` with `APP_URL` (text) + `CRON_KEY` (secret) |

> The Cloudflare dashboard is slow and its menus move around between months. If a button is not where this says, it is usually one level up or under a "⋯" menu. Give each page 20–30 seconds before assuming something is wrong.

---

## 0. Before you start — the two made-up passwords

The app needs two long random passwords of its own. Nothing issues them; they are simply made up. I already generated them for you: open **`SECRETS - paste these into Cloudflare.txt`** in this folder. You will copy-paste the two values in step 5. (`SESSION_SECRET` signs login cookies; `CRON_KEY` is how the app recognizes its own 15-minute Worker.)

The third secret, `HUBSPOT_TOKEN`, is different: HubSpot creates it for you. Step 5 shows where.

---

## 1. Create the Pages project and upload the app

1. Log in at https://dash.cloudflare.com → pick the **MTM** account.
2. Left menu → **Workers & Pages** (on newer dashboards it is **Compute (Workers)** → **Workers & Pages**).
3. Click **Create** (top right) → choose the **Pages** tab → **Upload assets** (sometimes called "Direct Upload").
4. **Project name**: `mtm-warranty-center` → **Create project**.
5. Drag **`mtm-warranty-center-v4.zip`** into the upload box (or click to browse). It shows 13 files. → **Deploy site**.
6. Wait for **Success!** → **Continue to project**. If you open the site now it will show an error because the database is not connected yet. That is expected.

---

## 2. Create the database (D1)

7. Left menu → **Storage & Databases** → **D1 SQL Database** (older dashboards: Workers & Pages → D1).
8. **Create** (or "Create database") → **Name**: `mtm-warranty-center` → **Location**: leave Automatic → **Create**.
9. Nothing to paste. The app creates all its tables and first-run data (team list, vendors, coverage templates, dropdown lists) the first time anyone opens it.
   *Fallback only:* if the app ever says tables are missing, open the database → **Console** tab → paste the whole of `d1-setup.sql` → **Execute**. Every statement is "IF NOT EXISTS / OR IGNORE", so running it twice is harmless.

---

## 3. Create the photo bucket (R2)

R2 was approved by MJ on 2026-10-06. It is where claim photos and videos live.

10. Left menu → **Storage & Databases** → **R2 Object Storage** (older: **R2**). If this is the first bucket on the account it asks you to enable R2 and confirm the free-tier billing page; do that.
11. **Create bucket** → **Bucket name**: `mtm-warranty-center-uploads` → **Location**: Automatic → leave everything else default → **Create bucket**.
12. Do **not** turn on "Public access" / r2.dev subdomain and do not add a custom domain. Keep it private. The app serves files only to signed-in users through its own URL.

---

## 4. Connect the database and bucket to the app

13. **Workers & Pages** → click **mtm-warranty-center** → **Settings** tab.
14. Scroll to **Bindings** → **+ Add** (older dashboards: separate "D1 database bindings" and "R2 bucket bindings" sections under Functions).
    - Type **D1 database** → **Variable name**: `DB` → **D1 database**: `mtm-warranty-center` → **Save**.
    - **+ Add** again → Type **R2 bucket** → **Variable name**: `UPLOADS` → **R2 bucket**: `mtm-warranty-center-uploads` → **Save**.
15. If the dashboard asks for an environment, choose **Production**. (If it offers "Production" and "Preview" separately, Production is the only one that matters.)

---

## 5. Add the secrets

16. Still in **Settings** → **Variables and Secrets** → **+ Add**. For each one choose Type **Secret** (not Text), type the name exactly, paste the value, **Save**:
    - `SESSION_SECRET` = the first random string from step 0
    - `CRON_KEY` = the second random string from step 0 (you will paste the same value into the Worker in step 8)
    - `HUBSPOT_TOKEN` = the HubSpot key from the box below. You can add this one later; the app works without HubSpot and just shows "HubSpot: no key" in Settings.
17. **Fresh deploy** (bindings and secrets only switch on with a new deploy): **Deployments** tab → **Create deployment** (top right; if hidden, it is under the ⋯ on the latest deployment or on the Overview tab) → Production → drag in the same **`mtm-warranty-center-v4.zip`** again → **Save and Deploy** → wait for Success.

**Getting the HubSpot key** (needs a HubSpot super admin — that is you):
- HubSpot → ⚙️ **Settings** → **Integrations** → **Private Apps** (HubSpot may instead show **Service keys** / **Legacy private apps** — either works the same) → **Create**.
- Name: **MTM Warranty Center**.
- **Scopes** tab → search and tick these:
  `crm.objects.deals.read` · `crm.objects.deals.write` · `crm.objects.contacts.read` · `crm.objects.contacts.write` · `crm.objects.companies.read` · `crm.objects.companies.write` · `crm.objects.owners.read` · `crm.schemas.deals.read` · `crm.schemas.deals.write` · `files`
  If HubSpot also offers `crm.objects.notes.write`, tick it too (timeline notes are documented under contacts write, but some portals require the notes scope).
  Compared with the 4D quote builder key, the new ones are **owners.read** (so deals get the right owner) and **schemas.deals read/write** (the one-time button that creates the Warranty pipeline and `warranty_*` properties).
- **Create app** → **Continue creating** → **Show token** → **Copy**. Paste it as `HUBSPOT_TOKEN` in step 16. Treat it like a password; it is never shown again.

---

## 6. First sign-in

18. Open **https://mtm-warranty-center.pages.dev/app**. The first load takes a few seconds while the app builds its tables.
19. Email: **allie@mtmbuilt.com** → it says "Welcome! First sign-in — pick a password" → type a password (8+ characters) twice → Continue.
20. A QR code appears. Open **Google Authenticator** (or Authy / 1Password) on your phone → **+** → scan it → type the 6-digit code → Continue. Save the recovery codes it shows somewhere safe (Account page can regenerate them).
21. You are in. **Settings → Team** has three active people: you (Admin), **Drake** (Warranty owner — decides any claim) and **Steve S.** (Service approver). They sign in the same way (their email → pick a password → scan QR). Nine more people (James, Jill, Brad, Jim Streitmatter, Carl, Nick, Joel, Larry, Steve W.) are listed but switched off — no sign-in, no emails — until you edit one and tick **Active**. Check Drake's and Steve's email addresses on that page before they sign in (seeded as drake.s@ and steve.s@).

---

## 7. Switch on HubSpot (in the app)

22. **Settings → HubSpot**. The Connection panel should show **Token: set · API ok**. If it shows a red error mentioning scopes, go back to the HubSpot app and tick the missing scope, then reload this page (no redeploy needed; scopes apply instantly).
23. Click **Set up / repair pipeline & properties**. This creates the **Warranty** deal pipeline (6 stages that mirror the app: New · Triage · Pending Approval · Approved · Denied · Closed) and the `warranty_*` deal properties in HubSpot, then saves the stage IDs. It takes ~10 seconds. You can click it again any time; it only adds what is missing.
24. Click **Match team to HubSpot owners** so Drake's / Steve's deals are owned by them (looks up their HubSpot user by email; only active people with an email are matched).
25. Set **Sync claims to HubSpot = On** → **Save**. From here every claim gets a Warranty deal, approvals create the flagged Parts/Service deal, photos go to the deal's Files, and the timeline fills in.
26. (Later) In HubSpot → **Automation → Workflows**: the three customer-email workflows (receipt / need-info / decision, EN + ES). The recipe with property names is on that same Settings → HubSpot screen.

---

## 8. The 15-minute automations (one small Worker)

This is what sends the nudges, vendor chasers, Drake's 7 am board and the Monday digest, and checks HubSpot for stage changes.

27. **Workers & Pages** → **Create** → **Workers** tab → **Start with Hello World** (or "Create Worker") → **Name**: `mtm-warranty-center-cron` → **Deploy**.
28. **Edit code** → select everything in the editor (⌘A) → delete → paste the whole of **`cron-worker/worker.js`** → **Deploy** (top right) → close the editor.
29. Worker → **Settings** → **Variables and Secrets** → **+ Add**:
    - Type **Text** → Name `APP_URL` → Value `https://mtm-warranty-center.pages.dev` → Save
    - **+ Add** → Type **Secret** → Name `CRON_KEY` → Value = the **same** CRON_KEY as step 16 → Save
30. **Settings → Triggers** → **Cron Triggers** → **+ Add** → Schedule `*/15 * * * *` (every 15 minutes) → **Add** / Save.
31. Check it: back in the app, **Settings → Automations** shows **Last tick** with a time within 15 minutes (or press **Run the 15-minute tick now** there). To run the Worker itself immediately, open
    `https://mtm-warranty-center-cron.<your-account-subdomain>.workers.dev/?key=<CRON_KEY>` — the Worker's URL is on its overview page. You get a small JSON of counts back, never claim data.

Until a `RESEND_API_KEY` exists, every internal email (nudges, digest, board) waits in the app's **Inbox** instead of being emailed. That is fine for the first weeks.

---

## 9. Optional — any time later

- **Bot check on the public form:** Cloudflare → **Turnstile** → **Add widget** → name "MTM Warranty Center claim form", hostname `mtm-warranty-center.pages.dev`, Managed → Create. Put the **Secret key** on the Pages project as secret `TURNSTILE_SECRET` (then re-upload the zip as in step 17) and the **Site key** in the app under **Settings → General → Turnstile site key**.
- **Real emails for the internal alerts:** create a Resend account, verify the `mtmbuilt.com` sending domain (needs the DNS records; IT may need to add them), make an API key → Pages secret `RESEND_API_KEY` → re-upload the zip as in step 17. The from-address is **Settings → General → Email from** (default `MTM Warranty Center <warranty@mtmbuilt.com>`).
- **Cloudflare Access in front of the app** (extra wall before the login page): Zero Trust → Access → Applications → Add → Self-hosted → domain `mtm-warranty-center.pages.dev` → policy "Allow emails ending in @mtmbuilt.com". Then add Pages variables `ACCESS_TEAM_DOMAIN` (e.g. `mtm.cloudflareaccess.com`) and `ACCESS_AUD` (the app's Audience tag) → re-upload the zip as in step 17. Leave the `/claim` path out of the policy or customers can't reach the form.
- **Custom domain** (e.g. `warranty.mtmbuilt.com`): Pages project → **Custom domains** → Add; if `APP_URL` on the cron Worker changes, update it there too.
- **Email-in imports** (`email-worker/worker.js`): only once Drake has a scheduled Acumatica export; needs Email Routing on a domain in this Cloudflare account. Settings on that Worker: `APP_URL`, `CRON_KEY`, `ALLOWED_SENDERS`.

---

## 10. After go-live checklist

- Settings → Coverage templates: the 5-year curve for 2026-and-earlier units is now the real one (100/90/60/40/20, v5) — nothing to do unless the document changes.
- Settings → General: SLA days, outside-shop rate cap, claim window.
- Vendors page: fill in contacts / portals for the 8 seeded vendors.
- Link **/claim** from the website warranty page and the 4D owner's manual; **Form links** inside the app makes pre-filled links Drake can text.
- Export the Club app's claims / loaners / vendors / trailers CSVs → **Import** page → then strip those modules from the Club app.
- Ask Drake which Acumatica inquiries he can export (Trailers Shipped, WR orders, 25.90 accrual) and map them once on the Import page; the mapping is remembered.

---

## Updating to v5 (2026-11-11) — Drake's first feedback round

1. Cloudflare dashboard → **Workers & Pages** → `mtm-warranty-center` → **Create deployment** → drag in `mtm-warranty-center-v5.zip` → **Save and deploy**.
2. Open https://mtm-warranty-center.pages.dev/app and check the footer says **build v5**. The first page load after the deploy adds the new columns and the Transfers table by itself (no SQL to paste) and swaps the placeholder 5-year curve for 100/90/60/40/20 — only if nobody has edited that template.
3. Quick checks: submit a test claim at https://mtm-warranty-center.pages.dev/claim (this was failing with "no column named model" on v4) and mark it spam afterwards · open https://mtm-warranty-center.pages.dev/transfer · sidebar shows **Voided warranties** and **Transfers** · Settings → Coverage templates shows the 5-year template at 100 / 90 / 60 / 40 / 20.
4. No new secrets, bindings or cron changes. Rollback = Create deployment with `mtm-warranty-center-v4.zip` (the extra columns/table are harmless to v4).

## Updating to v6 (2026-11-11) — seven-year warranty = 2027 models only

Deploy this one instead of v5 if v5 is not up yet (v6 includes everything in v5; same steps and same checks as above, with `mtm-warranty-center-v6.zip`, footer **build v6**).
Extra check: Settings → Coverage templates shows the seven-year template as model years **2027 – 2027**, plus a new internal five-year template for 2028 and later. The public transfer form lists only the 2027 seven-year table and the five-year table; it says nothing about later model years. If leadership keeps seven years going forward: edit the seven-year template's "Model year to" (blank = no end) and untick Active on the 2028 one. No rebuild needed.

## Updating to v7 (2026-11-11) — authenticator code once every 10 days

Deploy this one instead of v5/v6 if they are not up yet (v7 includes everything in both; same steps and checks, with `mtm-warranty-center-v7.zip`, footer **build v7**). No SQL, no new secrets.
What changed: after a correct authenticator code, that browser is remembered for **10 days** and sign-in is password only. The code is asked again after 10 days, on any other browser or device, after a password change/reset, and after **Reset 2FA** (Settings → Team). The 10 days are fixed in code (`TRUST_DAYS` in `src/00-core.js`).
Check: sign in with the code once, sign out, sign in again → it goes straight in after the password. Everyone enters the code one more time after this deploy.

## Updating later

`python3 tools/build.py v8` → makes `mtm-warranty-center-v8.zip` → Pages project → **Create deployment** → drag it in. The app repairs its own schema on the first request after a deploy, so there are no migrations to paste.

Local preview: `PATH="$HOME/.local/node-v24.18.0-darwin-arm64/bin:$PATH" MOCK_HUBSPOT=1 node --experimental-sqlite tools/dev-server.mjs` → http://localhost:8790/app (fake HubSpot at /__mock). Tests: `node tests/smoke.mjs`.

## If something goes wrong

| Symptom | Fix |
|---|---|
| Site shows "Server error" or "no such table" right after deploy | Bindings not active yet → re-upload the zip (step 17). Still failing → run `d1-setup.sql` in the D1 Console. |
| "Uploads are off" when adding photos | `UPLOADS` binding missing or misspelled → step 14, then re-upload the zip (step 17). |
| Sign-in loops back to the login page | `SESSION_SECRET` missing → step 16, re-upload the zip (step 17), sign in again. |
| Settings → HubSpot says "no key" | `HUBSPOT_TOKEN` not set or the deploy predates it → re-upload the zip (step 17). |
| HubSpot test says MISSING_SCOPES | Tick the scope it names on the HubSpot app → Test again. |
| Automations "Last tick" never fills | Worker's `APP_URL` has a typo or the two `CRON_KEY`s differ → fix, then open the Worker URL with `?key=` to see the status code. |
