---
type: sop
area: Reporting
tool: Claude Code
target: 2026 Marketing Dashboard (Google Sheet)
source: 2026 SALES PERFORMANCE.xlsx
last_run: 2026-07-14
---

# Marketing Dashboard — Update SOP

Recurring process for refreshing the **[2026 Marketing Dashboard | MTM Trailers](https://docs.google.com/spreadsheets/d/1999GvehcW0gEha1naOGFA2NBhxTPP6JnvtSQO9UPPTI/edit?gid=801133617#gid=801133617)** (Google Sheet) from the current sales data. Feeds MER-by-channel reporting to MJ.

## What this does
Maps each **paid-media** sale from the sales sheet into the dashboard's **Raw Data** tab, columns **N–S** (revenue by channel × trailer type). Then produces a list of paid-media buyers to check for **first-time vs repeat** customer (which feeds columns **T–V**, New-Customer Revenue).

## Inputs
1. **`~/Downloads/2026 SALES PERFORMANCE.xlsx`** — download the most recent copy before each run (File → Download → .xlsx). Overwrite the old one.
2. The live dashboard (link above). Owned by allie@mtmbuilt.com; tabs are protection-marked but the owner can edit.

## The mapping rules (source of truth)

**Which sales count:** only paid-media first touch. Everything else (Sales | Customer, Referral, Previous Lead, Organic, Call In, Email, etc.) is excluded.

**Source tabs & columns:**
| Sales-sheet tab | Sale price | First-touch | Order date | Deposit date |
|---|---|---|---|---|
| `NTS 2026 Q1/Q2/Q3` (New trailers) | col **L** | col **Y** | col **E** | col **C** |
| `USED EQUIPMENT 2026` | col **J** | col **W** | col **C** | col **A** |

**Channel** (from First-Touch value):
- `Paid | Search | Google` / `…| Microsoft` → **Paid Search**
- `Paid | Social | Meta` / `…| TikTok` / `…| LinkedIn` → **Paid Social**
- `TruckPaper` → **Truck Paper**

**Dashboard Raw Data target column** (channel × type):
| | New trailer | Used trailer |
|---|---|---|
| Paid Search | **N** | **Q** |
| Paid Social | **O** | **R** |
| Truck Paper | **P** | **S** |

(New-Customer columns **T / U / V** = the same, but only for first-time customers — see Step 4.)

**Row placement:** each sale goes on the Raw Data row matching its **Order Date**. Row = one calendar day (row 2 = 1/1/2026 … row 366 = 12/31/2026). Multiple sales on the same date/column are **summed**.

**Edge cases (handle these):**
- Order date is blank or malformed text (e.g. `6./30`) → fall back to the **Deposit Date**.
- Order date in a prior year (e.g. a Dec 2025 order closed in Jan) → book to **1/1/2026** (row 2).
- Order date with an obviously wrong year (typo, e.g. `2002-02-17`) → use the same month/day in **2026**.

**Do NOT touch:** columns A–M (spend/leads are entered separately) or T–V (see Step 4). K (Total Revenue) = `SUM(N:S)` and L (New Customer) = `SUM(T:V)` — both auto-recalculate.

## Steps (what to tell Claude)

> "Update the marketing dashboard from the latest 2026 Sales Performance sheet in my Downloads. Follow the SOP note in Reporting."

1. **Read** the fresh `2026 SALES PERFORMANCE.xlsx`; extract all paid-media sales per the rules above.
2. **Reconcile** against what's already in the dashboard's Raw Data N–S. Report any discrepancies before writing.
3. **Write** N–S. Normal cycle = **add only the new sales** since the last update date. (One-time full rebuild was done 2026-07-14.)
4. **New-customer check:** output the list of paid-media buyers not yet checked. Allie verifies each in HubSpot (first-time buyer vs repeat). For first-time buyers, their sale amount also goes in the matching **T/U/V** column, same row.
5. **Verify:** the N–S sum and the MER-by-Channel tab totals recalculate correctly.

## How Claude writes to the sheet
Google Drive tools are read-only for cell values, so writing is done via **Claude-in-Chrome browser automation**: it loads the values onto the clipboard (`pbcopy`), selects the range via the Name Box, and pastes. For a bulk rebuild it pastes the whole `N2:S366` block; for incremental updates it enters the few new cells.

## Run log
- **2026-07-14** — First setup. Full order-date **rebuild** of N–S (dashboard had been built from an older snapshot; June/July were under-entered). 181 paid deals placed, total $10,360,861.84. Fixed: Dick's Clearing ($67,428, missing) → 6/30; Alpine Excavation date typo → Feb; SLEJ (Dec-2025 order) → Jan 1.
  - **T–V (New Customer) deliberately NOT rebuilt — left as-is (Allie's call).** Because N–S deals moved to order-date rows, the existing T–V values are now slightly misaligned, so "New Customer MER" is temporarily inconsistent. We could not carry the old marks forward: the old T–V stored New-Customer Revenue as **per-row sums** (not per-customer) and the source snapshot had drifted, so only ~$2.3M of $6.5M could be matched back. **Recommended future fix:** determine first-time-vs-repeat authoritatively from **HubSpot** (prior closed-won deals per customer), then rebuild T–V by order date the same way N–S was done. Full paid roster for that check: [[2026 Paid Media Contacts — New-Customer Check]] (CSV in Downloads).

## ⚠️ Known limitation — New Customer columns (T–V)
T–V is **New-Customer Revenue by channel** (T=Search, U=Social, V=Truck Paper), filled only for a buyer's *first* purchase. It is a manual/HubSpot determination and **cannot be reverse-engineered from the dashboard** (stored as row sums). Whenever N–S rows are moved/rebuilt, T–V must be realigned separately from HubSpot — do not attempt to recover it from the old dashboard values.

## Related
- Sales rep HubSpot tracking: [[2026-03-30 HubSpot Quote Lists]]
- Paid Search media buyer: Merve · Paid Social: Yeddah
