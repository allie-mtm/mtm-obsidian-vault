---
type: reference
status: active
created: 2026-12-18
last_confirmed: 2026-11-17
tags: [callrail, cherry-tree-kitchens, data-hygiene, reporting]
---

# Cherry Tree Kitchens (Sister Company, Shared CallRail)

**Purpose:** Explains why Cherry Tree Kitchens calls show up in MTM Trailers CallRail data, and the rule for handling them.

## Facts

- Cherry Tree Kitchens is a kitchen and bath remodeler.
- It is owned by the same board that owns MTM.
- Its calls live in the same CallRail account as MTM's.
- About 200 of the 2025-04 to 2026-10 recordings greet "Thank you for calling Cherry Tree Kitchens."

| Piece | Value |
|---|---|
| CallRail account | `chicago-martech` |

## Rule (Allie, 2026-11-17)

- "ignore all cherry tree kitchen phone calls."
- Exclude Cherry Tree Kitchens calls from MTM Trailers transcripts, factbase, reporting and any CallRail-based analysis.
- Filter by tracking number or company when available.
- Use the greeting text as the fallback filter.
