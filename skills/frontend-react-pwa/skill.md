---
name: frontend-react-pwa
description: Build React, Vite, or Next.js Progressive Web Apps with TypeScript, Tailwind CSS, offline service workers, and web app manifests.
---

# Skill: Frontend React / Next.js / Vite + PWA

## Purpose
Build fast, accessible, offline-capable React web applications and Progressive Web Apps (PWAs) with TypeScript and Tailwind CSS.

## Architecture & Conventions
- **Framework:** Vite + React 18/19 (SPA/PWA) or Next.js App Router (SSR/SSG + PWA).
- **Language:** Strict TypeScript (`strict: true`); no `any` types on API payloads.
- **Styling:** Tailwind CSS with centralized design tokens from `skills/stitch-ui/skill.md`.
- **Directory Layout:**
  - `src/components/ui/` — Reusable primitives (`Button`, `Input`, `Card`, `Modal`)
  - `src/features/` — Domain modules (components, hooks, types)
  - `src/services/api.ts` — Typed HTTP client matching `docs/API_CONTRACT.md`
  - `src/pages/` or `src/app/` — Route entry points

## PWA Requirements
- **Web App Manifest (`public/manifest.webmanifest`):** Include `name`, `short_name`, `start_url`, `display: "standalone"`, `theme_color`, `background_color`, and `192x192` + `512x512` maskable icons.
- **Service Worker:** Use `vite-plugin-pwa` (Workbox) or Next.js PWA setup to precache app shell assets and use `NetworkFirst` for API calls.
- **Meta Tags:** Include `<meta name="theme-color">`, `<link rel="manifest">`, and Apple touch icon tags.

## Data Fetching & State
- Use TanStack Query (`@tanstack/react-query`) or native `fetch` wrappers with `AbortController` support.
- Support a `VITE_USE_MOCKS` / `NEXT_PUBLIC_USE_MOCKS` flag during parallel development, then switch to live `VITE_API_URL` / `NEXT_PUBLIC_API_URL` during integration.
- Handle `401` token refresh/redirect cleanly in one central interceptor.
