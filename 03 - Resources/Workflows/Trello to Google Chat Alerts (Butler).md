---
type: automation
status: active
created: 2026-12-18
last_confirmed: 2026-11-09
tags: [trello, google-chat, butler, paid-media, alerts]
---

# Trello to Google Chat Alerts (Butler)

**Purpose:** The "MTM Marketing" Trello board posts alerts to Google Chat for Merve and Yeddah. Built 2026-11-09 with Trello Butler.

## Where everything lives

| Piece | Value |
|---|---|
| Trello board | MTM Marketing, trello.com/b/MbxZWz5V |
| Trello plan | FREE |
| Google Chat space | Marketing – Paid Media |
| Incoming webhook | "Trello Alerts" (separate from "MTM Performance Alerts") |
| Method | Butler "post to url" HTTP action (available on the free plan) |
| Payload | JSON `{"text": ...}` |
| Butler automation account time zone | UTC (banner offers America/Chicago). Left unchanged pending Allie's OK. |

## People

| Person | Trello username | Chat mention ID |
|---|---|---|
| Merve | merveerdir1 | users/115919766307485929233 |
| Yeddah | yeddah1 | users/111628320435526988386 |

- The Chat mention IDs are also in the Paid Media Tracker Build Debrief.

## Rules

| Rule | Butler type | Covers | Status (2026-11-09) |
|---|---|---|---|
| Assigned to card | Rules | Merve and Yeddah | Live |
| Due today | Due date: "moment card assigned to member @x is due" | Merve and Yeddah | Live |
| Overdue | Due date | Merve and Yeddah | PAUSED by Allie |

### Overdue rules (paused 2026-11-09)

- The Butler builder froze twice.
- The "+" would not accept "1 days after" together with the "with an overdue due date" filter. The combination may be invalid.
- Allie has manual steps: copy the Due-today rule, change it to 1 days after, and set the payload to "🚨 Overdue … was due yesterday".
- Stays paused unless Allie asks to resume.

## Testing

- As of 2026-11-09, no test alert had been sent.

## Butler UI quirks

- Dropdowns need a second click.
- Wait for a copied-rule draft to fully load before typing. Otherwise keystrokes hit board shortcuts or search.
