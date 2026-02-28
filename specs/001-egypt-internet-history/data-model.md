# Data Model: CM1040 — History of the Internet in Egypt

**Feature**: 001-egypt-internet-history  
**Date**: 2026-02-20  
**Source**: [spec.md](spec.md) Key Entities + [research.md](research.md) §1

---

## Entity Relationship Overview

```
┌──────────────────────────────────┐
│          DataPayload             │
│  (root JSON object)             │
│                                  │
│  ├── eras: Era[]                │
│  │    ├── events: Event[]       │
│  │    │    └── (nested)         │
│  │    └── ...                   │
│  └── meta: MetaInfo             │
└──────────────────────────────────┘
```

**Relationships**:

- `DataPayload` 1 ──── \* `Era` (one payload contains 3 eras)
- `Era` 1 ──── \* `Event` (each era contains 5–7 events)
- No cross-references between eras or events (flat nesting)

---

## Entity Definitions

### 1. DataPayload (Root)

The top-level JSON object fetched from `data/data.json`.

| Field  | Type       | Required | Description                                   |
| ------ | ---------- | -------- | --------------------------------------------- |
| `eras` | `Era[]`    | **Yes**  | Array of era objects, ordered chronologically |
| `meta` | `MetaInfo` | No       | Optional metadata about the dataset           |

### 2. MetaInfo

Optional metadata for the dataset.

| Field         | Type     | Required | Description                                             |
| ------------- | -------- | -------- | ------------------------------------------------------- |
| `title`       | `string` | No       | Dataset title, e.g., "History of the Internet in Egypt" |
| `author`      | `string` | No       | Dataset author/student name                             |
| `lastUpdated` | `string` | No       | ISO 8601 date of last data update                       |
| `version`     | `string` | No       | Semantic version of the dataset                         |

### 3. Era

A logical grouping of historical events within a defined time period.

| Field       | Type      | Required | Validation Rules                                      | Description                             |
| ----------- | --------- | -------- | ----------------------------------------------------- | --------------------------------------- |
| `id`        | `string`  | **Yes**  | One of: `"dialup"`, `"broadband"`, `"mobile-digital"` | Unique slug identifier                  |
| `label`     | `string`  | **Yes**  | Non-empty string, max 100 chars                       | Display name, e.g., "The Dial-Up Era"   |
| `dateRange` | `string`  | **Yes**  | Format: `"YYYY–YYYY"` or `"YYYY–Present"`             | Human-readable date range               |
| `summary`   | `string`  | **Yes**  | Non-empty string, 1–3 sentences                       | Brief era overview                      |
| `heroImage` | `string`  | No       | Relative path starting with `images/`                 | Optional hero image for era page header |
| `events`    | `Event[]` | **Yes**  | Non-empty array, ordered chronologically              | Array of event objects within this era  |

**State transitions**: N/A (read-only data)

**Validation function**: `validateEraData(era)` in `js/validator.js`

### 4. Event

A single historical milestone within an era.

| Field         | Type     | Required | Validation Rules                          | Description                                                          |
| ------------- | -------- | -------- | ----------------------------------------- | -------------------------------------------------------------------- |
| `id`          | `string` | **Yes**  | Unique within parent era, slug format     | Unique identifier, e.g., `"telecom-egypt-1998"`                      |
| `dateRange`   | `string` | **Yes**  | Non-empty string                          | Human-readable date, e.g., `"1998"`, `"January 2011"`, `"2017–2019"` |
| `title`       | `string` | **Yes**  | Non-empty string, max 150 chars           | Short headline, e.g., "Corporatisation of Telecom Egypt"             |
| `description` | `string` | **Yes**  | Non-empty string, 1–3 paragraphs          | Narrative description of the event                                   |
| `imageUrl`    | `string` | **Yes**  | Relative path starting with `images/`     | Path to locally stored image                                         |
| `imageAlt`    | `string` | **Yes**  | Non-empty, descriptive for screen readers | Accessible image description                                         |
| `imageCredit` | `string` | **Yes**  | Attribution string                        | Image source attribution                                             |
| `sourceUrl`   | `string` | **Yes**  | Valid URL (http/https)                    | Reference URL for fact verification                                  |
| `sourceLabel` | `string` | **Yes**  | Non-empty string                          | Human-readable source name, e.g., "ITU Case Study"                   |

**State transitions**: N/A (read-only data)

**Validation function**: `validateEventData(event)` in `js/validator.js`

---

## JSON Schema Reference

See [contracts/data-schema.json](contracts/data-schema.json) for the formal JSON Schema definition.

---

## Example Data Structure

```json
{
  "meta": {
    "title": "History of the Internet in Egypt (1998–Present)",
    "author": "CM1040 Student",
    "lastUpdated": "2026-02-20",
    "version": "1.0.0"
  },
  "eras": [
    {
      "id": "dialup",
      "label": "The Dial-Up Era",
      "dateRange": "1998–2003",
      "summary": "Egypt's internet journey began with the corporatisation of Telecom Egypt and the creation of MCIT, culminating in the revolutionary Free Internet Model that made access affordable for millions.",
      "events": [
        {
          "id": "telecom-egypt-1998",
          "dateRange": "1998",
          "title": "Corporatisation of Telecom Egypt",
          "description": "Under Telecommunications Law No. 19 of 1998, the Arab Republic of Egypt National Telecommunications Organisation (ARENTO) was restructured and renamed Telecom Egypt, separating operational functions from regulatory oversight and setting the stage for eventual privatisation.",
          "imageUrl": "images/events/telecom-egypt-hq.jpg",
          "imageAlt": "Telecom Egypt headquarters building in Cairo",
          "imageCredit": "State Information Service, Egypt",
          "sourceUrl": "https://sis.gov.eg/en/egypt/economy/egyptian-economy-sectors/communication-and-information-technology/",
          "sourceLabel": "State Information Service, Egypt"
        },
        {
          "id": "mcit-creation-1999",
          "dateRange": "October 1999",
          "title": "Creation of MCIT",
          "description": "The Ministry of Communications and Information Technology (MCIT) was established under Minister Ahmed Nazif, signalling Egypt's commitment to ICT as a national development priority. Within four years, internet users rose from 300,000 to 2.5 million.",
          "imageUrl": "images/events/mcit-building.jpg",
          "imageAlt": "Ministry of Communications and Information Technology building in Smart Village, Cairo",
          "imageCredit": "MCIT Egypt",
          "sourceUrl": "https://www.itu.int/itunews/manager/display.asp?ext=html&ipage=egypt&issue=03&lang=en&year=2004",
          "sourceLabel": "ITU News — Building the Egyptian Information Society"
        }
      ]
    },
    {
      "id": "broadband",
      "label": "The Broadband Era",
      "dateRange": "2004–2011",
      "summary": "Egypt transitioned from dial-up to ADSL broadband, became a strategic submarine cable hub, and experienced dramatic internet growth — until the unprecedented January 2011 internet shutdown.",
      "events": []
    },
    {
      "id": "mobile-digital",
      "label": "Mobile Web & Digital Egypt",
      "dateRange": "2012–Present",
      "summary": "Post-revolution Egypt embraced mobile broadband, launched 4G/LTE services, enacted cybersecurity legislation, and is now pursuing the 'Digital Egypt' vision with fibre-to-the-home and 5G deployment.",
      "events": []
    }
  ]
}
```

---

## Planned Event Distribution

| Era              | ID               | Event Count | Events                                                                                                                                                                                                                                                              |
| ---------------- | ---------------- | ----------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| Dial-Up          | `dialup`         | 6           | Telecom Egypt corporatisation (1998), MCIT creation (1999), Internet cafés & ISP boom (1999–2001), Telecom Regulation Law (2003), Free Internet Model (2002), Internet reaches 5% penetration (2003–2004)                                                           |
| Broadband        | `broadband`      | 7           | ADSL launch & Broadband Initiative (2004), "PC for Every Home" (2004–2006), Submarine cable upgrades (2005–2008), Rising penetration to 24% (2008–2010), Social media & political organising (2009–2011), January 2011 internet shutdown, Post-shutdown restoration |
| Mobile & Digital | `mobile-digital` | 7           | Post-revolution renaissance (2012–2014), 4G/LTE rollout (2017), Cybercrime Law 175 (2018), Digital Egypt strategy (2018–2023), FTTH expansion (2020–2025), 5G trials & licensing (2021–2025), Internet reaches 82% / SEA-ME-WE-6 (2025)                             |

**Total**: 20 events across 3 eras (exceeds the minimum 18 required by FR-001)

---

## Validation Rules Summary

### Era-Level Validation (`validateEraData`)

```
REQUIRED fields: id, label, dateRange, summary, events
TYPE checks:
  - id: typeof === 'string' && ['dialup', 'broadband', 'mobile-digital'].includes(id)
  - label: typeof === 'string' && label.trim().length > 0
  - dateRange: typeof === 'string' && dateRange.trim().length > 0
  - summary: typeof === 'string' && summary.trim().length > 0
  - events: Array.isArray(events)
```

### Event-Level Validation (`validateEventData`)

```
REQUIRED fields: id, dateRange, title, description, imageUrl, imageAlt, imageCredit, sourceUrl, sourceLabel
TYPE checks:
  - All fields: typeof === 'string' && field.trim().length > 0
  - imageUrl: must start with 'images/'
  - sourceUrl: must start with 'http://' or 'https://'
```

### Error Response Types

| Severity | Trigger                          | UI                             | Console           |
| -------- | -------------------------------- | ------------------------------ | ----------------- |
| FATAL    | JSON parse failure or HTTP error | Red full-page error banner     | `console.error()` |
| WARNING  | Missing/invalid field on event   | Amber per-event warning banner | `console.warn()`  |
| INFO     | Empty events array               | "No events found" message      | `console.info()`  |
