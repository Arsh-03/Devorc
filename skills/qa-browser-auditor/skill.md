---
name: qa-browser-auditor
description: Verify integrated Web/PWA apps end-to-end via Playwright/Browser MCP for console errors, network failures, responsiveness, and SEO.
---

# Skill: QA & Browser Auditor (`qa-browser-auditor`)

## Purpose
Verify the integrated application end-to-end using **Playwright / Browser MCP** (`playwright`) before reporting completion to the user.

## Verification Loop (Mandatory)

### 1. Functional & Route Audit
- Launch/navigate to the running frontend URL (e.g., `http://localhost:5173` or `http://localhost:3000`).
- Visit every primary route in `docs/UI_SPEC.md` and test critical user flows (auth, forms, CRUD actions, navigation, 404 handling).
- Capture and inspect **browser console logs** and **network requests**:
  - **Zero** uncaught JavaScript errors or React hydration mismatches.
  - **Zero** unexpected `4xx`/`5xx` API responses or CORS failures.

### 2. Responsive & Visual Check
- Test both **Desktop** (`1440×900`) and **Mobile** (`390×844`) viewports.
- Verify no horizontal overflow (`document.documentElement.scrollWidth <= window.innerWidth`), no clipped text, and readable contrast.

### 3. SEO & PWA Check (Web / PWA Only)
- Inspect the rendered DOM for:
  - Single `<h1>`, logical `<h2>`–`<h3>` hierarchy
  - `<title>`, `<meta name="description">`, `<link rel="canonical">`, Open Graph tags
  - Valid JSON-LD `<script type="application/ld+json">`
  - Accessible `/robots.txt`, `/sitemap.xml`, and `/manifest.webmanifest`
- Run Lighthouse (CLI or DevTools audit) if available and flag Performance, Accessibility, Best Practices, or SEO scores below `90`.

### 4. Fix-and-Retest Gate
If any check fails:
1. Document the exact error (route, console trace, or failing assertion).
2. Fix the root cause (or delegate back to Agent A/B).
3. Re-run the Playwright verification pass until all checks pass cleanly.
