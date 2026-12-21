# Polk List Promo Send via Carl's Gmail (Dec 2026)

**Ask (12/2):** Brian wants the Christmas Came Early promo sent to two Polk registration lists (Carl's 12/2 email "Polk List from Brian", 2 .xlsx). Importing them into HubSpot would push marketing contacts over the tier threshold, so the emails go out from Carl's Gmail through his Claude.

## List scrub (HubSpot, read-only)
- 1,834 unique emails (2021-22 + 2022-23 files; 166 on both). Every owner runs a competitor's end dump. No NY or PA.
- Removed **1,012**: 740 already got CCE Dec 2026 via HubSpot on 12/1 · 181 hard-bounced · 56 unsubscribed · 35 in HubSpot but not sent the promo (likely exclusion list; the list-membership filter errored, so all 35 were left out to be safe).
- Last year's Polk list was imported into HubSpot ("Christmas Comes Early - November 2025 - Polk List"), which is why the overlap is so large.
- **822 to send.**

## Assets
- Drive folder: https://drive.google.com/drive/folders/1lNOcOtvmRRkhgeaS1CmoEQ7lWQLH2PGy
- Send List sheet (shared w/ Carl, editor): https://docs.google.com/spreadsheets/d/13Ztd31qrLnI9GND3wbKrVRqAKXE5Tdxl9nfsy-YebtU/edit
- Removed list: https://docs.google.com/spreadsheets/d/16-hk4TwSYb4UmTa2pR2_u5HAbrjb80715p1rFDD-ntw/edit
- Kit: [[Carl Polk Promo Kit/SKILL]] + [[Carl Polk Promo Kit/README - Start Here (Carl)]]; zip on Desktop.

## Decisions (Allie, 12/2)
- Scrub first: yes. Pace: ramp 50 → 150 → **300/day**, weekdays only. Body source: Allie's personal-email forward, cleaned (Fwd stripped, HubSpot tracked links → clean URLs, HubSpot footer → plain address + reply-to-unsubscribe line). Tracking: Google Sheet.
- Gate: test to Carl → test to Allie → no customer sends until Allie approves.
- Carl's CallRail number 309-388-3559 stays in the body; sends go out without his Gmail signature (it shows 309.883.7856).

## Update (Allie, 12/2)
- The forward is most likely the **unassigned** version, so Carl's Gmail signature gets added (`includeSignature: true`). His Claude checks the version first: unassigned → signature on; Carl rep version → off; anything else → stop and email Allie.
- Carl's Claude **emails Allie directly** from carl@ with the setup report (awaiting OK), daily run reports, safety stops, and completion. No customer sends until Allie replies approving.
