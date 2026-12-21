---
type: reference
status: planned
created: 2026-12-18
last_confirmed: 2026-11-24
tags: [github, apps, automations, version-control, plan]
---

# GitHub Setup Plan

**Purpose:** Plan for a company-owned GitHub organization that holds MTM Trailers app and automation code.

**Status (2026-11-24):** Approved by Daniel. The organization is not created yet.

## Starting point (2026-11-24)

- None of the live apps or automations are in git.
- That covers: Quote Builder, Warranty Center, MTM Marketing Request Desk, Uptime Club, Paid Media Tracker, spec sheets, copy-sync, fb-comments, Granola scripts.
- Their only history is versioned zips on the Desktop.
- `~/mtm-ai-dept` has local git and no remote.
- `gh` is not installed.

## Accounts

| Piece | Value |
|---|---|
| Allie's GitHub account | `allie-mtm` |
| Org membership | Not in any org yet |
| Already holds | The private vault backup repo |
| Company GitHub org | None exists (Daniel confirmed verbally 2026-11-24) |
| Daniel's account | His own personal account |

- The vault backup repo could move into the org later. Allie's call.

## Plan

- A free, company-owned GitHub organization.
- A general MTM name, not a marketing-only one, so Nick, MJ and others can join with their own accounts.
- All repos private.
- One repo per project.
- Start with the 5 live Cloudflare apps.
- At least 2 owners.
- 2FA required.

### Keep out of git before the first push

- Data dumps (data.sql, backfills).
- Transcripts.
- CSVs.
- Secrets.
- node_modules.

## Next steps (as of 2026-11-24)

1. Allie creates the org (free plan, owned by MTM).
2. Daniel is invited as a co-owner.
3. Local prep and push of the 5 live apps.

- Daniel approved Allie creating the org on 2026-11-24.
- The Gmail draft to Daniel is no longer needed.
- Cloudflare deploys stay Allie's job.
