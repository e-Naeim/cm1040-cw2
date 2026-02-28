# Quickstart Guide: CM1040 — History of the Internet in Egypt

**Feature**: 001-egypt-internet-history  
**Date**: 2026-02-20

---

## Prerequisites

| Requirement                   | Version                                          | Purpose                                                        |
| ----------------------------- | ------------------------------------------------ | -------------------------------------------------------------- |
| VS Code                       | Latest                                           | Primary editor + Live Server hosting                           |
| VS Code Live Server extension | Latest                                           | Serves static files over HTTP (required for `fetch()` to work) |
| Modern browser                | Chrome 90+ / Firefox 88+ / Safari 14+ / Edge 90+ | Testing & development                                          |
| Git                           | 2.x                                              | Version control                                                |

No build tools, Node.js, npm, or package managers are required. This is a pure static website.

---

## Getting Started

### 1. Clone & Open

```powershell
git clone <repository-url>
cd cm1040-cw2
code .
```

### 2. Install VS Code Live Server

1. Open VS Code Extensions panel (`Ctrl+Shift+X`)
2. Search for "Live Server" by Ritwick Dey
3. Install and reload VS Code

### 3. Start Development Server

1. Right-click `index.html` in the VS Code Explorer
2. Select **"Open with Live Server"**
3. Browser opens at `http://127.0.0.1:5500/index.html`

Alternatively, click **"Go Live"** in the VS Code status bar.

### 4. Verify Setup

- [ ] Home page loads with hero section and timeline
- [ ] Timeline cards are rendered dynamically from `data/data.json`
- [ ] Navigation links work (Home → Era 1 → Era 2 → Era 3 → About)
- [ ] Browser console shows no errors
- [ ] Responsive layout works when resizing browser window

---

## Project Structure

```
cm1040-cw2/
├── index.html               # Home page — hero + vertical timeline
├── era1.html                # Dial-Up era (1998–2003)
├── era2.html                # Broadband era (2004–2011)
├── era3.html                # Mobile & Digital Egypt (2012–present)
├── about.html               # Project context, bibliography, credits
├── css/
│   └── style.css            # Single external stylesheet
├── js/
│   ├── app.js               # Main app — fetch, templates, DOM, nav, animations
│   └── validator.js          # JSON data validator
├── data/
│   └── data.json            # All historical event data
├── images/
│   ├── events/              # Event images (locally stored)
│   ├── wireframes/          # Wireframe PNGs (for docs)
│   └── hero/                # Hero section imagery
├── docs/
│   ├── research_log.md      # Stage 1 deliverable
│   ├── wireframes.md        # Stage 2 deliverable
│   ├── testing_report.md    # Stage 4 deliverable
│   └── coursework_report.md # Stage 5 deliverable
└── specs/                   # Specification & planning (not submitted)
    └── 001-egypt-internet-history/
        ├── spec.md
        ├── plan.md
        ├── research.md
        ├── data-model.md
        ├── quickstart.md
        └── contracts/
```

---

## Key Files & Their Roles

| File              | Role                                                                     | Edit Frequency                   |
| ----------------- | ------------------------------------------------------------------------ | -------------------------------- |
| `data/data.json`  | Single source of truth for all historical content                        | Edit when adding/updating events |
| `js/app.js`       | Orchestrates fetch → validate → render → animate pipeline                | Edit for UI logic changes        |
| `js/validator.js` | Validates JSON data before template rendering                            | Edit when data schema changes    |
| `css/style.css`   | All visual styling — colours, layout, responsive breakpoints, animations | Edit for design changes          |
| `index.html`      | Home page shell — hero + timeline containers (content rendered by JS)    | Rarely edit (structure only)     |
| `era[1-3].html`   | Era page shells — header + event container (content rendered by JS)      | Rarely edit (structure only)     |
| `about.html`      | Static content page — project info, bibliography, design notes           | Edit for content changes         |

---

## Development Workflow

### Adding a New Event

1. Open `data/data.json`
2. Find the appropriate era by `id` (`"dialup"`, `"broadband"`, or `"mobile-digital"`)
3. Add a new event object to the era's `events` array:
   ```json
   {
     "id": "unique-slug-id",
     "dateRange": "YYYY or Month YYYY",
     "title": "Event Title",
     "description": "1–3 paragraph description...",
     "imageUrl": "images/events/filename.jpg",
     "imageAlt": "Descriptive alt text for accessibility",
     "imageCredit": "Image source attribution",
     "sourceUrl": "https://source-url.com",
     "sourceLabel": "Human-readable source name"
   }
   ```
4. Save the corresponding image to `images/events/`
5. Reload the browser — Live Server auto-refreshes

### Testing Validation

1. Deliberately remove a required field from an event in `data.json`
2. Reload the page
3. Verify: amber warning banner appears for that event + console warning logged
4. Test JSON syntax error: add a trailing comma → verify red error banner
5. Test HTTP 404: rename `data.json` temporarily → verify fallback message

### Testing Responsiveness

1. Open Chrome DevTools (`F12`)
2. Toggle device toolbar (`Ctrl+Shift+M`)
3. Test at three breakpoints:
   - Desktop: 1440px wide
   - Tablet: 768px wide
   - Mobile: 375px wide
4. Verify: layout adapts, hamburger menu appears on mobile, images scale

### Running Validation & Accessibility Tests

1. **W3C HTML Validator**: Go to https://validator.w3.org → "Validate by Direct Input" → paste HTML → fix errors
2. **Google Lighthouse**: Chrome DevTools → Lighthouse tab → Generate report → target scores ≥ 90
3. **WAVE**: Go to https://wave.webaim.org → enter Live Server URL → fix reported issues

---

## Colour & Font Reference

### Egyptian National Palette

| Name  | Hex       | Usage                                       |
| ----- | --------- | ------------------------------------------- |
| Red   | `#C8102E` | Primary — headings, CTAs, accents           |
| White | `#FFFFFF` | Backgrounds, text on dark surfaces          |
| Black | `#000000` | Body text, nav background                   |
| Gold  | `#C09F5F` | Decorative accents — borders, badges, icons |

### Font

**Cairo** (Google Fonts) — weights 400, 600, 700

```css
font-family: "Cairo", sans-serif;
```

---

## Submission Checklist

Before final submission, verify:

- [ ] All 5 HTML pages present and functional
- [ ] `data.json` contains ≥ 18 events across 3 eras
- [ ] All images stored locally in `images/` (no external URLs)
- [ ] All events have source citations (`sourceUrl` + `sourceLabel`)
- [ ] W3C validation: zero errors on all pages
- [ ] Lighthouse: Performance ≥ 90, Accessibility ≥ 95
- [ ] WAVE: no critical accessibility errors
- [ ] Responsive layout works at all 3 breakpoints
- [ ] `<noscript>` banner present on all pages
- [ ] `docs/research_log.md` complete with 18+ milestones
- [ ] `docs/wireframes.md` complete with 10 wireframes + feedback
- [ ] `docs/testing_report.md` complete with before/after reports
- [ ] `docs/coursework_report.md` complete (~1,500 words, sections A–F)
- [ ] Package as standard `.zip` (not 7zip, rar)
