# Skill catalog

Every skill this toolkit installs, grouped by job. Names are what Claude invokes.

## Project
- `tsa-site`: Project context for the Tetro Shachar Architects (טטרו שחר אדריכלים, TSA) website - a Hebrew RTL Astro site with GSAP and Lenis motion.

## Animation: GSAP (`gsap-skills` plugin, GreenSock)
- `gsap-core`: Official GSAP skill for the core API — gsap.to(), from(), fromTo(), easing, duration, stagger, defaults, gsap.matchMedia() (responsive, prefers-reduced-motion).
- `gsap-frameworks`: Official GSAP skill for Vue, Svelte, and other non-React frameworks — lifecycle, scoping selectors, cleanup on unmount.
- `gsap-performance`: Official GSAP skill for performance — prefer transforms, avoid layout thrashing, will-change, batching.
- `gsap-plugins`: Official GSAP skill for GSAP plugins — registration, ScrollToPlugin, ScrollSmoother, Flip, Draggable, Inertia, Observer, SplitText, ScrambleText, SVG and physics plugins, CustomEase, EasePack, CustomW
- `gsap-react`: Official GSAP skill for React — useGSAP hook, refs, gsap.context(), cleanup.
- `gsap-scrolltrigger`: Official GSAP skill for ScrollTrigger — scroll-linked animations, pinning, scrub, triggers.
- `gsap-timeline`: Official GSAP skill for timelines — gsap.timeline(), position parameter, nesting, playback.
- `gsap-utils`: Official GSAP skill for gsap.utils — clamp, mapRange, normalize, interpolate, random, snap, toArray, wrap, pipe.

## Animation & polish (`web-craft` plugin)
- `animate`: Build an animation from scratch, making the decisions in the order that determines whether it feels right — should it animate at all, what purpose, which tool, which properties, which curve and durati
- `animation-performance`: Keep web animations inside the frame budget — animate composite-only properties, keep motion off the main thread when the page is busy, and find the cause when an animation drops frames.
- `animation-vocabulary`: Reverse-lookup glossary that turns a vague description of a web animation or motion effect into its exact term ("the bouncy thing when a popover opens" → Pop in; "the iOS rubber-band scroll" → Rubber-
- `apple-design`: Apple's approach to interface design and fluid, physical motion, translated for the web.
- `break-ui`: Try to break a piece of UI by feeding it worst-case data — long names, unbreakable emails, one-letter names, missing fields, huge counts, zero items, long labels, non-Latin text, emoji, extreme number
- `choreograph`: Coordinate several elements that animate together — decide what moves, in what order, how much they overlap, and what stays still — so a group reads as one intentional motion instead of a pile of sepa
- `emil-design-eng`: Emil Kowalski's design-engineering philosophy for UI polish, component design, animation decisions, and the invisible details that make software feel great.
- `find-animation-opportunities`: Search a codebase or UI for places that don't animate but should, and reject everything that shouldn't.
- `gestures`: Build drag, swipe, and sheet interactions that track the finger 1:1 and stay interruptible.
- `improve-animations`: Survey a codebase's animation and motion code as a senior motion advisor, then produce a prioritized audit and self-contained implementation plans for other agents (or cheaper models) to execute.
- `learn-taste`: Turn a session's design corrections into rules, with their why, in DESIGN.md, a project skill, or a lint check.
- `mobile-native`: Make a web app feel native on a phone — the small CSS and meta-tag fixes that separate "a website in a browser" from something that feels installed.
- `pick-ui-library`: Pick the library for a frontend task from a curated list — primitives, toasts, drawers, command menus, OTP, numbers, charts, virtualization, drag and drop, state, styling.
- `prototype`: Build multiple genuinely different versions of a UI piece you describe, rendered behind a visual picker so you can flip through them live and promote the one that feels right.
- `remove-animations`: Find the animations an interface doesn't need and remove them — motion on keyboard actions, high-frequency surfaces, functional data, and decoration with no purpose — then clean up what they leave beh
- `review-animations`: Reviews animation and motion code against a high craft bar derived from Emil Kowalski's design engineering philosophy.
- `web-design-guidelines`: Review UI code for Web Interface Guidelines compliance.

## Design & review
- `frontend-design` (frontend-design plugin): distinctive, production-grade visual design that avoids template looks
- `design:design-critique`: structured feedback on usability, hierarchy and consistency
- `design:accessibility-review`: WCAG 2.1 AA audit
- `design:ux-copy`: microcopy, CTAs, error and empty states
- `design:design-system`: audit, document or extend the design system
- `design:design-handoff`: developer spec sheet from a design

## Testing, performance & SEO
- `playwright`: real-browser testing, screenshots, mobile viewports
- `chrome-devtools-mcp`: performance traces, layout shift and network analysis
- `searchfit-seo`: SEO audits, schema markup, keyword and content planning

## Figma
- `figma`: read and write Figma files; generate designs, design to code, motion to code

## claude.ai only (enable from the plugin directory)
- **Website Design** (UXKIN): `web-design-system`, `landing-page`, `web-review`
- **audit-suite**: `web-animation-design`, `make-interfaces-feel-better`, `emil-design-engineering`, `web-design-guidelines`, `audit-as-design-eng`, `audit-as-ux-eng`, `audit-as-a11y-eng`, `audit-as-perf-eng`, `full-audit`
