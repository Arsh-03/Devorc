---
name: seo-technical-content
description: Enforce SSR/meta tags, canonical URLs, JSON-LD Schema.org, semantic H1-H3 hierarchy, sitemaps, and Core Web Vitals for Web/PWA projects.
---

# Skill: Technical SEO & Content Structure (`seo-technical-content`)

> **Applicability Rule:** Run this skill **ONLY** for Web / PWA / Next.js / Vite browser-rendered projects. **SKIP** for native React Native (iOS/Android) builds unless an Expo Web / web-rendered target is explicitly part of the project.

## Technical SEO Checklist

### 1. Rendering, Meta Tags & Canonical URLs
- **SSR / Pre-rendering:** Ensure public indexable routes render meaningful HTML on initial load (Next.js App Router metadata API or Vite SSR/pre-render).
- **Unique `<title>` & `<meta name="description">`:** Every route must have a unique title (50–60 chars) and compelling description (140–160 chars).
- **Canonical URLs:** Include `<link rel="canonical" href="https://..." />` on every page to prevent duplicate-content indexing.
- **Open Graph & Twitter Cards:** Include `og:title`, `og:description`, `og:type`, `og:url`, `og:image` (1200×630), and `twitter:card="summary_large_image"`.

### 2. Structured Data (JSON-LD `Schema.org`)
- Embed valid `<script type="application/ld+json">` blocks matching page type:
  - `WebSite` / `Organization` on the root layout
  - `Article`, `Product`, `SoftwareApplication`, `FAQPage`, or `BreadcrumbList` on detail pages
- Validate that JSON-LD parses cleanly with no missing required `@context` or `@type` fields.

### 3. Semantic HTML & Heading Hierarchy
- Use landmark elements: `<header>`, `<nav>`, `<main>`, `<article>`, `<section>`, `<footer>`.
- Enforce strict heading hierarchy: **exactly one `<h1>`** per page, followed by logical `<h2>` and `<h3>` nesting without skipping levels.
- Use `<a href="...">` for navigation and `<button>` for actions—never `<div onClick>` for links.

### 4. Crawlability, Media & Core Web Vitals
- Provide `/robots.txt` and `/sitemap.xml` (dynamically generated for dynamic routes).
- **Image Optimization:** Serve modern formats (`WebP`/`AVIF`), set explicit `width` and `height` (preventing CLS), use `loading="lazy"` below the fold, and write descriptive `alt` attributes.
- **Core Web Vitals Targets:**
  - **LCP** < 2.5s (preload hero image/font, minimize render-blocking JS/CSS)
  - **INP** < 200ms (avoid long main-thread tasks)
  - **CLS** < 0.1 (reserve space for images, ads, and async skeletons)
