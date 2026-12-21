---
type: reference
status: resolved
tags: [website, gtm, simpletexting, popup, troubleshooting]
date: 2026-08-05
---

# SimpleTexting "Get Inventory Updates" Pop-up — Identified & Removed

**Date resolved:** 2026-08-05

## What it was
An SMS sign-up pop-up ("**Get Inventory Updates** / Sign up to receive text messages… SIGN UP FOR SMS UPDATES") that appeared **mainly on mobile, on trailer inventory pages** of mtmtrailers.com. It was a **leftover from MTM's old SimpleTexting account** (service was cancelled ~a year prior, but the on-site widget was never removed). Because the account was gone, the pop-up couldn't actually collect signups — it just still *displayed*.

## Why it was hard to find
- **Not** in HubSpot (whole portal has zero pop-ups/CTAs), **not** in WordPress/Cultivate theme, **not** a plugin, **not** CallRail.
- It loaded through **Google Tag Manager** via a tag that referenced an anonymous Google Cloud URL — nothing said "SimpleTexting," so every text search for "SimpleTexting" / "inventory updates" came up empty.
- It only rendered for **real mobile visitors** (built-in `isMobile` gating + real-visitor checks), so it never showed in automated/headless testing.

## Root cause
- **Container:** GTM `GTM-WV4SJ6R` (account: MTM Trailers → www.mtmtrailers.com)
- **Tag:** `AppSpot Script` — type Custom HTML — trigger **Trailer Inventory Pages** — last edited ~2 years ago
- **Tag contents:**
  ```html
  <script type="text/javascript" src="https://storage.googleapis.com/tools-dev-303013.appspot.com/release%2Fff00a0d46234b5bbbbf8b2b77b4ef200.js" async></script>
  ```
- That script is the compiled **SimpleTexting widget** (React bundle). It injects a `<simple-texting-widget>` element and hardcodes the pop-up copy + `isMobile` targeting. `appspot.com` = the Google Cloud bucket hosting it.

## Fix applied
- **Deleted** the `AppSpot Script` tag in GTM and **Submitted/Published** the container.
- Pop-up removed site-wide. (The `Trailer Inventory Pages` trigger was built for this tag — can be deleted too if unused.)

## If it ever comes back
Check GTM `GTM-WV4SJ6R` → Tags for any Custom HTML tag loading `storage.googleapis.com/tools-dev-303013…` and pause/delete it. The tag — not HubSpot or WordPress — is the only place this pop-up lives.
