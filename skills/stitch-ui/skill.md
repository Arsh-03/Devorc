---
name: stitch-ui
description: Query Google Stitch MCP for screen designs, extract layout/tokens/typography, and translate them into Tailwind React or React Native components.
---

# Skill: Google Stitch UI Design Extraction (`stitch-ui`)

## Purpose
Use the **Google Stitch MCP** server (`stitch`) to fetch approved screen designs, extract layout structure, color tokens, and typography, and translate them into clean, responsive Tailwind CSS (React/Next.js) or React Native StyleSheet/NativeWind components.

## Workflow

### 1. Query Stitch MCP
1. List available Stitch projects or locate the `projectId` / `screenId` specified in `docs/UI_SPEC.md` (or ask the user if none is provided).
2. Fetch the screen metadata, design HTML/code export, and visual preview/screenshot via Stitch MCP tools.
3. Inspect all screens in the user flow (e.g., Auth, Dashboard, Detail, Settings) so shared components (Header, Sidebar, Cards, Buttons) are extracted once rather than duplicated.

### 2. Extract Design Tokens
Before writing component JSX/TSX, map Stitch's visual output into centralized tokens:
- **Colors:** Primary, secondary, surface, background, muted text, border, success/warning/error states.
  - Web: Define CSS variables in `src/index.css` / `globals.css` and map them in `tailwind.config.*`.
  - Mobile: Define `theme/tokens.ts` (colors, spacing, radii, fontSizes).
- **Typography:** Font family, scale (`h1`–`h4`, `body`, `caption`), line heights, and font weights.
- **Spacing & Radii:** Consistent padding/gap scale (`4px` / `8px` grid) and border-radius tokens.

### 3. Translate to Clean Components
- **Decompose** monolithic Stitch HTML into reusable, typed components (`Button`, `Card`, `Navbar`, `DataTable`, `Modal`).
- **Responsive by default:** Convert fixed pixel widths into fluid grids/flexboxes (`grid-cols-1 md:grid-cols-2 lg:grid-cols-3`, `max-w-7xl mx-auto`).
- **Accessibility:** Preserve contrast ratios, add `aria-label`s to icon-only buttons, use semantic `<button>`, `<nav>`, `<main>`, `<header>`, and `<section>` tags on Web.
- **State Completeness:** Every data-driven screen must implement `loading` (skeleton), `empty`, and `error` states consistent with the Stitch design language.
- **Mock-First Wiring:** Connect UI components to a typed API service layer (`src/services/api.ts`) that reads `docs/API_CONTRACT.md` and supports mock data until the backend is live.
