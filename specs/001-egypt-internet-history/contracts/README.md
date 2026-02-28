# API & Data Contracts: CM1040 — History of the Internet in Egypt

**Feature**: 001-egypt-internet-history  
**Date**: 2026-02-20  
**Type**: Static JSON data contract (no REST server — data served as static file over HTTP)

---

## Overview

This project uses a single JSON data file (`data/data.json`) served over HTTP via VS Code Live Server. There is no backend server or REST API — the `fetch()` call to `data/data.json` simulates REST-style data access to meet extension mark requirements.

---

## Contract: GET data/data.json

### Request

| Property       | Value                                    |
| -------------- | ---------------------------------------- |
| Method         | `GET` (implicit — browser fetch)         |
| URL            | `data/data.json` (relative to site root) |
| Content-Type   | `application/json`                       |
| Authentication | None                                     |
| CORS           | Same-origin (local server)               |

### Response: Success (HTTP 200)

```json
{
  "meta": {
    "title": "string",
    "author": "string",
    "lastUpdated": "date",
    "version": "string"
  },
  "eras": [
    {
      "id": "dialup | broadband | mobile-digital",
      "label": "string",
      "dateRange": "string",
      "summary": "string",
      "heroImage": "string (optional)",
      "events": [
        {
          "id": "string (slug)",
          "dateRange": "string",
          "title": "string",
          "description": "string",
          "imageUrl": "string (images/...)",
          "imageAlt": "string",
          "imageCredit": "string",
          "sourceUrl": "string (https://...)",
          "sourceLabel": "string"
        }
      ]
    }
  ]
}
```

Schema: [data-schema.json](data-schema.json)

### Response: Error Cases

| HTTP Status                      | Cause                                  | Client Handling                                                     |
| -------------------------------- | -------------------------------------- | ------------------------------------------------------------------- |
| 200 + malformed JSON             | File exists but contains syntax errors | `response.json()` throws → catch handler → red error banner         |
| 200 + valid JSON, missing fields | File parses but fails validation       | `validateEraData()` / `validateEventData()` → amber warning banners |
| 404                              | File not found or wrong path           | `fetch()` resolves with `response.ok === false` → red error banner  |
| Network Error                    | Server not running / offline           | `fetch()` rejects → catch handler → red error banner                |

---

## Contract: Page-Specific Data Filtering

Each HTML page filters the fetched data differently:

| Page         | Filter Logic                                     | Rendered Content                    |
| ------------ | ------------------------------------------------ | ----------------------------------- |
| `index.html` | `data.eras` (all eras)                           | Era summary cards on timeline       |
| `era1.html`  | `data.eras.find(e => e.id === 'dialup')`         | All events in dial-up era           |
| `era2.html`  | `data.eras.find(e => e.id === 'broadband')`      | All events in broadband era         |
| `era3.html`  | `data.eras.find(e => e.id === 'mobile-digital')` | All events in mobile-digital era    |
| `about.html` | None (static content)                            | Project info, bibliography, credits |

---

## Contract: Validation Interface

### `validateEraData(era: object) → ValidationResult`

**Input**: A single era object from `data.eras[]`

**Output**:

```javascript
{
  valid: boolean,
  errors: [
    {
      field: string,       // e.g., "label"
      message: string,     // e.g., "Missing required field 'label'"
      severity: "error"    // always "error" for missing required fields
    }
  ]
}
```

**Required fields checked**: `id`, `label`, `dateRange`, `summary`, `events`

### `validateEventData(event: object, index: number) → ValidationResult`

**Input**: A single event object from `era.events[]`, plus its index for error reporting

**Output**:

```javascript
{
  valid: boolean,
  errors: [
    {
      field: string,       // e.g., "title"
      message: string,     // e.g., "Event at index 3 is missing required field 'title'"
      index: number,       // position in events array
      severity: "error"
    }
  ]
}
```

**Required fields checked**: `id`, `dateRange`, `title`, `description`, `imageUrl`, `imageAlt`, `imageCredit`, `sourceUrl`, `sourceLabel`

---

## Contract: Error UI Components

### Red Error Banner (Fatal)

Displayed when JSON is unreachable or unparseable.

```html
<div class="error-banner error-banner--fatal" role="alert">
  <span class="error-banner__icon" aria-hidden="true">⚠</span>
  <p class="error-banner__message">
    Unable to load timeline data. Please check the data file.
  </p>
  <button class="error-banner__dismiss" aria-label="Dismiss error">×</button>
</div>
```

### Amber Warning Banner (Per-Event)

Displayed when an individual event fails validation but others are valid.

```html
<div class="error-banner error-banner--warning" role="alert">
  <span class="error-banner__icon" aria-hidden="true">⚡</span>
  <p class="error-banner__message">
    Event data incomplete — some information may be missing.
  </p>
  <button class="error-banner__dismiss" aria-label="Dismiss warning">×</button>
</div>
```

### Noscript Fallback

Displayed when JavaScript is disabled.

```html
<noscript>
  <div class="noscript-banner" role="alert">
    <p>
      JavaScript is required to view the dynamic content on this website. Please
      enable JavaScript in your browser settings.
    </p>
  </div>
</noscript>
```

---

## Contract: Template Engine Functions

### `renderTimelineCard(era: Era) → string`

Renders a single era card for the home page vertical timeline.

**Input**: Validated `Era` object  
**Output**: HTML string containing `<article>` with era title, date range, summary, thumbnail, and "Read more" link

### `renderEventCard(event: Event) → string`

Renders a single event card for era detail pages.

**Input**: Validated `Event` object  
**Output**: HTML string containing `<article>` with event title, date, description, image with alt/credit, and source citation

### `renderErrorBanner(message: string, type: 'fatal' | 'warning') → string`

Renders an error/warning banner.

**Input**: Message text and severity type  
**Output**: HTML string for the appropriate banner component

### `renderNoEvents() → string`

Renders a "No events found" message.

**Input**: None  
**Output**: HTML string with informational message
