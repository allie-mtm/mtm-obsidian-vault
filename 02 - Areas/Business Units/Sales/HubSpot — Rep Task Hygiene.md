---
type: reference
status: active
tags: [hubspot, sales, tasks, accountability]
created: 2026-12-03
updated: 2026-12-03
---

# HubSpot — Rep Task Hygiene

## 2026-12-03 callout: Bryan + Bob
- Open tasks as of 12/3: **Bryan Byers 109 (108 overdue)**, **Bob Nason 77 (46 overdue)**.
- Individual emails drafted from Allie, CC Brian Anderson, with each rep's HubSpot screenshot inline. Deadline: **Monday sales meeting 12/7**.
- Instructions given: complete what's done, delete what's dead, reschedule what's live with a real due date. Target = zero overdue.
- Policy stated: Allie will **no longer close reps' tasks for them**. Keeping HubSpot current is the rep's responsibility; use the **weekly Friday "update HubSpot" calendar block**.
- Screenshots: `~/Desktop/Reports & Lists/Sales Task Callouts 12-03/`

## Reference
- Task list link (opens to the logged-in user's own tasks; default "All tasks" view = Assigned to: Me): https://app.hubspot.com/tasks/44009009/view/all
- Owner IDs: Bryan Byers 680001716, Bob Nason 75813536.
- Recount: `query_crm_data` → `SELECT hubspot_owner_id, COUNT(*) FROM TASK WHERE hs_task_status != 'COMPLETED' AND hubspot_owner_id IN (...) GROUP BY hubspot_owner_id` (add `hs_timestamp < 'YYYY-MM-DD'` for overdue).
