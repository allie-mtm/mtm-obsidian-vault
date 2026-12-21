---
type: reference
status: done
tags: [hubspot, permissions, users]
---

# HubSpot — User Activity Visibility Permissions

**Changed:** 2026-12-10, by Allie (via Claude)
**Where:** Settings → Users & Teams → user → Access → Edit permissions → CRM objects

## Issue
- [[03 - Resources/People/MTM Capital/Christine Miller|Christine Miller]] could see the sales reps' logged emails; Lexie Mendoza and [[03 - Resources/People/MTM Capital/Patricia Field|Patricia Field]] could not.
- Cause was **per-user permission scope, not the seat**: Lexie and Patricia had "Their ___" (own records only) instead of "All ___".

## Before
| Activity | Christine (Core) | Patricia (Core) | Lexie (Sales Pro) |
|---|---|---|---|
| CRM emails | View/Edit/Delete All | View All | Their only |
| Calls | View All | Their only | Their only |
| Meetings | View All | Their only | Their only |
| Notes | View/Edit/Delete All | Their only | Their only |

## Change
- Patricia + Lexie: **View = All** for CRM emails, Calls, Meetings, Notes.
- Edit / Delete left at **None** (view only, unlike Christine).
- Verified via user roles after save: both now have `crm-emails-all-viewer`, `calls-all-viewer`, `meetings-all-viewer`, `crm-notes-all-viewer`.

## Notes
- New users default to "Their" scope on activities; check these four when onboarding anyone who needs to see rep activity.
- Changes apply after the user refreshes / logs back in.
