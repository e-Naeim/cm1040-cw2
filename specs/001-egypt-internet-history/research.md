# Research: CM1040 — History of the Internet in Egypt (1998–Present)

**Feature**: 001-egypt-internet-history  
**Date**: 2026-02-20  
**Status**: Complete  
**Purpose**: Resolve all NEEDS CLARIFICATION items, document technology best practices, and consolidate historical research findings with verified sources.

---

## Table of Contents

1. [Historical Research Findings](#1-historical-research-findings)
2. [Technology Decisions](#2-technology-decisions)
3. [Design & UX Decisions](#3-design--ux-decisions)
4. [Integration Patterns](#4-integration-patterns)
5. [Source Registry](#5-source-registry)

---

## 1. Historical Research Findings

### 1.1 Era 1 — Dial-Up Era (1998–2003)

#### Event 1: Corporatisation of Telecom Egypt (1998)

- **Decision**: Include as founding milestone of Egypt's modern telecom sector.
- **Rationale**: In 1998, under Telecommunications Law No. 19, the Arab Republic of Egypt National Telecommunications Organisation (ARENTO) — which had been the sole provider of public telecom services since 1854 — was restructured and renamed **Telecom Egypt** (TE). This corporatisation separated operational functions from regulatory oversight and was a prerequisite for eventual privatisation. By 1998, Egypt had approximately 6.4 million fixed telephone lines.
- **Alternatives considered**: Starting at 1993 (when IDSC/RITSEC first connected Egypt to the internet via academic networks). Rejected because the spec mandates 1998 as the start year and the corporatisation is the pivotal structural reform.
- **Sources**:
  - State Information Service, Egypt — "Communication and Information Technology" (https://sis.gov.eg/en/egypt/economy/egyptian-economy-sectors/communication-and-information-technology/)
  - Telecom Egypt official history (https://te.eg — History section)
  - ITU Egypt Case Study, Tim Kelly, 2001 (https://www.itu.int/osg/csd/wtpf/wtpf2001/casestudies/egypt.pdf)

#### Event 2: Creation of MCIT (October 1999)

- **Decision**: Include as key institutional milestone.
- **Rationale**: The Ministry of Communications and Information Technology (MCIT) was established in October 1999 under Minister Ahmed Nazif, signalling Egypt's commitment to ICT as a development priority. Between October 1999 and October 2003, fixed lines grew from 6.4 million to 11.3 million, mobile subscribers soared from 654,000 to 5.5 million, internet users rose from 300,000 to 2.5 million, and international internet capacity jumped from 20 Mbit/s to 925 Mbit/s.
- **Alternatives considered**: Focusing on NTRA (National Telecom Regulatory Authority) creation instead. Rejected because MCIT was the umbrella body and NTRA was empowered later by Law No. 10/2003.
- **Sources**:
  - ITU News, "Building the Egyptian Information Society" by Ahmed Nazif, 2004 (https://www.itu.int/itunews/manager/display.asp?ext=html&ipage=egypt&issue=03&lang=en&year=2004)
  - ITU Egypt Case Study (https://www.itu.int/ITU-D/ict/cs/egypt/egypt.html)
  - Grokipedia — Ministry of Communications and Information Technology (Egypt) (https://grokipedia.com/page/Ministry_of_Communications_and_Information_Technology_(Egypt))

#### Event 3: Early Internet Cafés & ISP Boom (1999–2001)

- **Decision**: Include as a social impact milestone.
- **Rationale**: By April 2000, Egypt had approximately 1,251,000 cellular subscribers and a growing number of ISPs. Internet cafés became the primary access point for Egyptians, especially youth, as home PC penetration remained low. As of 2000, internet penetration was less than 1% of the population. The IDSC (Information and Decision Support Center) had originally brought the internet to Egypt in 1993 through the Egyptian Universities Network (EUN), but commercial ISPs began expanding rapidly after 1998.
- **Alternatives considered**: Focusing on dial-up technical specifications. Rejected because the social dimension (cafés, accessibility) is more narrative-worthy for the website audience.
- **Sources**:
  - ITU Egypt Case Study, 2001 (https://www.itu.int/osg/csd/wtpf/wtpf2001/casestudies/egypt.pdf)
  - Knowledge Maze — "The Internet's Early History in Egypt: A Conversation with Baher Esmat" (https://knowledgemaze.wordpress.com/2019/05/23/the-internets-early-history-in-egypt-a-conversation-with-baher-esmat/)
  - World Bank — Individuals using the Internet, Egypt (https://data.worldbank.org/indicator/IT.NET.USER.ZS?locations=EG)

#### Event 4: Telecom Regulation Law No. 10/2003 & NTRA Empowerment (2000–2003)

- **Decision**: Include as regulatory milestone.
- **Rationale**: The Telecommunication Regulation Law No. 10/2003 empowered the National Telecom Regulatory Authority (NTRA) as the independent regulatory body overseeing Egypt's telecom sector. This law formalised Local Loop Unbundling, allowing competitive ISPs to offer broadband. By year-end 2002, there was 1 operator providing broadband access; by year-end 2003, there were 3.
- **Sources**:
  - MCIT official site — Telecommunications/Industry (https://mcit.gov.eg/en/TeleCommunications/Industry)
  - ITU — Egypt's Broadband Market, Mahmoud Nour, TE Data, 2005 (https://www.itu.int/ITU-D/treg/Events/Seminars/GSR/GSR05/Documents/S-I-Nour_TEData.pdf)

#### Event 5: The Free Internet Model (January 2002)

- **Decision**: Include as the most impactful policy of the dial-up era.
- **Rationale**: In January 2002, MCIT brokered a landmark agreement abolishing ISP subscription fees. Users paid only the cost of a local telephone call (~20 piasters/minute, approximately $0.20–$0.25/hour). Telecom Egypt retained 30% of call revenue; the remaining 70% went to the ISP. This eliminated the barrier of ISP subscription fees and resulted in an immediate spike in internet adoption. Internet users surged from approximately 1 million to 2.5 million within a year. ISPs competed on service quality, speed, and value-add services (like instant messaging) rather than price. Wired magazine reported: "Egyptians Flock to New Net Plan" (June 2002).
- **Alternatives considered**: None — this is universally cited as the defining policy of the era.
- **Sources**:
  - Wired — "Egyptians Flock to New Net Plan," Mats Palmgren, June 2002 (https://www.wired.com/2002/06/egyptians-flock-to-new-net-plan/)
  - Techdirt — "Internet Use In Egypt Grows With Free ISPs," Mike Masnick, September 2002 (https://techdirt.com/2002/09/08/internet-use-in-egypt-grows-with-free-isps)
  - HRW — "Online Censorship in the Middle East and North Africa: Egypt," 2005 (https://www.hrw.org/reports/2005/mena1105/4.htm)

#### Event 6: Internet Penetration Reaches 5% (2003–2004)

- **Decision**: Include as closing statistical milestone for Era 1.
- **Rationale**: By 2003, Egypt had approximately 2.5 million internet users. Internet penetration reached approximately 5% by 2004 (World Bank data). International bandwidth capacity reached 925 Mbit/s. The country had over 200 licensed ISPs, though the market was consolidating. The e-readiness index was 3.19 in 2003 (UN ESCWA report).
- **Sources**:
  - World Bank — Internet users (% of population), Egypt (https://data.worldbank.org/indicator/IT.NET.USER.ZS?locations=EG)
  - UN ESCWA — "National Profile for the Information Society in Egypt," 2005 (https://www.unescwa.org/sites/default/files/inline-files/Egypt_2005-E.pdf)
  - Statista — Internet penetration in Egypt (https://www.statista.com/statistics/484939/internet-user-reach-egypt/)

---

### 1.2 Era 2 — Broadband Era (2004–2011)

#### Event 7: ADSL Commercial Launch & Broadband Initiative (2004)

- **Decision**: Include as opening milestone for the broadband era.
- **Rationale**: Egypt's broadband market was embryonic in 2002 (zero ADSL lines at April 2002). By April 2004, there were approximately 7,200 ADSL lines — 1 broadband line per 1,000 telephone lines, adding 1 new broadband user every 75 minutes. The key limiting factors were: low market awareness, high prices relative to income, and inefficient Local Loop Unbundling processes. MCIT launched the "Broadband Initiative" in 2004 to address these barriers through subsidised ADSL modems and reduced monthly fees. TE Data (Telecom Egypt's data subsidiary) led the push.
- **Sources**:
  - ITU — "Egypt's Broadband Market Development Drivers," Mahmoud Nour, TE Data, 2005 (https://www.itu.int/ITU-D/treg/Events/Seminars/GSR/GSR05/Documents/S-I-Nour_TEData.pdf)
  - ITU — "The Economic Impacts of Broadband in Egypt," 2016 (https://www.itu.int/en/ITU-D/Regional-Presence/ArabStates/Documents/events/2016/EFF/Pres/S1-Broadband%20impact%20pres%202016.pdf)

#### Event 8: "PC for Every Home" Initiative (2004–2006)

- **Decision**: Include as companion to the ADSL push.
- **Rationale**: MCIT launched the "PC for Every Home" initiative alongside the Broadband Initiative to address the low PC penetration that was capping internet growth. Subsidised PCs were bundled with ADSL subscriptions. This demand-side stimulus, combined with supply-side broadband price reductions, accelerated adoption.
- **Sources**:
  - ITU — Egypt's Broadband Market, 2005 (https://www.itu.int/ITU-D/treg/Events/Seminars/GSR/GSR05/Documents/S-I-Nour_TEData.pdf)
  - MCIT official publications

#### Event 9: Submarine Cable Upgrades — FLAG, SEA-ME-WE (2005–2008)

- **Decision**: Include as critical infrastructure milestone.
- **Rationale**: Egypt's strategic geographic position — bridging the Mediterranean and Red Sea — made it a vital submarine cable hub. Key cable systems landing in Egypt include: FLAG (Fiber-optic Link Around the Globe), SEA-ME-WE-3, SEA-ME-WE-4, and IMEWE. These cables land at two coastal points: typically a Mediterranean port (Alexandria or Port Said) and a Red Sea port (Suez or Zaytiyah), connected by terrestrial crossing routes. By 2008, Egypt was a major transit point for Europe-to-Asia internet traffic. Telecom Egypt operated and managed multiple cable landing stations, making it one of the largest subsea cable operators in the region.
- **Sources**:
  - Submarine Networks — SEA-ME-WE-6 landing information (https://www.submarinenetworks.com/en/systems/asia-europe-africa/smw6/)
  - SubCom / Telecom Egypt — SEA-ME-WE-6 press release, July 2025 (https://www.subcom.com/documents/2025/SEA-ME-WE-6_Subsea_Cable_Completes_Two_Landings_and_Crossing_Activities_in_Egypt-2JULY2025.pdf)
  - ITU Egypt broadband documentation

#### Event 10: Rising Internet Penetration (2008–2010)

- **Decision**: Include as growth trend milestone.
- **Rationale**: Internet penetration grew steadily: 5% in 2004 → 24% in 2009 (Wikipedia/World Bank data). Mobile phone subscriptions exploded, with multiple operators (Vodafone Egypt, Mobinil/Orange, Etisalat Misr) driving competition. By 2010, Egypt had approximately 20 million internet users and was one of the largest internet markets in Africa and the Arab world.
- **Sources**:
  - Wikipedia — Internet in Egypt (https://en.wikipedia.org/wiki/Internet_in_Egypt)
  - World Bank — Individuals using the Internet, Egypt (https://data.worldbank.org/indicator/IT.NET.USER.ZS?locations=EG)
  - Statista (https://www.statista.com/statistics/484939/internet-user-reach-egypt/)

#### Event 11: Social Media Adoption & Political Organising (2009–2011)

- **Decision**: Include as contextual buildup to the 2011 shutdown.
- **Rationale**: The rapid growth of Facebook and Twitter usage in Egypt — particularly among youth — set the stage for the January 2011 revolution. Social media became a tool for political organisation, with groups like the "We Are All Khaled Said" Facebook page playing a pivotal role. Egypt's Freedom House internet freedom rating at this time was "partly free."
- **Sources**:
  - Global Media Journal — "The Internet and Egypt's National Development," Naila Nabil Hamdy (https://www.globalmediajournal.com/open-access/the-internet-and-egypts-national-development.pdf)
  - GP Digital — "Egypt's Evolving Media Landscape" (https://www.gp-digital.org/wp-content/uploads/2013/10/Egypt.pdf)

#### Event 12: The January 2011 Internet Shutdown

- **Decision**: Include as the climactic event of Era 2.
- **Rationale**: On 27–28 January 2011, in an unprecedented move, the Egyptian government ordered the near-complete shutdown of internet access within Egypt. At 12:34 AM local time (Cairo), five major ISPs — Telecom Egypt, Raya, Link Egypt, Etisalat Misr, and Internet Egypt — simultaneously withdrew virtually all BGP routes within a 20-minute window. According to Renesys (internet monitoring firm): approximately 3,500 individual BGP routes were withdrawn, leaving no valid paths for global traffic to reach Egypt. BGPmon analysis confirmed 88% of the "Egyptian Internet" went offline. Only Noor Data Network (used by the Egyptian Stock Exchange) initially remained connected. Mobile phone networks (including Vodafone) were also shut down. Key technical details:
  - The shutdown was executed via phone calls to ISP operators, not via technical infrastructure.
  - Fibre-optic transit routes through Egypt (connecting Europe to Asia) remained operational — only Egyptian-destined traffic was blocked.
  - The internet was restored on 2 February 2011 after 5 days of blackout.
  - This was described as "an action unprecedented in Internet history" by Renesys.
- **Sources**:
  - Scientific American — "How Was Egypt's Internet Access Shut Off?" Larry Greenemeier, 28 Jan 2011 (https://www.scientificamerican.com/article/egypt-internet-mubarak/)
  - Wired — "Egypt Shut Down Its Net With a Series of Phone Calls," 28 Jan 2011 (https://www.wired.com/2011/01/egypt-isp-shutdown/)
  - BGPmon — "Internet in Egypt offline," Andree Toonk, 28 Jan 2011 (https://www.bgpmon.net/egypt-offline/)
  - Ars Technica — "Amidst chaos and riots, Egypt turns off the Internet," 28 Jan 2011 (https://arstechnica.com/tech-policy/2011/01/amidst-chaos-and-riots-egypt-turns-off-the-internet/)
  - BBC News — "Egypt severs internet connection amid growing unrest," 28 Jan 2011 (https://www.bbc.com/news/technology-12306041)
  - Al Jazeera — "When Egypt turned off the internet," 28 Jan 2011 (https://www.aljazeera.com/news/2011/1/28/when-egypt-turned-off-the-internet)
  - CAIDA — "Analysis of Country-wide Internet Outages Caused by Censorship," 2011 (https://www.caida.org/catalog/papers/2011_outages_censorship/outages_censorship.pdf)
  - TIME — "How Egypt Cut Off the Internet," 28 Jan 2011 (https://techland.time.com/2011/01/28/how-egypt-cut-off-the-internet/)

---

### 1.3 Era 3 — Mobile Web & Digital Egypt (2012–Present)

#### Event 13: Post-Revolution Internet Renaissance (2012–2014)

- **Decision**: Include as recovery milestone.
- **Rationale**: After the revolution, internet access was quickly restored (2 Feb 2011). Mobile broadband became the primary growth driver. Internet penetration rose from ~24% in 2011 to ~33.9% in 2014, ~54.6% in 2014 (Statista data). Freedom House downgraded Egypt's internet freedom rating from "partly free" to "not free" in 2015. Government censorship and surveillance increased following the 2013 overthrow of Mohamed Morsi.
- **Sources**:
  - Wikipedia — Internet in Egypt (https://en.wikipedia.org/wiki/Internet_in_Egypt)
  - Statista — Internet penetration in Egypt (https://www.statista.com/statistics/484939/internet-user-reach-egypt/)

#### Event 14: 4G/LTE Rollout (2017)

- **Decision**: Include as major technology milestone.
- **Rationale**: Egypt's 4G LTE services were commercially launched in 2017 by all four mobile operators: Vodafone Egypt, Orange Egypt, Etisalat Misr, and WE (Telecom Egypt's mobile brand, launched in September 2017). WE's launch made Telecom Egypt a "total telecom operator" for the first time, offering both fixed and mobile services. Internet penetration reached 45% by 2017.
- **Sources**:
  - Statista — Internet penetration: 45% in 2017 (https://www.statista.com/statistics/484939/internet-user-reach-egypt/)
  - MCIT indicators (https://mcit.gov.eg/en/Indicators)
  - Telecom Egypt investor relations (https://www.ir.te.eg/)

#### Event 15: Cybercrime Law No. 175 of 2018

- **Decision**: Include as legislative milestone.
- **Rationale**: Law No. 175 of 2018 (the "Information Technology Crimes Law" / "Anti-Cybercrime Law") was Egypt's principal legislation for combating cybercrimes. It defines and penalises hacking, unauthorised access, data breaches, and online fraud. It imposes obligations on service providers to retain data, protect user information, and cooperate with authorities. The law was criticised by human rights organisations for enabling surveillance and censorship — the government used it to block over 500 websites including news outlets.
- **Sources**:
  - Andersen Egypt — Translation of Law No. 175 of 2018 (https://eg.andersen.com/translation-law-175-2018/)
  - Media Ownership Monitor Egypt — Technology section (https://egypt.mom-gmr.org/en/context/technology/)
  - National Cybersecurity Strategy, Egypt, 2017–2021 (https://www.itu.int/en/ITU-D/Cybersecurity/Documents/National_Strategies_Repository/EgyptNational%20Cybersecurity%20Strategy-English%20version-18%20Nov%202018.pdf)

#### Event 16: "Digital Egypt" Strategy & E-Government (2018–2023)

- **Decision**: Include as transformation milestone.
- **Rationale**: The "Digital Egypt" initiative, spearheaded by MCIT under Minister Amr Talaat (appointed June 2018), encompasses four pillars: advanced infrastructure (5G, fibre, data centres), digitised public services (e-government, e-health, e-education), financial inclusion (digital payments, fintech), and innovation/skills (IT training, startup support). The Digital Egypt Portal provides over 130 online government services. Egypt's digital exports reached $7.4 billion over seven years (2018–2025), a 124% increase from $3.3 billion. The ICT sector became the fastest-growing sector in the economy, with 14–16% annual growth. ICT contribution to GDP rose from 3.2% to 6%.
- **Sources**:
  - AEDIC — "Digital Egypt 2030" (https://aedic.eu/en/non-categorised/digital-egypt-2030-the-strategy-that-transforms-legacy-into-a-global-technology-hub/)
  - Daily News Egypt — "Egypt's digital exports reach $7.4bn," Dec 2025 (https://www.dailynewsegypt.com/2025/12/22/egypts-digital-exports-reach-7-4bn-over-seven-years-communications-minister/)
  - ITU — "Egypt's digital transformation and collaborative regulation," 2023 (https://digitalregulation.org/wp-content/uploads/22-00666_R3_Egypts-digital-transformation-and-collaborative-regulation_E-1.pdf)

#### Event 17: Fibre-to-the-Home (FTTH) Expansion (2020–2025)

- **Decision**: Include as infrastructure milestone.
- **Rationale**: Egypt has been aggressively deploying fibre-optic infrastructure under the MCIT strategy. In mid-2024, Telecom Egypt and Hungary's 4iG Group formed a $600 million, ten-year joint venture to pass 6 million households with wholesale FTTH. The "Haya Karima" (Decent Life) rural development initiative aims to connect 9.3 million village buildings to fibre. By 2030, MCIT aims for near-universal fibre coverage, replacing copper. Fixed broadband median speed reached 76.7 Mbps by early 2025. VDSL and FTTH are now widely available.
- **Sources**:
  - TS2 Tech — "Egypt's Internet Revolution: Fiber Frenzy, 5G Dreams," March 2025 (https://ts2.tech/en/egypts-internet-revolution-fiber-frenzy-5g-dreams-and-a-satellite-showdown/)
  - Wikipedia — Internet in Egypt (https://en.wikipedia.org/wiki/Internet_in_Egypt)

#### Event 18: 5G Trials & Licensing (2021–2025)

- **Decision**: Include as forward-looking milestone.
- **Rationale**: The NTRA auctioned the 2600 MHz band in late 2020 for 5G, but full licenses were not immediately issued. Telecom Egypt secured the first 5G spectrum license in 2024 for $150 million. As of early 2025, mobile data median speed was approximately 25 Mbps via 3G/4G. 5G commercial deployment is expected to begin in 2025–2026.
- **Sources**:
  - TS2 Tech — "Egypt's Internet Revolution," March 2025 (https://ts2.tech/en/egypts-internet-revolution-fiber-frenzy-5g-dreams-and-a-satellite-showdown/)
  - MCIT indicators (https://mcit.gov.eg/en/Indicators)

#### Event 19: Internet Penetration Reaches 82% (2025)

- **Decision**: Include as closing statistical milestone for Era 3.
- **Rationale**: As of 2025, Egypt's internet penetration rate reached 81.9%, with approximately 96 million internet users. There were 116 million cellular mobile connections active. Outsourcing exports doubled from $2.4 billion in 2022 to $4.8 billion in 2025, with 240 companies in the outsourcing industry. The number of ICT service delivery centres grew to over 270 nationwide.
- **Sources**:
  - Statista — Internet penetration: 81.9% in 2025 (https://www.statista.com/statistics/484939/internet-user-reach-egypt/)
  - DataReportal — Digital 2025: Egypt (https://datareportal.com/reports/digital-2025-egypt)
  - Daily News Egypt — "Egypt's digital exports," Dec 2025 (https://www.dailynewsegypt.com/2025/12/22/egypts-digital-exports-reach-7-4bn-over-seven-years-communications-minister/)
  - US Trade.gov — Egypt ICT Commercial Guide (https://www.trade.gov/country-commercial-guides/egypt-information-and-communications-technology-and-digital-economy)

#### Event 20: SEA-ME-WE-6 Cable Landings in Egypt (July 2025)

- **Decision**: Include as the latest infrastructure milestone.
- **Rationale**: In July 2025, Telecom Egypt and SubCom announced the successful completion of two landings of the SEA-ME-WE-6 (Southeast Asia–Middle East–Western Europe 6) submarine cable system in Egypt: Port Said (Mediterranean) and Ras Ghareb (Red Sea). The 21,700 km cable connects Singapore to Marseille, France, via 17 landing points across 16 consortium members (including Microsoft, China Unicom, Orange, Singtel). This is the sixth generation of the SEA-ME-WE cable family and significantly enhances Egypt's role as a global connectivity hub between Africa, Asia, and Europe.
- **Sources**:
  - SubCom / Telecom Egypt press release, 2 July 2025 (https://www.subcom.com/documents/2025/SEA-ME-WE-6_Subsea_Cable_Completes_Two_Landings_and_Crossing_Activities_in_Egypt-2JULY2025.pdf)
  - Developing Telecoms — 3 July 2025 (https://developingtelecoms.com/telecom-technology/optical-fixed-networks/18721-telecom-egypt-completes-its-two-landing-points-for-sea-me-we-6.html)
  - Submarine Networks — 3 July 2025 (https://www.submarinenetworks.com/en/systems/asia-europe-africa/smw6/sea-me-we-6-completes-its-two-landings-and-crossing-activities-in-egypt)

---

## 2. Technology Decisions

### 2.1 Template Engine Approach

- **Decision**: Use JavaScript ES6 template literals as the template engine.
- **Rationale**: The CM1040 module teaches template engines for converting JSON data to HTML. Template literals (`${expression}`) are the simplest vanilla JS approach — no external library needed. Each page will have template functions (e.g., `renderTimelineCard(era)`, `renderEventCard(event)`) that accept a data object and return an HTML string. The innerHTML or `insertAdjacentHTML` method will inject the rendered HTML into the DOM.
- **Alternatives considered**: (1) Handlebars.js — rejected because the constitution mandates "vanilla JS only, no frameworks"; (2) `<template>` elements with `cloneNode` — viable but less flexible for dynamic content; (3) `document.createElement` chains — too verbose and harder to read.
- **Best practices**:
  - Sanitise any user-facing data (though in this project, data is author-controlled JSON)
  - Use semantic HTML in templates (`<article>`, `<section>`, `<figure>`, `<time>`)
  - Keep template functions pure — accept data, return string, no side effects
  - Separate rendering concerns: `app.js` orchestrates, template functions render

### 2.2 JSON Data Validation

- **Decision**: Implement a custom `validator.js` module with `validateEraData(era)` and `validateEventData(event)` functions.
- **Rationale**: The spec requires checking required fields before rendering. Each function will verify the presence and type of required fields, returning an array of error objects. The validator integrates between the `fetch()` response and the template engine — data passes through validation before rendering.
- **Validation strategy**:
  - `validateEraData(era)` checks: `id` (string), `label` (string), `dateRange` (string), `summary` (string), `events` (array)
  - `validateEventData(event)` checks: `id` (string), `dateRange` (string), `title` (string), `description` (string), `imageUrl` (string), `imageAlt` (string), `imageCredit` (string), `sourceUrl` (string), `sourceLabel` (string)
  - If a field is missing or wrong type → log warning + render amber warning banner for that event
  - If JSON parse fails entirely → render red error banner as full-page fallback
  - If HTTP fetch fails (404, network error) → render "Timeline data is currently unavailable" fallback
- **Alternatives considered**: (1) JSON Schema with Ajv library — rejected (no external libraries per constitution); (2) TypeScript interfaces — rejected (vanilla JS only).

### 2.3 Fetch API Usage (REST-style)

- **Decision**: Use the Fetch API (`fetch()`) to load `data/data.json` over HTTP.
- **Rationale**: The coursework brief explicitly states: "Use VS Code Live Server so JavaScript can access JSON data via HTTP." Using `fetch()` simulates a REST API data source (extension marks). The same pattern would work if we later added an actual REST server.
- **Implementation pattern**:
  ```javascript
  fetch("data/data.json")
    .then((response) => {
      if (!response.ok) throw new Error(`HTTP ${response.status}`);
      return response.json();
    })
    .then((data) => {
      // Validate and render
    })
    .catch((error) => {
      // Show fallback error UI
    });
  ```
- **Alternatives considered**: (1) XMLHttpRequest — viable but older and more verbose; (2) Direct `<script>` tag with JSON — wouldn't earn extension marks for HTTP-based data loading.

### 2.4 CSS Responsive Strategy

- **Decision**: Use CSS media queries with three breakpoints — no CSS frameworks.
- **Rationale**: Constitution mandates "no CSS frameworks." Three breakpoints match the spec:
  - Desktop: `≥ 1024px` — full multi-column layouts, horizontal nav, alternating timeline cards
  - Tablet: `768px–1023px` — transitional layout, 2-column where appropriate
  - Mobile: `≤ 767px` — single-column stacked layout, hamburger nav menu
- **Best practices**:
  - Mobile-first approach (base styles are mobile, media queries add complexity for larger screens)
  - Use `rem`/`em` for spacing, `%` or `clamp()` for widths
  - Use CSS Grid for page layout, Flexbox for component layouts
  - All images use `max-width: 100%` for responsive scaling
  - `box-sizing: border-box` globally

### 2.5 CSS Animations & Intersection Observer

- **Decision**: Use CSS transitions triggered by JavaScript Intersection Observer for scroll-based fade-in effects.
- **Rationale**: The spec requires: (a) cards fade in on scroll, (b) hover lift/shadow effects, (c) smooth scrolling. Using `prefers-reduced-motion` media query ensures WCAG compliance — animations are disabled for users who prefer reduced motion.
- **Implementation pattern**:
  - Cards start with `opacity: 0; transform: translateY(20px)` via a `.hidden` class
  - Intersection Observer adds `.visible` class → CSS transition applies `opacity: 1; transform: translateY(0)`
  - Hover effects use `transition: transform 0.3s, box-shadow 0.3s`
  - `html { scroll-behavior: smooth }` for anchor link scrolling
  - `@media (prefers-reduced-motion: reduce) { *, *::before, *::after { animation-duration: 0.01ms !important; transition-duration: 0.01ms !important; } }`
- **Alternatives considered**: (1) CSS `@keyframes` animations — less controllable for scroll-trigger; (2) GSAP — rejected (no libraries per constitution).

### 2.6 Font Loading Strategy

- **Decision**: Use Google Fonts CDN for Cairo font with `<link>` preconnect pattern.
- **Rationale**: The spec mandates Cairo (Google Fonts) for all text. Using `<link>` tags with `preconnect` hints is the recommended loading approach (faster than `@import`). Load weights 400 (regular), 600 (semibold), 700 (bold) for body text and headings. Use `font-display: swap` to prevent invisible text during loading.
- **Implementation**:
  ```html
  <link rel="preconnect" href="https://fonts.googleapis.com" />
  <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin />
  <link
    href="https://fonts.googleapis.com/css2?family=Cairo:wght@400;600;700&display=swap"
    rel="stylesheet"
  />
  ```
- **Sources**:
  - Google Fonts — Cairo specimen (https://fonts.google.com/specimen/Cairo)
  - Google Fonts technical considerations (https://developers.google.com/fonts/docs/technical_considerations)
  - web.dev — "Best practices for fonts" (https://web.dev/articles/font-best-practices)

---

## 3. Design & UX Decisions

### 3.1 Colour Palette

- **Decision**: Egyptian National flag-inspired colour scheme.
- **Rationale**: The spec mandates this palette. All text/background combinations must meet WCAG AA contrast ratios (≥ 4.5:1 normal text, ≥ 3:1 large text).

| Role          | Colour         | Hex       | Contrast on White          | Contrast on Black  |
| ------------- | -------------- | --------- | -------------------------- | ------------------ |
| Primary (Red) | Philippine Red | `#C8102E` | 5.6:1 ✅                   | 3.7:1 (large only) |
| Background    | White          | `#FFFFFF` | —                          | 21:1 ✅            |
| Text          | Black          | `#000000` | 21:1 ✅                    | —                  |
| Accent (Gold) | Eagle Gold     | `#C09F5F` | 2.5:1 ❌ (decorative only) | 8.3:1 ✅           |

- **Usage rules**:
  - Body text: black on white (`#000000` on `#FFFFFF`) — 21:1 ✅
  - Headings: dark red on white (`#C8102E` on `#FFFFFF`) — 5.6:1 ✅
  - Links/CTAs: red on white with underline for accessibility
  - Gold used as decorative accent only (borders, icons, badges) — never for text on white backgrounds
  - Nav bar: dark background (black or very dark grey) with white text
  - Warning banners: amber/gold with black text
  - Error banners: red with white text

- **Sources**:
  - FlagColorCodes — Egypt (https://www.flagcolorcodes.com/egypt)
  - SchemeColor — Egypt Flag Colors (https://www.schemecolor.com/egypt-flag-colors.php)

### 3.2 Typography

- **Decision**: Cairo (Google Fonts) for all text — headings and body.
- **Rationale**: Cairo is an Arabic-inspired geometric sans-serif designed by Mohamed Gaber at Accademia di Belle Arti di Urbino. It supports both Latin and Arabic scripts, making it culturally appropriate for an Egyptian-themed website. The About page must include a design note explaining this intentional font choice.
- **Type scale**:
  - `<h1>`: 2.5rem (40px), weight 700
  - `<h2>`: 2rem (32px), weight 700
  - `<h3>`: 1.5rem (24px), weight 600
  - `<h4>`: 1.25rem (20px), weight 600
  - Body: 1rem (16px), weight 400, line-height 1.6
  - Small: 0.875rem (14px)

### 3.3 Page Layouts

- **Home page (`index.html`)**:
  - Hero section: full-width, large title left, animated Egyptian flag backdrop right, floating stats card, benefit badges row
  - Timeline section: vertical timeline with alternating left/right era cards along central line
  - Each era card: title, date range, summary, thumbnail image, "Read more" link

- **Era pages (`era1.html`, `era2.html`, `era3.html`)**:
  - Header with era title, date range, and era summary
  - Stacked full-width horizontal event cards (image left, text right)
  - Each card: title, date, description, source citation, image with alt + credit
  - "Back to Timeline" button in sticky header

- **About page (`about.html`)**:
  - Project overview paragraph
  - Design notes section (Cairo font choice, colour palette rationale)
  - Media bibliography table (image, source, licence)
  - Full reference list
  - University/course attribution

### 3.4 Navigation Pattern

- **Decision**: Sticky top navbar with hamburger on mobile.
- **Desktop**: Fixed horizontal nav with links to all 5 pages. Background becomes opaque on scroll.
- **Mobile (≤ 768px)**: Hamburger icon toggles a slide-down/overlay menu via JavaScript. Links stack vertically.
- **Footer**: 3-column layout: col 1 = nav links, col 2 = project blurb + UoL/CM1040 attribution, col 3 = "Sources & Credits" link. Stacks to single column on mobile.

---

## 4. Integration Patterns

### 4.1 Data Flow Architecture

```
data/data.json
       │
       ▼
  fetch() via HTTP    ← served by VS Code Live Server
       │
       ▼
  JSON.parse()        ← catches syntax errors → red error banner
       │
       ▼
  validateEraData()   ← checks era-level fields
  validateEventData() ← checks event-level fields
       │
       ▼
  Template Engine     ← template literal functions
       │
       ▼
  DOM Insertion       ← innerHTML / insertAdjacentHTML
       │
       ▼
  Intersection Observer ← attaches scroll-triggered animations
```

### 4.2 Page-Specific Data Filtering

- `index.html`: Renders all eras (top-level era objects → timeline cards)
- `era1.html`: Filters for `era.id === "dialup"` → renders all nested events
- `era2.html`: Filters for `era.id === "broadband"` → renders all nested events
- `era3.html`: Filters for `era.id === "mobile-digital"` → renders all nested events
- `about.html`: No dynamic data rendering (static content) — or optionally renders bibliography from a separate JSON array

### 4.3 Error Handling Strategy

| Scenario                        | Detection                            | UI Response                                              | Console                                                 |
| ------------------------------- | ------------------------------------ | -------------------------------------------------------- | ------------------------------------------------------- |
| JSON syntax error               | `response.json()` throws             | Red error banner: "Unable to load timeline data"         | `console.error(error)`                                  |
| HTTP 404 / network error        | `fetch()` rejects or `!response.ok`  | Red error banner: "Timeline data currently unavailable"  | `console.error(error)`                                  |
| Missing required field on event | `validateEventData()` returns errors | Amber warning banner for that event                      | `console.warn("Validation Error: Event at index N...")` |
| Missing required field on era   | `validateEraData()` returns errors   | Amber warning banner for that era                        | `console.warn("Validation Error: Era...")`              |
| Empty events array for era      | `era.events.length === 0`            | "No events found for this era" message                   | `console.info(...)`                                     |
| Broken image URL                | `<img onerror>` handler              | Swap to placeholder image                                | `console.warn("Broken image: " + url)`                  |
| JavaScript disabled             | `<noscript>` tag                     | Banner: "JavaScript is required to view dynamic content" | N/A                                                     |

### 4.4 Accessibility Integration

- **Semantic HTML5**: `<header>`, `<nav>`, `<main>`, `<article>`, `<section>`, `<footer>`, `<figure>`, `<figcaption>`, `<time>`
- **ARIA landmarks**: `role="navigation"`, `role="main"`, `aria-label` on nav elements, `aria-expanded` on hamburger button
- **Images**: All `<img>` tags get `alt` from `imageAlt` field in `data.json`; `onerror` fallback to placeholder
- **Heading hierarchy**: One `<h1>` per page, logical `<h2>` → `<h3>` → `<h4>` flow
- **Colour contrast**: All combinations verified against WCAG AA (see §3.1)
- **Keyboard navigation**: All interactive elements focusable, visible focus indicators
- **Motion**: `prefers-reduced-motion` media query disables animations

### 4.5 Testing Tools Integration

| Tool                                    | Purpose                                  | When      |
| --------------------------------------- | ---------------------------------------- | --------- |
| W3C Markup Validator (validator.w3.org) | HTML validation — zero errors target     | Stage 4   |
| Google Lighthouse (Chrome DevTools)     | Performance, accessibility, SEO auditing | Stage 4   |
| WAVE (WebAIM)                           | Detailed accessibility analysis          | Stage 4   |
| VS Code Live Server                     | Local HTTP serving for development       | Stage 3   |
| Browser DevTools                        | Responsive testing, console debugging    | Stage 3–4 |

---

## 5. Source Registry

All sources referenced in this document, organised alphabetically by publisher/author:

| #   | Source                                                             | URL                                                                                                                                                                | Used For                   |
| --- | ------------------------------------------------------------------ | ------------------------------------------------------------------------------------------------------------------------------------------------------------------ | -------------------------- |
| 1   | AEDIC — "Digital Egypt 2030"                                       | https://aedic.eu/en/non-categorised/digital-egypt-2030-the-strategy-that-transforms-legacy-into-a-global-technology-hub/                                           | Digital Egypt strategy     |
| 2   | Al Jazeera — "When Egypt turned off the internet"                  | https://www.aljazeera.com/news/2011/1/28/when-egypt-turned-off-the-internet                                                                                        | 2011 shutdown              |
| 3   | Andersen Egypt — Law No. 175 of 2018 translation                   | https://eg.andersen.com/translation-law-175-2018/                                                                                                                  | Cybercrime law             |
| 4   | Ars Technica — "Egypt turns off the Internet"                      | https://arstechnica.com/tech-policy/2011/01/amidst-chaos-and-riots-egypt-turns-off-the-internet/                                                                   | 2011 shutdown              |
| 5   | BBC News — "Egypt severs internet connection"                      | https://www.bbc.com/news/technology-12306041                                                                                                                       | 2011 shutdown              |
| 6   | BGPmon — "Internet in Egypt offline"                               | https://www.bgpmon.net/egypt-offline/                                                                                                                              | 2011 shutdown BGP analysis |
| 7   | CAIDA — "Analysis of Country-wide Internet Outages"                | https://www.caida.org/catalog/papers/2011_outages_censorship/outages_censorship.pdf                                                                                | 2011 shutdown technical    |
| 8   | Daily News Egypt — "Egypt's digital exports"                       | https://www.dailynewsegypt.com/2025/12/22/egypts-digital-exports-reach-7-4bn-over-seven-years-communications-minister/                                             | Digital economy stats      |
| 9   | DataReportal — "Digital 2025: Egypt"                               | https://datareportal.com/reports/digital-2025-egypt                                                                                                                | 2025 digital stats         |
| 10  | Developing Telecoms — SEA-ME-WE-6                                  | https://developingtelecoms.com/telecom-technology/optical-fixed-networks/18721-telecom-egypt-completes-its-two-landing-points-for-sea-me-we-6.html                 | Submarine cables           |
| 11  | FlagColorCodes — Egypt                                             | https://www.flagcolorcodes.com/egypt                                                                                                                               | Colour palette             |
| 12  | Global Media Journal — "Internet and Egypt's National Development" | https://www.globalmediajournal.com/open-access/the-internet-and-egypts-national-development.pdf                                                                    | Social media & politics    |
| 13  | Google Fonts — Cairo specimen                                      | https://fonts.google.com/specimen/Cairo                                                                                                                            | Font details               |
| 14  | GP Digital — "Egypt's Evolving Media Landscape"                    | https://www.gp-digital.org/wp-content/uploads/2013/10/Egypt.pdf                                                                                                    | Media evolution            |
| 15  | Grokipedia — MCIT Egypt                                            | https://grokipedia.com/page/Ministry_of_Communications_and_Information_Technology_(Egypt)                                                                          | MCIT details               |
| 16  | HRW — "Online Censorship: Egypt"                                   | https://www.hrw.org/reports/2005/mena1105/4.htm                                                                                                                    | Free Internet Model        |
| 17  | ITU — Egypt broadband market, 2005                                 | https://www.itu.int/ITU-D/treg/Events/Seminars/GSR/GSR05/Documents/S-I-Nour_TEData.pdf                                                                             | ADSL growth                |
| 18  | ITU — Egypt case study, 2001                                       | https://www.itu.int/osg/csd/wtpf/wtpf2001/casestudies/egypt.pdf                                                                                                    | Early internet             |
| 19  | ITU — Egypt digital transformation, 2023                           | https://digitalregulation.org/wp-content/uploads/22-00666_R3_Egypts-digital-transformation-and-collaborative-regulation_E-1.pdf                                    | Digital regulation         |
| 20  | ITU — Egypt ICT case studies                                       | https://www.itu.int/ITU-D/ict/cs/egypt/egypt.html                                                                                                                  | Telecom overview           |
| 21  | ITU — "Spotlight on Egypt," Ahmed Nazif, 2004                      | https://www.itu.int/itunews/manager/display.asp?ext=html&ipage=egypt&issue=03&lang=en&year=2004                                                                    | MCIT establishment         |
| 22  | ITU — Broadband economic impacts, 2016                             | https://www.itu.int/en/ITU-D/Regional-Presence/ArabStates/Documents/events/2016/EFF/Pres/S1-Broadband%20impact%20pres%202016.pdf                                   | Economic analysis          |
| 23  | ITU — Cybersecurity strategy, 2018                                 | https://www.itu.int/en/ITU-D/Cybersecurity/Documents/National_Strategies_Repository/EgyptNational%20Cybersecurity%20Strategy-English%20version-18%20Nov%202018.pdf | Cybersecurity              |
| 24  | Knowledge Maze — "Internet's Early History in Egypt"               | https://knowledgemaze.wordpress.com/2019/05/23/the-internets-early-history-in-egypt-a-conversation-with-baher-esmat/                                               | Early history              |
| 25  | MCIT — Indicators                                                  | https://mcit.gov.eg/en/Indicators                                                                                                                                  | Official statistics        |
| 26  | MCIT — Telecommunications/Industry                                 | https://mcit.gov.eg/en/TeleCommunications/Industry                                                                                                                 | Telecom overview           |
| 27  | Media Ownership Monitor Egypt — Technology                         | https://egypt.mom-gmr.org/en/context/technology/                                                                                                                   | Privatisation timeline     |
| 28  | ResearchGate — "Internet in Egypt: A Tool for Development"         | https://www.researchgate.net/publication/264899038_Internet_in_Egypt_A_Tool_for_Development                                                                        | Early internet             |
| 29  | SARPN — "Egypt" (GISW 2007)                                        | https://sarpn.org/documents/d0002576/16-GISW_2007.pdf                                                                                                              | ICT development            |
| 30  | SchemeColor — Egypt flag colours                                   | https://www.schemecolor.com/egypt-flag-colors.php                                                                                                                  | Colour palette             |
| 31  | Scientific American — "How Was Egypt's Internet Shut Off?"         | https://www.scientificamerican.com/article/egypt-internet-mubarak/                                                                                                 | 2011 shutdown              |
| 32  | SIS Egypt — Communication and Information Technology               | https://sis.gov.eg/en/egypt/economy/egyptian-economy-sectors/communication-and-information-technology/                                                             | Telecom history            |
| 33  | SIS Egypt — National Cybersecurity Strategy                        | https://beta.sis.gov.eg/en/media-center/strategies/national-cybersecurity-strategy/                                                                                | Cybersecurity              |
| 34  | Statista — Internet penetration in Egypt                           | https://www.statista.com/statistics/484939/internet-user-reach-egypt/                                                                                              | Penetration data           |
| 35  | SubCom — SEA-ME-WE-6 press release                                 | https://www.subcom.com/documents/2025/SEA-ME-WE-6_Subsea_Cable_Completes_Two_Landings_and_Crossing_Activities_in_Egypt-2JULY2025.pdf                               | Submarine cables           |
| 36  | Submarine Networks — SEA-ME-WE-6                                   | https://www.submarinenetworks.com/en/systems/asia-europe-africa/smw6/                                                                                              | Submarine cables           |
| 37  | Techdirt — "Internet Use in Egypt Grows"                           | https://techdirt.com/2002/09/08/internet-use-in-egypt-grows-with-free-isps                                                                                         | Free Internet Model        |
| 38  | Telecom Egypt — IR                                                 | https://www.ir.te.eg/                                                                                                                                              | Corporate info             |
| 39  | TIME — "How Egypt Cut Off the Internet"                            | https://techland.time.com/2011/01/28/how-egypt-cut-off-the-internet/                                                                                               | 2011 shutdown              |
| 40  | TS2 Tech — "Egypt's Internet Revolution"                           | https://ts2.tech/en/egypts-internet-revolution-fiber-frenzy-5g-dreams-and-a-satellite-showdown/                                                                    | 5G & fibre                 |
| 41  | UN ESCWA — Egypt information society profile                       | https://www.unescwa.org/sites/default/files/inline-files/Egypt_2005-E.pdf                                                                                          | Early stats                |
| 42  | US Trade.gov — Egypt ICT guide                                     | https://www.trade.gov/country-commercial-guides/egypt-information-and-communications-technology-and-digital-economy                                                | ICT sector overview        |
| 43  | web.dev — "Best practices for fonts"                               | https://web.dev/articles/font-best-practices                                                                                                                       | Font loading               |
| 44  | Wikipedia — Internet in Egypt                                      | https://en.wikipedia.org/wiki/Internet_in_Egypt                                                                                                                    | General overview           |
| 45  | Wired — "Egypt Shut Down Its Net"                                  | https://www.wired.com/2011/01/egypt-isp-shutdown/                                                                                                                  | 2011 shutdown              |
| 46  | Wired — "Egyptians Flock to New Net Plan"                          | https://www.wired.com/2002/06/egyptians-flock-to-new-net-plan/                                                                                                     | Free Internet Model        |
| 47  | World Bank — Internet users, Egypt                                 | https://data.worldbank.org/indicator/IT.NET.USER.ZS?locations=EG                                                                                                   | Penetration data           |
| 48  | Google Fonts — Technical Considerations                            | https://developers.google.com/fonts/docs/technical_considerations                                                                                                  | Font loading               |
