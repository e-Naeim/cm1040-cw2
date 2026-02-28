# Feature Specification: CM1040 — History of the Internet in Egypt (1998–Present)

**Feature Branch**: `001-egypt-internet-history`  
**Created**: 2026-02-20  
**Status**: Draft  
**Input**: User description: "Master project specification for CM1040 Web Development coursework: a 3+ page dynamic website documenting the history of the internet in Egypt from 1998 to present, covering all 5 coursework stages worth 70% of the final mark."

---

## User Scenarios & Testing _(mandatory)_

### User Story 1 — Browse the Complete Egyptian Internet Timeline (Priority: P1)

A visitor (the coursework assessor or any curious reader) opens the website's home page and immediately sees a chronological overview of Egypt's internet history from 1998 to the present day. Each era is summarised with a title, date range, key statistic, and a thumbnail image. The visitor can click through to dedicated era pages for deeper exploration.

**Why this priority**: The home page is the entry point and the single most important page. It establishes the website's purpose, demonstrates dynamic JSON rendering, and satisfies the coursework requirement for at least three interconnected pages.

**Independent Test**: Load `index.html` in a browser served via VS Code Live Server; confirm that timeline cards are rendered dynamically from `data.json`, that each card displays a date, title, summary, and image, and that navigation links to the three era sub-pages (`era1.html`, `era2.html`, `era3.html`) work correctly.

**Acceptance Scenarios**:

1. **Given** the site is served locally, **When** a visitor opens `index.html`, **Then** a sticky navigation bar and a full-width hero section appear — the hero displays a large bold title ("The Internet in Egypt: 1998–Present") on the left with CTA buttons ("Explore Timeline" + "About This Project"), an animated Egyptian flag as a CSS backdrop on the right with a floating statistics card, and a row of titled benefit badges with icons at the bottom (e.g., "28+ Years", "15+ Milestones", "3 Eras", "Fully Sourced"). Below the hero, a vertical timeline of era cards (alternating left/right along a central line with era markers) is populated from `data.json`.
2. **Given** the home page is loaded, **When** JavaScript fetches `data.json`, **Then** the JSON validator confirms all required era fields via `validateEraData()` (`id`, `label`, `dateRange`, `summary`, `events`) and all required event fields via `validateEventData()` (`id`, `dateRange`, `title`, `description`, `imageUrl`, `imageAlt`, `imageCredit`, `sourceUrl`, `sourceLabel`) exist before rendering; if any field is missing, a user-friendly error message is displayed instead of a broken card.
3. **Given** the home page is displayed, **When** a visitor clicks a "Read more" link on an era card, **Then** the browser navigates to the corresponding era detail page (`era1.html`, `era2.html`, or `era3.html`).
4. **Given** any page is viewed, **When** the visitor resizes the browser window below 768 px, **Then** the layout re-flows to a single-column mobile-optimised design with a hamburger navigation menu.

---

### User Story 2 — Explore the Dial-Up Era (1998–2003) (Priority: P2)

A visitor navigates to the "Dial-Up" era page and reads a richly detailed, source-cited narrative of Egypt's earliest internet milestones — the corporatisation of Telecom Egypt (1998), the creation of MCIT (1999), the launch of the Free Internet Model (2002), and the early growth of internet cafés and ISPs. Events are rendered dynamically from the era-specific subset of `data.json`.

**Why this priority**: This page covers the foundational period and demonstrates the template engine approach for rendering filtered JSON data into HTML sections. It is strong evidence of Stage 1 (research) and Stage 3 (dynamic rendering).

**Independent Test**: Open `era1.html` via a local server; confirm all events from the `era1` subset of `data.json` render with title, date, description, and cited sources. Verify that the JSON validator rejects malformed data gracefully.

**Acceptance Scenarios**:

1. **Given** `era1.html` is loaded, **When** JavaScript fetches `data.json` and finds the era with `id === "dialup"` via `data.eras.find(e => e.id === 'dialup')`, **Then** each event renders in chronological order as a stacked full-width horizontal card (image left, text right) with its title, date, description paragraph, source citation, and accompanying image with alt text and credit.
2. **Given** an event in `data.json` is missing its `description` field, **When** the page loads, **Then** the validator logs a warning to the console and renders the event with a placeholder message: "Description unavailable — see source link."
3. **Given** the page is viewed on a mobile device (viewport ≤ 768 px), **When** the page loads, **Then** event cards stack vertically (image on top, text below), images scale proportionally, and text remains readable without horizontal scrolling.

---

### User Story 3 — Explore the Broadband Era (2004–2011) (Priority: P3)

A visitor navigates to the "Broadband" era page and reads about Egypt's ADSL push (2004–2008), submarine cable upgrades (FLAG/SEA-ME-WE), rising internet penetration, and the dramatic January 2011 internet shutdown that closes this era. Events are rendered dynamically from `data.json`.

**Why this priority**: Covers the critical transition period and the globally significant 2011 shutdown event as the era's climax.

**Independent Test**: Open `era2.html` via a local server; confirm all events from the `era2` subset of `data.json` render correctly with full citation information.

**Acceptance Scenarios**:

1. **Given** `era2.html` is loaded, **When** JavaScript fetches `data.json` and finds the era with `id === "broadband"` via `data.eras.find(e => e.id === 'broadband')`, **Then** each event renders chronologically with its title, date, full description, source citation, and image.
2. **Given** all events render, **When** the visitor scrolls through the page, **Then** a "Back to Timeline" button is visible in the sticky header/footer, allowing one-click return to `index.html`.
3. **Given** the page is viewed on a mobile device, **When** the page loads, **Then** event cards stack vertically and text remains readable.

---

### User Story 3b — Explore the Mobile Web & Digital Egypt Era (2012–Present) (Priority: P3)

A visitor navigates to the "Mobile Web & Digital Egypt" era page and reads about the post-revolution internet renaissance — the explosion of mobile broadband, 4G/LTE rollout, the 2018 cybercrime laws, fibre-optic infrastructure expansion, "Digital Egypt" strategy, and the 5G trials. Events are again rendered from `data.json`.

**Why this priority**: Covers the modern era, ensuring the website spans the student's entire lifetime of internet development in Egypt.

**Independent Test**: Open `era3.html` via a local server; confirm all events from the `era3` subset of `data.json` render correctly with full citation information.

**Acceptance Scenarios**:

1. **Given** `era3.html` is loaded, **When** JavaScript fetches `data.json` and finds the era with `id === "mobile-digital"` via `data.eras.find(e => e.id === 'mobile-digital')`, **Then** each event renders chronologically with its title, date, full description, source citation, and image.
2. **Given** all events render, **When** the visitor scrolls through the page, **Then** a "Back to Timeline" button is visible in the sticky header/footer, allowing one-click return to `index.html`.
3. **Given** the page is viewed on a screen reader, **When** ARIA landmarks and roles are evaluated, **Then** the page passes WCAG 2.1 AA automated checks (no missing labels, sufficient colour contrast, logical heading hierarchy).

---

### User Story 3c — Browse the About & Bibliography Page (Priority: P3)

A visitor navigates to the "About" page and finds project context (who made the site and why), a full media bibliography with academic citations, and a comprehensive list of all sources referenced across the website.

**Why this priority**: Demonstrates academic rigour, provides a single location for all citations and credits, and adds a fifth page exceeding the minimum requirement.

**Independent Test**: Open `about.html`; confirm it contains a project description, a media bibliography table, and source citations. Validate all links resolve correctly.

**Acceptance Scenarios**:

1. **Given** `about.html` is loaded, **When** the visitor reads the page, **Then** a project overview paragraph, a media credits table (image, source, licence), and a full reference list are visible.
2. **Given** the About page is loaded, **When** assessed for WCAG compliance, **Then** all content meets AA standards with proper heading hierarchy and link text.
3. **Given** `about.html` is loaded, **When** the visitor reads the "Design Notes" section, **Then** a brief paragraph explains that the Cairo font was chosen intentionally for cultural consistency with the Egyptian theme, alongside the flag-inspired colour palette.

---

### User Story 4 — Assessor Reviews All Academic Deliverables (Priority: P4)

The coursework assessor opens the submitted ZIP archive and finds a well-organised repository containing: the website source code, the research log (`research_log.md`), wireframe documentation (`wireframes.md`), testing report (`testing_report.md`), and the final coursework report (`coursework_report.md`). Each deliverable is complete, properly formatted, and directly traceable to the five coursework stages.

**Why this priority**: Without the supporting academic deliverables, the website alone cannot earn marks across all five stages. This story ensures nothing is missing from the final submission.

**Independent Test**: Unzip the archive; verify the presence and non-emptiness of every required file. Open each Markdown deliverable and confirm it contains the sections mandated by the coursework brief.

**Acceptance Scenarios**:

1. **Given** the ZIP archive is extracted, **When** the file tree is inspected, **Then** the following files exist: `index.html`, `era1.html`, `era2.html`, `era3.html`, `about.html`, `css/style.css`, `js/app.js`, `js/validator.js`, `data/data.json`, `docs/research_log.md`, `docs/wireframes.md`, `docs/testing_report.md`, `docs/coursework_report.md`.
2. **Given** `docs/coursework_report.md` is opened, **When** its structure is reviewed, **Then** it contains sections A through F as specified in the brief, and its word count is approximately 1,500 words (±10%).
3. **Given** `docs/testing_report.md` is opened, **When** its content is reviewed, **Then** it includes "Before" validation/accessibility errors and the corresponding "After" fixes with evidence.

---

### User Story 5 — JSON Data Validation Guards Against Bad Data (Priority: P5)

A developer (or the assessor testing edge cases) deliberately introduces malformed JSON or removes required fields from `data.json`. The website's JavaScript validator catches the issue before attempting to render, displays a meaningful error in the UI, and logs diagnostic information to the browser console.

**Why this priority**: The coursework explicitly awards extension marks for JSON data validation. This story targets those bonus marks and also improves overall site robustness.

**Independent Test**: Modify `data.json` to remove a required field or introduce invalid JSON syntax; reload any page and confirm the validator surfaces an appropriate error.

**Acceptance Scenarios**:

1. **Given** `data.json` has an event missing the `title` field, **When** the page loads, **Then** the validator identifies the specific event by index/id, logs `"Validation Error: Event at index N is missing required field 'title'"` to the console, and renders a visible warning banner on the page.
2. **Given** `data.json` contains syntactically invalid JSON (e.g., trailing comma), **When** fetch attempts to parse it, **Then** the catch handler displays "Unable to load timeline data. Please check the data file." in the main content area.
3. **Given** `data.json` is entirely empty or unreachable (HTTP 404), **When** the page loads, **Then** the UI shows a fallback message: "Timeline data is currently unavailable" and no JavaScript errors are thrown to the console.

---

### Edge Cases

- What happens when the browser has JavaScript disabled? — A `<noscript>` banner informs the visitor that JavaScript is required to view dynamic content.
- What happens when an image URL in `data.json` is broken (HTTP 404)? — The `<img>` tag's `onerror` handler swaps in a placeholder image and logs the broken URL to the console.
- What happens when `data.json` contains zero events for an era? — The template renders a "No events found for this era" message instead of an empty container.
- What happens when a user navigates directly to `era1.html` without going through `index.html`? — The page is fully self-contained and renders independently; navigation links remain functional.

---

## Requirements _(mandatory)_

### Functional Requirements

#### Stage 1 — Research & Planning (20 marks)

- **FR-001**: The project MUST include a `docs/research_log.md` documenting at least 18 key milestones of Egyptian internet history from 1998 to the present day (6–7 per era), each with a verifiable source citation.
- **FR-002**: The research log MUST cover, at minimum, the following documented events: Telecom Egypt corporatisation (1998), creation of MCIT (1999), the Free Internet Model (2002), ADSL commercial launch (2004), Egypt's first submarine cable upgrades (FLAG/SEA-ME-WE), the January 2011 internet shutdown, post-revolution mobile broadband growth, 4G/LTE rollout (2017), the 2018 cybercrime law, the "Digital Egypt" strategy, fibre-to-the-home expansion, and 5G trials/licensing.
- **FR-003**: The project MUST include a project plan section within the research log that presents a milestone timeline — a sequential list of dated milestones mapped to the 5 coursework stages, with deliverables listed per milestone.
- **FR-004**: All images and media used in the website MUST be catalogued in a media bibliography within the research log, with proper Harvard (author-date) academic citations (author/organisation, year, title, source URL, licence type).

#### Stage 2 — Prototype Development & Feedback (20 marks)

- **FR-005**: The project MUST include a `docs/wireframes.md` containing 10 wireframe prototypes (5 pages × 2 layouts: desktop and mobile). Each wireframe MUST be a real image (PNG) generated from a detailed AI prompt. The prompt text for each wireframe MUST be included in the document alongside the embedded image.
- **FR-006**: Wireframes MUST be presented in two versions: desktop (viewport ≥ 1024 px) and mobile (viewport ≤ 768 px).
- **FR-007**: The wireframes document MUST include a "Feedback & Iteration" section documenting: (a) reviewers: Father and Mother (both non-technical family members), (b) specific usability and readability feedback received from each reviewer, (c) concrete changes made to the designs in response to each piece of feedback.
- **FR-008**: Wireframes MUST be real image artefacts (PNG files saved in `images/wireframes/`, generated by feeding detailed layout-description prompts into an AI image generator). Each prompt MUST precisely describe the final coded layout — including navbar style, section order, card layouts, typography, colour scheme, and responsive behaviour — so the wireframe visually matches the built website. Prompts are written after/during development to ensure exact correspondence.

#### Stage 3 — Website Development & Dynamic Data (40 marks)

- **FR-009**: The website MUST consist of five HTML pages: `index.html` (overview/timeline), `era1.html` (Dial-Up era, 1998–2003), `era2.html` (Broadband era, 2004–2011), `era3.html` (Mobile Web & Digital Egypt era, 2012–present), and `about.html` (project context, full bibliography, and media credits).
- **FR-010**: All pages MUST share a common sticky top navigation bar (fixed to viewport top on scroll) with horizontal links to every page on desktop; on mobile (≤ 768 px) the nav MUST collapse into a hamburger menu toggled via JavaScript. All pages MUST include a 3-column footer: Column 1 — site navigation links; Column 2 — project description blurb with University of London / CM1040 course attribution; Column 3 — "Sources & Credits" link to `about.html`. The footer collapses to stacked single-column on mobile.
- **FR-011**: All historical event content MUST be stored in a single `data/data.json` file structured as a nested object: `{ "eras": [{ "id", "label", "dateRange", "summary", "events": [...] }] }`. Content MUST be rendered dynamically into the DOM via JavaScript — no event content may be hard-coded in HTML. All event images MUST be stored locally in the `images/` directory and referenced via relative paths in `data.json`.
- **FR-012**: The JavaScript MUST use a template engine approach (e.g., template literal functions or a micro-templating pattern) to convert JSON data objects into HTML fragments.
- **FR-013**: The JavaScript MUST fetch `data.json` via HTTP (using `fetch()` or `XMLHttpRequest`) to simulate a REST API data source, earning extension marks.
- **FR-014**: The JavaScript MUST include a `validateEventData(event)` function that checks each event object for required fields (`id`, `dateRange`, `title`, `description`, `imageUrl`, `imageAlt`, `imageCredit`, `sourceUrl`, `sourceLabel`) before rendering, and a `validateEraData(era)` function that checks each era object for required fields (`id`, `label`, `dateRange`, `summary`, `events`) before rendering era summaries.
- **FR-015**: If validation fails for an individual event, the system MUST render a styled amber warning banner (with warning icon, message text, and dismiss button) for that event while continuing to render valid events.
- **FR-016**: If the entire JSON payload fails to parse or is unreachable, the system MUST display a styled red error banner (with error icon, descriptive message, and dismiss button) in the main content area as a full-page fallback.
- **FR-017**: The website MUST be fully responsive, adapting from desktop (≥ 1024 px) to tablet (768–1023 px) to mobile (≤ 767 px) using CSS media queries only — no CSS frameworks.
- **FR-018**: The website MUST use semantic HTML5 elements (`<header>`, `<nav>`, `<main>`, `<article>`, `<section>`, `<footer>`, `<figure>`, `<figcaption>`, `<time>`).
- **FR-019**: All CSS MUST be in an external stylesheet (`css/style.css`) — no inline styles. The colour palette MUST use the Egyptian National scheme: primary red (#C8102E), white (#FFFFFF), black (#000000), and gold accent (#C09F5F), ensuring all text/background combinations meet WCAG AA contrast ratios (≥ 4.5:1 normal text, ≥ 3:1 large text). The font family MUST be Cairo (loaded via Google Fonts) for all headings and body text, reinforcing cultural consistency with the Egyptian theme.
- **FR-020**: All JavaScript MUST be in external script files (`js/app.js`, `js/validator.js`) — no inline scripts except the `<noscript>` fallback.
- **FR-021**: The website MUST be servable via VS Code Live Server (or any static HTTP server) with no build step required.
- **FR-021b**: The website MUST include subtle CSS animations: (a) timeline/event cards fade in on scroll using CSS transitions triggered by JavaScript Intersection Observer, (b) cards and buttons have hover lift/shadow effects via CSS `transform` and `box-shadow` transitions, (c) smooth scrolling between sections via `scroll-behavior: smooth` on `html`.

#### Stage 4 — Testing & Accessibility (10 marks)

- **FR-022**: The project MUST include a `docs/testing_report.md` documenting results from three tools: (1) W3C Markup Validator (validator.w3.org) for HTML validation, (2) Google Lighthouse (Chrome DevTools) for performance and accessibility auditing, and (3) WAVE (WebAIM web accessibility evaluator) for detailed accessibility analysis.
- **FR-023**: The testing report MUST show "Before" errors from each of the three tools (W3C Validator, Lighthouse, WAVE) with screenshots or textual evidence, and "After" fixes with corresponding evidence of resolution. Each tool's results MUST be presented in a separate subsection.
- **FR-024**: All HTML pages MUST pass W3C Markup Validation with zero errors post-fix.
- **FR-025**: All pages MUST achieve WCAG 2.1 AA compliance (colour contrast ≥ 4.5:1 for normal text, ≥ 3:1 for large text; all images have `alt` text; all form elements have labels; logical heading hierarchy).
- **FR-026**: Every `<img>` element MUST have a descriptive `alt` attribute sourced from the `imageAlt` field in `data.json`.

#### Stage 5 — Final Report & Submission (10 marks)

- **FR-027**: The project MUST include a `docs/coursework_report.md` of approximately 1,500 words (±10%) structured with sections: A. Background research, B. Planning, C. Development process: prototype designs, D. Development process: developing the code, E. Testing: code validation reports and actions taken, F. Reflections on what you learned.
- **FR-028**: The final submission MUST be packaged as a standard `.zip` archive containing the complete project directory.
- **FR-029**: The coursework report MUST be exportable to PDF format for submission to the Coursera platform.

### Key Entities

- **Event**: A single historical milestone, nested inside its parent Era. Attributes: `id` (unique string), `dateRange` (human-readable string, e.g., "January 2011"), `title` (short headline), `description` (1–3 paragraph narrative), `imageUrl` (relative path to local image file in `images/`), `imageAlt` (accessible image description), `imageCredit` (attribution string), `sourceUrl` (URL to reference), `sourceLabel` (human-readable source name). Note: the `era` field is no longer on each event — era membership is determined by nesting within the parent Era object.
- **Era**: A logical grouping of events. Attributes: `id` (slug string, e.g., `"dialup"`, `"broadband"`, `"mobile-digital"`), `label` (display name), `dateRange` (e.g., "1998–2003"), `summary` (1–2 sentence overview), `events` (array of Event objects). The home page renders one card per era from the top-level era data; each era page renders all events nested within its era object.
- **Page**: A single HTML document in the website. Attributes: filename, title, description meta tag, associated era (if applicable). Five pages: `index.html`, `era1.html` (dialup), `era2.html` (broadband), `era3.html` (mobile-digital), `about.html` (bibliography/credits).

---

## Clarifications

### Session 2026-02-20

- Q: What colour scheme should the website use? → A: Egyptian National — Red (#C8102E), white, black with gold (#C09F5F) accents, inspired by the Egyptian flag.
- Q: How many pages should the website have? → A: 5 pages — index.html (overview), era1.html (Dial-Up, 1998–2003), era2.html (Broadband, 2004–2011), era3.html (Mobile & Digital Egypt, 2012–present), about.html (project context, full bibliography, media credits).
- Q: What font family should the website use? → A: Cairo (Google Fonts) for both headings and body text — an Arabic-inspired geometric sans-serif chosen for cultural consistency with the Egyptian theme. The About page must include a brief design note explaining the intentional font choice.
- Q: How should the navigation bar behave? → A: Sticky top navbar — fixed to top on scroll with horizontal links on desktop and a hamburger menu on mobile.
- Q: How should events be presented on the homepage? → A: Vertical timeline — alternating left/right event cards along a central vertical line with era markers. Stacks to single-column on mobile.
- Q: How should individual events render on era pages? → A: Stacked full-width horizontal cards (image left, text right), stacked vertically; image and text stack on mobile.
- Q: What should the homepage hero section contain? → A: A modern full-width hero inspired by the ShadcnBlocks reference — large bold title on the left ("The Internet in Egypt: 1998–Present"), an animated Egyptian flag as a dynamic CSS backdrop on the right, CTA buttons ("Explore Timeline" + "About This Project →"), a floating content card highlighting a key statistic, and a row of titled benefit badges with icons at the bottom (e.g., "28+ Years", "15+ Milestones", "3 Eras", "Fully Sourced"). Uses smooth CSS motion/animation for the flag element to maintain visual engagement.
- Q: Where will event images come from? → A: All images downloaded locally into an `images/` folder with relative paths in `data.json`. Sources must be openly licensed (Wikimedia Commons, Unsplash, government press). No external hotlinking.
- Q: How should `data.json` be structured? → A: Nested by era — `{ "eras": [{ "id": "dialup", "label": "...", "dateRange": "...", "summary": "...", "events": [{...}] }] }`. Era metadata at the top level allows the homepage to render era summaries; each era page filters by era `id` and iterates its nested `events` array.
- Q: What should the footer include? → A: 3-column footer — Col 1: site navigation links; Col 2: "About this project" blurb + University of London / CM1040 attribution; Col 3: "Sources & Credits" link to about.html. Collapses to stacked single-column on mobile.
- Q: Which project management technique for the research log? → A: Milestone timeline — a sequential list of dated milestones mapped to the 5 coursework stages with deliverables listed per milestone.
- Q: How should wireframes be created? → A: AI-generated wireframe images. The spec must include 10 detailed text prompts (5 pages × 2 viewports: desktop + mobile) that precisely describe the page layout as it will be coded (navbar, hero, sections, cards, footer, spacing, colours, fonts). The prompts must exactly match the final built website. The user will feed each prompt into an AI image generator to produce real wireframe PNG images, saved in `images/wireframes/` and embedded in `wireframes.md`.
- Q: Who will review the wireframe designs? → A: Two non-technical family members — Father and Mother. Both provide usability and readability feedback from a general user perspective.
- Q: How many historical events should `data.json` contain? → A: 18–20 events total (6–7 per era), exceeding the 15-milestone research log minimum to demonstrate thorough research.
- Q: Which validation and accessibility tools for the testing report? → A: All three — W3C Markup Validator (validator.w3.org) for HTML validation, Google Lighthouse (Chrome DevTools) for performance and accessibility audit, and WAVE (WebAIM) for detailed accessibility evaluation. Maximum tool coverage for maximum marks.
- Q: Should there be additional CSS animations beyond the hero flag? → A: Subtle enhancements — cards fade in on scroll (CSS + Intersection Observer), hover lift/shadow effects on cards and buttons, smooth scroll between sections via `scroll-behavior: smooth`.
- Q: What name should appear in the copyright footer and coursework report? → A: Emad Attia. Used in the footer copyright line, `<meta name="author">` tag, about page, and coursework report cover.
- Q: Which era should the 2011 internet shutdown belong to? → A: Era 2 (Broadband) — the shutdown closes Era 2 as its dramatic climax. Era boundaries adjusted: Era 1: 1998–2003, Era 2: 2004–2011, Era 3: 2012–present.
- Q: How should validation errors and data-loading failures appear visually? → A: Styled alert banners — red background with error icon for fatal failures (data unreachable/unparseable), amber background with warning icon for per-event validation issues. Each banner includes message text and a dismiss button.
- Q: What academic citation style should be used? → A: Harvard (author-date) referencing — inline `(Author, Year)` citations with a full alphabetical reference list in the bibliography. Standard for University of London programmes.

---

## Assumptions

- The student's lifetime is assumed to begin around 1998, making the coverage period 1998–2026.
- The website is a static site served via VS Code Live Server; no back-end server or database is required for the core submission, though the `fetch()`-based data loading simulates API consumption.
- All images will be sourced from openly licensed or public domain sources (Wikimedia Commons, Unsplash, government press releases) or will be original creations. Proper attribution is mandatory.
- The "template engine" requirement is satisfied by a JavaScript function that accepts a data object and returns an HTML string using ES6 template literals, consistent with the module's teaching.
- The "feedback loop" for Stage 2 will involve presenting wireframes to Father and Mother (non-technical family members) and documenting their usability/readability feedback and the resulting design changes.
- Performance targets follow standard expectations for a static educational website: pages load in under 3 seconds on a broadband connection, and all interactive elements respond in under 100 ms.
- The site targets modern evergreen browsers (Chrome, Firefox, Edge, Safari — latest two versions). IE11 support is not required.

---

## Success Criteria _(mandatory)_

### Measurable Outcomes

- **SC-001**: All five website pages load and render dynamic content from `data.json` correctly, achieving a Google Lighthouse Performance score ≥ 90 and loading within 3 seconds under simulated 3G throttling when served locally via VS Code Live Server.
- **SC-002**: The research log documents at least 18 distinct, source-cited historical events spanning 1998–2026, with 6–7 events per era.
- **SC-003**: Wireframe documentation includes at least 10 visual prototypes (5 pages × 2 device sizes) and records feedback from at least 2 reviewers with traceable design changes.
- **SC-004**: 100% of HTML pages pass W3C Markup Validation with zero errors after fixes are applied.
- **SC-005**: 100% of pages achieve WCAG 2.1 AA compliance as verified by an automated accessibility auditing tool.
- **SC-006**: The JSON data validator correctly identifies and reports missing required fields in at least 3 tested malformed-data scenarios without crashing the page.
- **SC-007**: The website is fully navigable and readable on viewports from 320 px to 1920 px wide without horizontal scrolling or overlapping elements.
- **SC-008**: The final coursework report word count falls within 1,350–1,650 words and contains all six required sections (A–F).
- **SC-009**: The testing report includes documented "Before" and "After" evidence for at least 3 identified validation or accessibility issues.
- **SC-010**: The complete submission can be extracted from a single `.zip` file and served immediately via VS Code Live Server with no additional setup.
