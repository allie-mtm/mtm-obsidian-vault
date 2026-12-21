---
type: reference
created: 2026-07-23
tags: [meta, devices, setup]
---

# Device Setup & Installs Log

**Purpose:** A running inventory of everything we *deliberately downloaded or installed*
to Allie's machines while setting up Claude Code, the automations, and the
supporting workflows. Excludes macOS built-ins (e.g. the system `/usr/bin/python3`).

**Why keep this:** so a machine can be rebuilt, audited, or migrated without
guesswork — and so the two MacBooks don't drift out of sync silently. Pairs with
the automation docs in [[README|_Meta/Automations]] and the setup history in
`_Meta/System & Command Log.md`.

> Allie has **two MacBooks**, with a lean rather than a hard split:
> - **M4 MacBook — her primary laptop** for everything (daily driver). Claude Code
>   runs here too, just lighter — plus one scheduled Granola sync job.
> - **M5 MacBook Pro (this machine) — the main Claude Code / automation box:** the
>   heavy Claude Code use and most of the automations + dev installs live here, to
>   keep the M4 free for day-to-day work.
>
> So Claude Code is on **both**; the difference is *how much* runs where. And
> something installed on one is *not* automatically on the other.

---

## 💻 M5 MacBook Pro — main Claude Code / automation machine 

- **Model:** Mac17,8 · Apple M5 Pro · macOS 26.5.2 (25F84)
- **User:** `mtm-allie`
- **Last inventoried:** 2026-07-23 (verified live, not from memory)
- **No Homebrew** on this device — everything below was installed via native
  installer, direct download, or `pip install --user` / per-project venv.

### Command-line tools

| Tool | Version | Location | Installed | Why |
|---|---|---|---|---|
| **Claude Code CLI** | 2.1.218 | `~/.local/bin/claude` → `~/.local/share/claude/versions/` | (auto-updates) | The whole reason we're here |
| **Node.js + npm** | v24.18.0 | `~/.local/node-v24.18.0-darwin-arm64/` | 2026-06-23 | Manual tarball (not brew/nvm). Runtime for Node tooling |
| **cloudflared** | 2026.6.1 | `~/.local/bin/cloudflared` | 2026-06-18 | Cloudflare Tunnel client — quick-tunnel testing for the Uptime Club app |

### Python — user-level packages (`pip install --user`, system Python 3.9.6)

Installed for the **Drive PDF branding** + **image editing** workflows. Headline
packages (dependencies pulled in automatically not all listed):

| Package | Version | Used for |
|---|---|---|
| **PyMuPDF** (`fitz`) | 1.26.5 | Editing Drive PDFs — replace_image / redact |
| pdfplumber / pdfminer.six / pypdf / pypdfium2 | latest | PDF parsing & extraction |
| **rembg** (+ onnxruntime, PyMatting) | 2.0.61 | Background removal on images |
| opencv-python-headless / scikit-image / Pillow | latest | Image processing |
| numpy / scipy / pandas / openpyxl | latest | Data + spreadsheet handling |
| pgeocode | 0.4.1 | Postal / geo lookups |

*(~50 user packages total incl. transitive deps — regenerate with
`/usr/bin/python3 -m pip list --user`.)*

### Python — per-project virtualenvs (isolated, not global)

| Project | venv | Third-party deps |
|---|---|---|
| `~/mtm-copy-sync` | `venv/` | `gspread`, `google-auth` (+ oauth/crypto deps) — Sheets → vault copy sync |
| `~/mtm-granola-verify` | `venv/` | **None** — stdlib + the `claude` CLI only |
| `~/mtm-healthcheck` | — | Stdlib only (no venv) — deliberately dependency-free watchdog |
| `~/mtm-granola-scrub` / `~/mtm-granola-filer` | — | Stdlib only (no venv) |

---

## 💻 M4 MacBook Pro — Allie's primary laptop

Her daily driver for everything.

- **Model:** Mac16,7 · Apple M4 Pro · macOS 26.5.2 (25F84)
- **Computer name:** Alexandra's MacBook Pro
- **User:** `allie-mtm`
- **Last inventoried:** 2026-07-23 (verified live on-device, not from memory)
- **No Homebrew** on this device either — no `/opt/homebrew`, no `brew` on PATH.
  Everything below came from a native `.pkg` installer or direct download.

> **Note:** Claude Code runs on **both** machines. Allie generally works on the
> M5 more to keep this MacBook free for day-to-day marketing work — but Claude
> Code is fully installed here too, and the scheduled Granola sync launchd job
> (`com.allie.granola-inbox-sync`) fires `claude` on this M4 twice a day (see
> below). 

### Command-line tools

| Tool | Version | Location | Installed | Why |
|---|---|---|---|---|
| **Claude Code CLI** | 2.1.218 | `~/.local/bin/claude` → `~/.local/share/claude/versions/` | (auto-updates) | Interactive use + runs the scheduled Granola Inbox sync |
| **Node.js + npm** | v24.18.0 / npm 11.16.0 | `/usr/local/bin/node` | 2026-06-23 | **Official Node.js `.pkg` installer** (`org.nodejs.node.pkg`) — *differs from the M5, which used a manual tarball.* `corepack@0.35.0` is the only extra global |
| **git** | 2.50.1 (Apple Git-155) | `/usr/bin/git` | (Xcode Command Line Tools) | System-provided via CLT; listed for completeness |

*Not present here (unlike the M5): `cloudflared`, `gh`, `docker`.*

### Python

Two Pythons, both light on packages — no heavy PDF/image stack like the M5 has.

| Python | Version | Source | Third-party packages |
|---|---|---|---|
| System | 3.9.6 | macOS built-in | **None** installed `--user` |
| python.org | 3.14.4 | Official installer (`org.python.Python.PythonFramework-3.14`) | `openpyxl` 3.1.5 (+ `et_xmlfile`) — spreadsheet handling only |

*No per-project virtualenvs and no `~/mtm-*` project directories on this machine — those live on the M5.*

### Automations (launchd)

| Job | Schedule | What it does |
|---|---|---|
| **`com.allie.granola-inbox-sync`** | Daily **8:00 AM + 4:00 PM** (`~/Library/LaunchAgents/com.allie.granola-inbox-sync.plist`) | Runs `~/.local/bin/granola-inbox-sync.sh`, which invokes `claude --print` against the vault to process new Granola Inbox notes into their department folders. *(The script's header comment says "5 PM" but the plist actually fires at 4 PM — comment is stale.)* |

> **Note:** the **Uptime Club tracker app is no longer a local install** — it's
> now **hosted online at a domain** (not on either MacBook). See the Hosted
> Services note below.

---

## ☁️ Hosted Services (not on any local device)

| Service | Where | Notes |
|---|---|---|
| **Uptime Club tracker app** | **https://mtmuptimeclub.com/admin** | Cloudflare Pages + D1, in **MJ's MTM Cloudflare account** (moved off Allie's personal account 2026-07-01). Root = logo splash; `/admin` is login-gated (`ADMIN_PASSWORD` secret). R2 photo uploads not yet enabled. Node+SQLite source stays the iterate-from copy — re-port changes into the worker. See [[uptime-club-tracker-app]]. |
| **cloudflared** (local) | `~/.local/bin/cloudflared` on the M5 Pro | Kept from the earlier quick-tunnel testing phase; the app no longer needs it now that it's on Pages. |

---

## Phone (iPhone) — for reference

Not this device, but part of the same setup:

| App | Why | Doc |
|---|---|---|
| **ntfy** (iOS) | Receives watchdog failure push alerts (subscribe to topic in `~/mtm-healthcheck/config.json`) | [[health-check]] |
| **Claude mobile app** | Remote Control + notifications, signed in as allie@mtmbuilt.com | [[Claude Code — Phone Access & Notifications]] |
