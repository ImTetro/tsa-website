---
name: tsa-site
description: Project context for the Tetro Shachar Architects (טטרו שחר אדריכלים, TSA) website - a Hebrew RTL Astro site with GSAP and Lenis motion. Use for any work on the TSA site - design, animation, new pages, projects, copy, SEO, accessibility or deploys.
---

# TSA website: project context

## The client
- **Tetro Shachar Architects (טטרו שחר אדריכלים בע״מ)**, an architecture and urban-planning firm in Netanya, founded 1978.
- Work types: residential towers, urban renewal (התחדשות עירונית / פינוי בינוי), commercial, offices, villas and synagogues.
- Public business details (already on the site): אוסישקין 40, נתניה · 09-8820022 · 09-8871126.

## Where things live
- Live preview: https://imtetro.github.io/tsa-website/ (GitHub Pages, base path `/tsa-website/`)
- Production domain (target): https://www.tsa.co.il
- Repo `ImTetro/tsa-website`:
  - `gh-pages` branch holds **built output only**, published by a deploy script. Never hand-edit it; the next deploy overwrites it.
  - `claude-toolkit` branch holds this toolkit.
- The **Astro source project is not in this repo**. Ask Ofek where it is before changing anything. Its `scripts/gen-redirects.mjs` builds `_redirects` from `OLD_URLS` in `src/site.ts` (old Wix URLs → new routes).

## Stack
- Astro (static), component islands seen in the build: `HeroBuild`, `ProjectsBrowser`, `Gallery`, `SketchCompare` (sketch-vs-render before/after slider), `ClientMarquee`, `ContactForm`.
- GSAP core + Flip, Lenis smooth scroll, a "curtain" page transition (uses `sessionStorage` key `tsa-curtain`, `window.__tsaReady` safety net that un-hides content after 3.5 s if scripts fail).
- Motion is gated: `html.motion` is only added when `prefers-reduced-motion` is not `reduce`. Keep that contract for every new animation.
- Self-hosted fonts via Fontsource.

## Design language (keep it)
- `<html lang="he" dir="rtl">`. Everything is RTL. Use logical CSS properties (`margin-inline-start`, `inset-inline-end`) and check that motion direction reads correctly in RTL (things "enter" from the right).
- Fonts: **Frank Ruhl Libre** (`--serif`, headings, 300/400/700) and **IBM Plex Sans Hebrew** (`--sans`, body, 300/400/600).
- Palette (CSS vars): `--ink #1E1E1E`, `--ink-deep #181818`, `--plaster #F4F4F4`, `--stone #E6E6E6`, `--line #C4C4C4`, `--concrete #6F6F6F`, `--muted #555555`, `--muted-on-ink #BDBDBD`, accent `--red #B90006` / `--red-soft #F0565A`.
- Easing `--ease: cubic-bezier(.2,.7,.2,1)`; page padding `--pad: clamp(16px,4vw,56px)`; header height 76px (mobile) / 96px.
- Mood: editorial and architectural: restrained, material names (plaster, stone, concrete), big imagery, a single red accent, numbered steps in serif red. Motion should feel like architecture: precise, weighty, unhurried. No bouncy or playful effects.

## Site map
Home · אודות `/about` · צוות `/team` · לקוחות `/clients` · פרויקטים `/projects` (towers, commercial, offices, villas, synagogues, each with project pages such as `/projects/towers/gad-machnes`) · התחדשות עירונית `/urban-renewal` · נגישות `/accessibility` · צור קשר `/contact` (supports `?subject=urban`).

## Rules for any change
1. Accessibility is a legal requirement in Israel (IS 5568, based on WCAG 2.0/2.1 AA). Keep the accessibility statement page current, keep contrast at AA (check text on `--red`), keyboard focus visible, and every animation disabled under reduced motion.
2. Hebrew text: never use letter-splitting animations that break Hebrew shaping or niqqud; split by words or lines.
3. Performance: animate only `transform`/`opacity`/`clip-path`; images as responsive WebP/AVIF; keep LCP image (hero) eager and preloaded.
4. Keep URLs stable; if a route changes, add it to `OLD_URLS` so a redirect is generated.
5. Copy is Hebrew. Don't invent project facts (sizes, years, clients); ask.
6. Verify in a real browser (Playwright / Chrome DevTools plugins) at mobile and desktop widths, in RTL, with reduced motion on and off, before saying a change is done.

## Which skills to reach for
- Direction and layout: `frontend-design`, `website-design:web-design-system`, `design:design-critique`
- Motion: `gsap-*` skills (core, timeline, scrolltrigger, plugins, performance), then `animate`, `choreograph`, `review-animations`, `animation-performance`, `find-animation-opportunities`
- Polish and review: `emil-design-eng`, `web-design-guidelines`, `break-ui`, `design:accessibility-review`, `website-design:web-review`
- SEO: `searchfit-seo`
