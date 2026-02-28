# Tasks: CM1040 — History of the Internet in Egypt (1998–Present)

**Input**: Design documents from `/specs/001-egypt-internet-history/`
**Prerequisites**: plan.md (required), spec.md (required for user stories), research.md, data-model.md, contracts/

**Tests**: No automated tests requested. Testing is manual via W3C Validator, Google Lighthouse, and WAVE (Stage 4 deliverable).

**Organization**: Tasks are grouped by user story to enable independent implementation and testing. User Stories 3, 3b, and 3c share priority P3 and are grouped in a single phase.

## Format: `[ID] [P?] [Story] Description`

- **[P]**: Can run in parallel (different files, no dependencies)
- **[Story]**: Which user story this task belongs to (e.g., US1, US2, US3)
- Include exact file paths in descriptions

## Path Conventions

- **Project type**: Static website at repository root (no `src/` directory)
- HTML pages at root: `index.html`, `era1.html`, `era2.html`, `era3.html`, `about.html`
- Styles: `css/style.css`
- Scripts: `js/app.js`, `js/validator.js`
- Data: `data/data.json`
- Images: `images/events/`, `images/wireframes/`, `images/hero/`
- Academic docs: `docs/`

---

## Phase 1: Setup (Shared Infrastructure)

**Purpose**: Create the project directory structure per plan.md

- [x] T001 Create project directory structure — create folders: `css/`, `js/`, `data/`, `images/events/`, `images/wireframes/`, `images/hero/`, `docs/` at the repository root, plus add a `.gitkeep` in each empty image subdirectory, and create a placeholder image at `images/placeholder.png` (a simple grey rectangle with "Image not available" text, used as the fallback for broken event images via `onerror` handler)

---

## Phase 2: Foundational (Blocking Prerequisites)

**Purpose**: Core data, validation, and stylesheet that ALL user stories depend on

**⚠️ CRITICAL**: No user story work can begin until this phase is complete

- [x] T002 [P] Create data/data.json — populate the complete dataset with `meta` object (title, author "Emad Attia", lastUpdated, version "1.0.0"), 3 eras (`dialup`, `broadband`, `mobile-digital`) with all 20 events from research.md §1, each event with all 9 required fields (id, dateRange, title, description, imageUrl, imageAlt, imageCredit, sourceUrl, sourceLabel) per data-model.md and contracts/data-schema.json
- [x] T003 [P] Create js/validator.js — implement `validateEraData(era)` checking required fields (id, label, dateRange, summary, events) with type and presence validation, implement `validateEventData(event)` checking all 9 required fields with type validation (imageUrl must start with `images/`, sourceUrl must start with `http`), each function returns `{valid: boolean, errors: string[]}` per contracts/README.md validation interface. Include JSDoc comments on every exported function and inline explanatory comments on validation logic per Constitution Principle IV ("heavily commented code")
- [x] T004 [P] Create css/style.css — CSS custom properties for Egyptian palette (`--color-red: #C8102E`, `--color-white: #FFFFFF`, `--color-black: #000000`, `--color-gold: #C09F5F`), box-sizing border-box reset, Google Fonts Cairo import via `@import` fallback + `<link>` in HTML, typography scale (h1 2.5rem/700, h2 2rem/700, h3 1.5rem/600, h4 1.25rem/600, body 1rem/400 line-height 1.6), `html { scroll-behavior: smooth }`, sticky nav bar styles (fixed top, dark background, white text, z-index), hamburger menu toggle styles (hidden on desktop, visible ≤768px), 3-column footer layout (nav links | project blurb + UoL/CM1040 | Sources & Credits link), responsive breakpoints (mobile ≤767px, tablet 768–1023px, desktop ≥1024px), animation utility classes (`.hidden { opacity: 0; transform: translateY(20px) }`, `.visible { opacity: 1; transform: translateY(0); transition: opacity 0.6s, transform 0.6s }`), hover lift effect for cards (`.card:hover { transform: translateY(-4px); box-shadow: ... }`), `@media (prefers-reduced-motion: reduce)` disabling all animations, warning banner styles (amber background, black text, warning icon, dismiss button), error banner styles (red background, white text, error icon, dismiss button), `<noscript>` banner styles

**Checkpoint**: Foundation ready — all pages can now link to style.css, load validator.js, and fetch data.json

---

## Phase 3: User Story 1 — Browse the Complete Egyptian Internet Timeline (Priority: P1) 🎯 MVP

**Goal**: Deliver the home page with hero section and vertical timeline rendered dynamically from `data.json`

**Independent Test**: Open `index.html` via VS Code Live Server → hero section appears with title, CTA buttons, animated flag backdrop, stats card, benefit badges → timeline section shows 3 era cards rendered from `data.json` with dates, titles, summaries, images, and "Read more" links → nav links work → responsive layout stacks on mobile (≤768px) → browser console shows no errors

### Implementation for User Story 1

- [x] T005 [US1] Create index.html — doctype, `<head>` with meta charset/viewport/description/author "Emad Attia", `<title>` "History of the Internet in Egypt", Google Fonts preconnect + `<link>` for Cairo (weights 400, 600, 700, display=swap), `<link>` to css/style.css; `<body>` with: `<header>` containing sticky `<nav>` (site logo/title + `<ul>` with 5 page links: Home, Dial-Up Era, Broadband Era, Mobile & Digital, About + `<button>` hamburger with aria-label and aria-expanded), `<main>` with `<section id="hero">` container and `<section id="timeline">` container, `<footer>` with 3 columns (nav links | project description + "CM1040 Web Development — University of London" | "Sources & Credits" link to about.html + "© 2026 Emad Attia"), `<noscript>` banner "JavaScript is required to view dynamic content", `<script src="js/validator.js">`, `<script src="js/app.js">`
- [x] T006 [US1] Implement core data pipeline in js/app.js — `DOMContentLoaded` event listener, `async function fetchData()` using `fetch('data/data.json')` with `response.ok` check, `response.json()` parsing in try/catch, loop through `data.eras` calling `validateEraData(era)` and nested `validateEventData(event)`, console.warn for validation errors, catch block rendering a basic error message into `<main>` when fetch/parse fails, call page-specific render function based on `window.location.pathname` detection (index → renderHomePage, era1 → renderEraPage('dialup'), era2 → renderEraPage('broadband'), era3 → renderEraPage('mobile-digital')). Include JSDoc comments on every function and inline explanatory comments per Constitution Principle IV
- [x] T007 [US1] Add home page rendering in js/app.js — `function renderEraCard(era)` returning HTML string via ES6 template literal (`<article class="timeline-card">` with `<time>`, `<h3>`, `<p>` summary, `<img>` with alt/onerror, `<a>` "Read more" linking to era page), `function renderTimeline(eras)` inserting alternating left/right cards into `#timeline` container with era marker dots along central vertical line, `function renderHero()` populating `#hero` with static content (title "The Internet in Egypt: 1998–Present", CTA buttons "Explore Timeline" + "About This Project →", floating stats card with key figure, benefit badges row: "28+ Years", "15+ Milestones", "3 Eras", "Fully Sourced")
- [x] T008 [US1] Implement navigation logic in js/app.js — scroll event listener adding `.scrolled` class to nav on scroll for background opacity change, hamburger button click handler toggling `.nav-open` class on nav menu with `aria-expanded` attribute toggle, close menu on link click (mobile), highlight active page link based on current pathname
- [x] T009 [US1] Implement Intersection Observer and image fallbacks in js/app.js — create `IntersectionObserver` with threshold 0.1 observing all `.timeline-card` and `.event-card` elements, callback adds `.visible` class (removing `.hidden`) on intersection, `function handleImageError(img)` setting `src` to `images/placeholder.png` (created in T001) and logging broken URL to console, attach onerror handler to all dynamically rendered `<img>` elements
- [x] T010 [US1] Add hero section CSS in css/style.css — full-width hero with min-height 80vh, Flexbox layout (text left 50%, visual right 50%), Egyptian flag CSS animation (3-stripe gradient: red/white/black with subtle pulse/wave keyframes), CTA button styles (primary red filled + secondary outlined, hover scale effect), floating stats card (absolute positioned, frosted glass background, gold border), benefit badges row (Flexbox, icon + label pairs), responsive hero (stacks vertically on mobile, reduced padding)
- [x] T011 [US1] Add timeline section CSS in css/style.css — vertical central line (`::before` pseudo-element on container, 3px solid gold), alternating card positioning (odd left, even right via Flexbox/Grid with 50% width offset), circular era marker dots on the central line (gold with red border), timeline card styles (background white, border-radius, box-shadow, padding, image max-width 100%), "Read more" link (red text, underline on hover), mobile timeline (single column, full-width cards, line on left edge)

**Checkpoint**: Home page is fully functional — hero renders, timeline shows 3 era cards from data.json, nav works, responsive layout adapts. User Story 1 is independently testable as MVP.

---

## Phase 4: User Story 2 — Explore the Dial-Up Era, 1998–2003 (Priority: P2)

**Goal**: Deliver `era1.html` showing all 6 Dial-Up era events rendered from `data.json` with the era page template engine

**Independent Test**: Open `era1.html` via VS Code Live Server → era header shows "The Dial-Up Era" with date range and summary → 6 event cards render chronologically with title, date, description, image, and source citation → "Back to Timeline" button navigates to index.html → responsive layout stacks on mobile

### Implementation for User Story 2

- [x] T012 [US2] Create era1.html — semantic HTML shell matching index.html head structure (same meta, fonts, CSS), shared `<nav>`, `<main>` with `<section class="era-header">` (contains `<h1>` "The Dial-Up Era", `<p class="era-date-range">` "1998–2003", `<p class="era-summary">` placeholder for JS-rendered summary) and `<section id="events-container">` for JS-rendered event cards, `<a href="index.html" class="back-link">` "← Back to Timeline", `<footer>` matching index.html, `<noscript>`, both script tags
- [x] T013 [US2] Add era page rendering in js/app.js — `function renderEventCard(event)` returning HTML string via template literal (`<article class="event-card hidden">` with `<figure>` containing `<img>` with src/alt/onerror + `<figcaption>` imageCredit, `<div class="event-text">` with `<time>` dateRange, `<h3>` title, `<p>` description (or fallback "Description unavailable — see source link." if missing), `<a>` source citation linking to sourceUrl with sourceLabel text), `function renderEraPage(eraId)` finding era by `data.eras.find(e => e.id === eraId)`, updating `.era-header` with era label/dateRange/summary, rendering all nested events into `#events-container`, showing "No events found for this era" if events array is empty
- [x] T014 [US2] Add era page CSS in css/style.css — era header section (centered text, large h1, muted date range, summary paragraph, bottom border), event card styles (horizontal layout: image 40% left + text 60% right via Flexbox, gap 2rem, padding, border-bottom separator), figure/img styles (border-radius, object-fit cover, max-height 300px), figcaption (small italic text, muted colour), source citation link (red text with hover underline, preceded by 📄 icon or "Source:" label), "Back to Timeline" button (fixed bottom or in-flow, red background, white text, hover effect), mobile event cards (stack vertically: image full-width on top, text below)

**Checkpoint**: Era page template engine is complete. era1.html renders all 6 Dial-Up events. The same renderEraPage() and renderEventCard() functions will power era2 and era3.

---

## Phase 5: User Stories 3, 3b, 3c — Broadband Era, Mobile & Digital Era, About Page (Priority: P3)

**Goal**: Deliver the remaining 3 content pages — era2.html (Broadband), era3.html (Mobile & Digital Egypt), about.html (bibliography & credits)

**Independent Tests**:

- US3: Open `era2.html` → 7 Broadband-era events render with "Back to Timeline" link
- US3b: Open `era3.html` → 7 Mobile & Digital era events render with ARIA landmarks, WCAG AA compliance
- US3c: Open `about.html` → project overview, design notes (Cairo font + palette rationale), media bibliography, reference list visible

### Implementation for User Stories 3, 3b, 3c

- [x] T015 [P] [US3] Create era2.html — semantic HTML shell matching era1.html structure, `<h1>` "The Broadband Era", date range "2004–2011", events container, "Back to Timeline" link, shared nav and footer, noscript, script tags
- [x] T016 [P] [US3b] Create era3.html — semantic HTML shell matching era1.html structure, `<h1>` "Mobile Web & Digital Egypt", date range "2012–Present", events container, "Back to Timeline" link, shared nav and footer, noscript, script tags, ensure all ARIA landmarks (`role="navigation"`, `role="main"`, `aria-label` on nav), logical heading hierarchy for WCAG AA
- [x] T017 [P] [US3c] Create about.html — semantic HTML shell with shared nav, `<main>` containing: `<section>` project overview (paragraph: "This website was created by Emad Attia for CM1040 Web Development, University of London. It documents the history of the internet in Egypt from 1998 to the present day."), `<section>` design notes (paragraph explaining Cairo font choice for cultural consistency + Egyptian flag colour palette rationale with hex values), `<section>` media bibliography (`<table>` with columns: Image, Source, Licence — to be populated with actual image credits), `<section>` references (full alphabetical reference list from research.md §5 Source Registry in Harvard format), shared footer, no dynamic data.json rendering required (purely static HTML content)

**Checkpoint**: All 5 website pages are complete. Each era page renders its events independently from data.json. The About page provides full academic citations and project context.

---

## Phase 6: User Story 4 — Academic Deliverables (Priority: P4)

**Goal**: Create all 4 academic document templates required for the 5-stage coursework submission

**Independent Test**: Verify all files exist and are non-empty: `docs/research_log.md`, `docs/wireframes.md`, `docs/testing_report.md`, `docs/coursework_report.md`. Each contains the sections mandated by the coursework brief.

### Implementation for User Story 4

- [ ] T018 [P] [US4] Create docs/research_log.md — Stage 1 deliverable with sections: Project Overview (background & objectives), Milestone Timeline (table mapping 5 coursework stages to dated milestones and deliverables), Historical Research (structured entries for 18+ Egyptian internet milestones with Harvard citations, organised by era), Media Bibliography (table: image filename, original source, author/organisation, year, licence type), all sourced from specs/001-egypt-internet-history/research.md
- [ ] T019 [P] [US4] Create docs/wireframes.md — Stage 2 deliverable with sections: 10 wireframe entries (index desktop, index mobile, era1 desktop, era1 mobile, era2 desktop, era2 mobile, era3 desktop, era3 mobile, about desktop, about mobile), each entry contains: page name, viewport size, detailed AI prompt describing exact layout (navbar, hero/header, sections, cards, footer, colours, fonts, responsive behaviour), placeholder `![wireframe](../images/wireframes/PAGE_VIEWPORT.png)` image embed, Feedback & Iteration section (Reviewer 1: Father — feedback + changes made, Reviewer 2: Mother — feedback + changes made)
- [ ] T020 [P] [US4] Create docs/testing_report.md — Stage 4 deliverable with sections: Introduction, Tool 1: W3C Markup Validator (Before errors with evidence, fixes applied, After validation with evidence), Tool 2: Google Lighthouse (Before scores for Performance/Accessibility/SEO, fixes applied, After scores), Tool 3: WAVE WebAIM (Before accessibility issues, fixes applied, After clean report), Summary of Fixes (table: issue, tool, page, fix applied, result)
- [ ] T021 [P] [US4] Create docs/coursework_report.md — Stage 5 deliverable (~1,500 words target ±10%) with sections: A. Background Research (Egyptian internet history research process, source evaluation), B. Planning (project plan, timeline, technology choices), C. Development Process: Prototype Designs (wireframe approach, AI-generated prototypes, feedback integration), D. Development Process: Developing the Code (architecture decisions, template engine, JSON validation, responsive design), E. Testing: Code Validation Reports and Actions Taken (W3C, Lighthouse, WAVE results and fixes), F. Reflections on What You Learned (skills gained, challenges, improvements)

**Checkpoint**: All 4 academic deliverables exist as structured Markdown documents. Content sections are templated and ready to be populated with actual evidence during development.

---

## Phase 7: User Story 5 — JSON Data Validation Edge Cases (Priority: P5)

**Goal**: Harden the validator and error UI to gracefully handle all edge cases — missing fields, invalid JSON, unreachable file, empty eras, broken images

**Independent Test**: (1) Remove `title` from an event in data.json → reload page → amber warning banner with specific error message appears for that event, console logs `"Validation Error: Event at index N is missing required field 'title'"`. (2) Add trailing comma to data.json → reload → red error banner "Unable to load timeline data. Please check the data file." (3) Rename data.json → reload → "Timeline data is currently unavailable" fallback, zero console errors.

### Implementation for User Story 5

- [ ] T022 [US5] Enhance js/validator.js — improve `validateEventData(event)` to return field-specific error messages including event index/id (e.g., `"Event 'telecom-egypt-1998' is missing required field 'title'"` or `"Event at index 3 has invalid imageUrl — must start with 'images/'"`) , improve `validateEraData(era)` similarly, add `function validateDataPayload(data)` checking top-level `eras` array exists and is non-empty, add type checking beyond presence (string type for text fields, array type for events)
- [ ] T023 [US5] Enhance error handling UI in js/app.js — render styled amber warning banners (⚠ icon, specific message from validator, dismiss ✕ button with click handler removing banner) for each per-event validation failure while continuing to render valid events, render styled red error banner (❌ icon, descriptive message, dismiss button) as full-page fallback for JSON parse or HTTP errors, render "No events found for this era" message when era.events is empty array, render "Timeline data is currently unavailable" for unreachable data.json (HTTP 404 or network error), ensure zero unhandled JavaScript errors in console for all failure modes

**Checkpoint**: All 5 acceptance scenarios from User Story 5 in spec.md pass. The website degrades gracefully for any data corruption or unavailability.

---

## Phase 8: Polish & Cross-Cutting Concerns

**Purpose**: Accessibility hardening, consistency validation, and submission readiness

- [ ] T024 [P] Verify ARIA and accessibility across all 5 HTML pages — ensure every page has: `lang="en"` on `<html>`, single `<h1>`, logical heading hierarchy (h1→h2→h3→h4), `role="navigation"` and `aria-label` on `<nav>`, `role="main"` on `<main>`, `aria-expanded` on hamburger button, all `<img>` have descriptive `alt` text, all links have meaningful text (no "click here"), colour contrast meets WCAG AA (4.5:1 normal, 3:1 large), visible focus indicators on interactive elements via css/style.css
- [ ] T025 [P] Verify structural consistency across all 5 HTML pages — confirm matching `<nav>` with identical links, matching `<footer>` 3-column layout, matching `<meta>` tags (charset, viewport, author), matching Google Fonts `<link>`, matching script tags order (`validator.js` before `app.js`), matching `<noscript>` banner, and consistent `<title>` naming pattern per page
- [ ] T026 Run quickstart.md validation checklist — serve site via VS Code Live Server, verify: home page loads with hero + timeline from data.json, all 5 nav links work, era pages render filtered events, about page shows bibliography, responsive layout at 320px/768px/1024px/1920px, browser console shows zero errors, all images load (no broken placeholders). Run Google Lighthouse audit on all 5 pages and verify Performance ≥ 90, Accessibility ≥ 95 per plan.md performance goals
- [ ] T027 [US4] Package final submission as standard .zip archive containing the complete project directory per FR-028 — exclude `specs/`, `.specify/`, `.git/`, and other non-submission files; verify the archive extracts and serves correctly via VS Code Live Server with no additional setup
- [ ] T028 [US4] Export docs/coursework_report.md to PDF format for Coursera platform submission per FR-029

---

## Dependencies & Execution Order

### Phase Dependencies

- **Setup (Phase 1)**: No dependencies — start immediately
- **Foundational (Phase 2)**: Depends on Phase 1 — **BLOCKS all user stories**
- **US1 (Phase 3)**: Depends on Phase 2 — delivers MVP (home page)
- **US2 (Phase 4)**: Depends on Phase 3 (app.js core pipeline + template engine exists)
- **US3/3b/3c (Phase 5)**: Depends on Phase 4 (era page rendering in app.js exists)
- **US4 (Phase 6)**: Depends on Phase 2 only (docs are independent of website code)
- **US5 (Phase 7)**: Depends on Phase 3 (app.js and validator.js exist to be enhanced)
- **Polish (Phase 8)**: Depends on all desired user stories being complete

### User Story Dependencies

- **US1 (P1)**: Depends on Foundational only — no cross-story dependencies → **MVP target**
- **US2 (P2)**: Depends on US1 (adds renderEventCard + renderEraPage to app.js) — can start immediately after US1
- **US3/3b/3c (P3)**: Depends on US2 (reuses era page rendering from app.js) — era2, era3, about HTML can be created in parallel
- **US4 (P4)**: Independent of all other stories — can start after Foundational phase, run in parallel with US1–US3
- **US5 (P5)**: Depends on US1 (enhances validator.js and app.js) — can run in parallel with US2–US4

### Within Each User Story

- HTML page shell before JS rendering logic
- JS rendering before CSS styling (functional first, visual second)
- Core implementation before integration
- Story complete before moving to next priority

### Parallel Opportunities

- **Phase 2**: T002, T003, T004 are on different files → all 3 run in parallel
- **Phase 3**: T005 (HTML) first, then T006–T009 (JS) sequentially on same file, T010–T011 (CSS) can parallel with JS tasks
- **Phase 4**: T012 (HTML) parallel with T014 (CSS), T013 (JS) after T006
- **Phase 5**: T015, T016, T017 are all on different HTML files → all 3 run in parallel
- **Phase 6**: T018, T019, T020, T021 are all on different doc files → all 4 run in parallel
- **Phase 6 can run in parallel with Phases 3–5** (docs are independent of code)
- **Phase 8**: T024, T025 can run in parallel (read-only verification)

---

## Parallel Example: Phase 2 (Foundational)

```
# All three foundational files can be created simultaneously:
Task T002: "Create data/data.json with all 20 events"          → data/data.json
Task T003: "Create js/validator.js with validation functions"    → js/validator.js
Task T004: "Create css/style.css with full base stylesheet"      → css/style.css
```

## Parallel Example: Phase 5 (P3 User Stories)

```
# All three P3 pages can be created simultaneously:
Task T015: "Create era2.html for Broadband Era"                 → era2.html
Task T016: "Create era3.html for Mobile & Digital Egypt"        → era3.html
Task T017: "Create about.html for bibliography & credits"       → about.html
```

## Parallel Example: Phase 6 (Academic Deliverables)

```
# All four academic documents can be created simultaneously:
Task T018: "Create research_log.md"                             → docs/research_log.md
Task T019: "Create wireframes.md"                               → docs/wireframes.md
Task T020: "Create testing_report.md"                           → docs/testing_report.md
Task T021: "Create coursework_report.md"                        → docs/coursework_report.md
```

---

## Implementation Strategy

### MVP First (User Story 1 Only)

1. Complete Phase 1: Setup (T001)
2. Complete Phase 2: Foundational — T002, T003, T004 in parallel
3. Complete Phase 3: User Story 1 — T005 → T006 → T007 → T008 → T009 (JS sequential), T010 + T011 (CSS)
4. **STOP and VALIDATE**: Open `index.html` via Live Server — hero + timeline render from data.json
5. Home page is live and demonstrable as MVP

### Incremental Delivery

1. **Setup + Foundational** → Directory structure + data.json + validator + stylesheet ready
2. **Add US1 (Home Page)** → Test independently → MVP deployed ✅
3. **Add US2 (Dial-Up Era)** → Test era1.html independently → Era template engine proven ✅
4. **Add US3/3b/3c (Remaining Pages)** → Test each independently → All 5 pages live ✅
5. **Add US4 (Academic Docs)** → All submission deliverables templated ✅
6. **Add US5 (Validation Edge Cases)** → Robust error handling verified ✅
7. **Polish** → Accessibility, consistency, quickstart validation → Submission-ready ✅

Each story adds value without breaking previous stories.

### Academic Deliverables Parallel Track

US4 (Phase 6) is independent of website code. Academic documents can be created alongside Phases 3–5:

```
Code Track:    Phase 1 → Phase 2 → Phase 3 (US1) → Phase 4 (US2) → Phase 5 (US3/3b/3c)
                                    ↕                ↕                ↕
Doc Track:                         Phase 6 (US4) ────────────────────→
```

---

## Notes

- [P] tasks = different files, no dependencies on incomplete tasks
- [Story] label maps task to specific user story for traceability
- Each user story should be independently completable and testable
- Commit after each task or logical group
- Stop at any checkpoint to validate story independently
- This is a vanilla HTML/CSS/JS project — no build step, no npm, no frameworks
- All content is academically sourced — no placeholder or fabricated data
- The `data/data.json` file is the single source of truth for all historical content
- `js/app.js` is the only JS file that touches the DOM — `js/validator.js` is pure logic
- All 5 HTML pages share the same nav, footer, and script structure
