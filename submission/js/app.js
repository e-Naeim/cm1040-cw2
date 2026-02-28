/**
 * app.js — Main Application for CM1040 Egypt Internet History Website
 *
 * This is the only JavaScript file that touches the DOM. It handles:
 *   1. Fetching and validating data from data/data.json
 *   2. Routing to page-specific render functions based on the current URL
 *   3. Rendering the home page hero section and vertical timeline
 *   4. Rendering era detail pages with event cards
 *   5. Navigation logic (scroll effects, hamburger toggle, active links)
 *   6. Scroll-based animations via IntersectionObserver
 *   7. Image error handling with placeholder fallback
 *
 * Dependencies: js/validator.js must be loaded before this file.
 *
 * @author Emad Attia
 * @version 1.0.0
 */

/* ========================================================================
 * APPLICATION INITIALISATION
 *
 * Wait for the DOM to be fully loaded before executing any logic.
 * This ensures all HTML elements are available for manipulation.
 * ======================================================================== */
document.addEventListener("DOMContentLoaded", function () {
  // Initialise navigation behaviour (scroll effects, hamburger, active links)
  initNavigation();

  // Fetch data and render the appropriate page content
  fetchData();
});

/* ========================================================================
 * DATA FETCHING & VALIDATION PIPELINE
 *
 * Fetches data/data.json via HTTP GET, validates the response using
 * the validator.js functions, and routes to the correct render function
 * based on the current page URL.
 * ======================================================================== */

/**
 * Fetches the JSON data file and orchestrates validation + rendering.
 *
 * Uses the Fetch API to load data/data.json. On success, validates each
 * era and its nested events using validateEraData() and validateEventData()
 * from validator.js. Validation warnings are logged to the console but
 * do not prevent rendering of valid data.
 *
 * On failure (network error, HTTP error, JSON parse error), renders a
 * full-page error banner in <main>.
 *
 * @async
 * @returns {void}
 */
async function fetchData() {
  try {
    // Attempt to fetch the data file from the server
    var response = await fetch("data/data.json");

    // Check for HTTP errors (404, 500, etc.)
    if (!response.ok) {
      throw new Error("HTTP " + response.status + ": Unable to load data file");
    }

    // Parse the JSON response body
    var data = await response.json();

    // Validate the top-level data structure — eras array must exist
    if (!data || !Array.isArray(data.eras)) {
      throw new Error("Invalid data structure: missing 'eras' array");
    }

    // Validate each era and its nested events, logging any issues
    var validationWarnings = [];
    for (var i = 0; i < data.eras.length; i++) {
      var era = data.eras[i];

      // Validate the era object itself
      var eraResult = validateEraData(era);
      if (!eraResult.valid) {
        // Log each era validation error as a console warning
        for (var j = 0; j < eraResult.errors.length; j++) {
          console.warn("Validation Warning: " + eraResult.errors[j]);
          validationWarnings.push(eraResult.errors[j]);
        }
      }

      // Validate each event within the era
      if (Array.isArray(era.events)) {
        for (var k = 0; k < era.events.length; k++) {
          var eventResult = validateEventData(era.events[k], k);
          if (!eventResult.valid) {
            for (var l = 0; l < eventResult.errors.length; l++) {
              console.warn("Validation Warning: " + eventResult.errors[l]);
              validationWarnings.push(eventResult.errors[l]);
            }
          }
        }
      }
    }

    // Route to the correct page-specific render function
    routeToPage(data);
  } catch (error) {
    // Log the error to the console for debugging
    console.error("Data loading error:", error.message);

    // Render a full-page error banner in <main>
    renderFatalError(
      "Unable to load timeline data. Please check the data file.",
    );
  }
}

/**
 * Determines which page the user is on and calls the appropriate
 * render function with the fetched data.
 *
 * Uses window.location.pathname to detect the current HTML page.
 * Falls back to the home page renderer if the path is unrecognised.
 *
 * @param {Object} data - The parsed and validated data.json object
 * @returns {void}
 */
function routeToPage(data) {
  // Extract the filename from the full URL path
  var path = window.location.pathname;
  var page = path.substring(path.lastIndexOf("/") + 1).toLowerCase();

  // Route to the correct renderer based on filename
  if (page === "era1.html") {
    renderEraPage(data, "dialup");
  } else if (page === "era2.html") {
    renderEraPage(data, "broadband");
  } else if (page === "era3.html") {
    renderEraPage(data, "mobile-digital");
  } else if (page === "about.html") {
    // About page is static HTML — no dynamic rendering needed
    return;
  } else {
    // Default: index.html or any unrecognised page → home page
    renderHomePage(data);
  }
}

/* ========================================================================
 * HOME PAGE RENDERING (index.html)
 *
 * Renders the vertical timeline with era summary cards from data.json.
 * The hero section is static HTML in index.html — no JS rendering needed.
 * ======================================================================== */

/**
 * Renders the home page by populating the timeline section with
 * era summary cards generated from the data.
 *
 * Each era is rendered as a timeline card with date range, title,
 * summary, image, and a "Read more" link to the corresponding era page.
 *
 * @param {Object} data - The parsed data.json object containing eras
 * @returns {void}
 */
function renderHomePage(data) {
  // Get the timeline container element
  var timeline = document.querySelector(".timeline");
  if (!timeline) {
    console.error("Timeline container not found in DOM");
    return;
  }

  // Map era IDs to their corresponding HTML page files
  var eraPageMap = {
    dialup: "era1.html",
    broadband: "era2.html",
    "mobile-digital": "era3.html",
  };

  // Build timeline HTML from all eras
  var timelineHTML = "";
  for (var i = 0; i < data.eras.length; i++) {
    var era = data.eras[i];
    var eraPage = eraPageMap[era.id] || "#";

    // Collect thumbnail images from the first few events
    var thumbnails = [];
    if (era.events && era.events.length > 0) {
      for (var t = 0; t < Math.min(4, era.events.length); t++) {
        if (era.events[t].imageUrl) {
          thumbnails.push({
            url: era.events[t].imageUrl,
            alt: era.events[t].imageAlt || era.label,
          });
        }
      }
    }

    // Build the timeline card HTML — pass index for alternating layout
    timelineHTML += renderTimelineCard(era, eraPage, thumbnails, i);
  }

  // Add the vertical progress line
  timelineHTML +=
    '<div class="timeline-line"><div class="timeline-line-progress"></div></div>';

  // Insert the generated HTML into the timeline container
  timeline.innerHTML = timelineHTML;

  // Initialise scroll animations on the newly rendered cards
  initScrollAnimations();

  // Attach image error handlers to all rendered images
  attachImageErrorHandlers();

  // Initialise the timeline scroll progress tracker
  initTimelineProgress();
}

/**
 * Generates the HTML string for a single era timeline card.
 *
 * Uses a 3-column flex layout matching the shadcn timeline reference:
 * [badge-side] | [center-dot] | [card-side].
 * Even-indexed items use normal flow (badge left, card right).
 * Odd-indexed items use row-reverse (badge right, card left).
 * On mobile, the layout collapses to a single column with the date badge
 * shown above the card.
 *
 * Era images are displayed outside the card boundary (overflowing).
 *
 * @param {Object} era - The era object with id, label, dateRange, summary
 * @param {string} eraPage - The filename of the era's detail page (e.g., "era1.html")
 * @param {Array} thumbnails - Array of {url, alt} objects for era thumbnail images
 * @param {number} index - Zero-based index of this era in the list (used for alternating layout)
 * @returns {string} HTML string for the timeline card
 */
function renderTimelineCard(era, eraPage, thumbnails, index) {
  var isReversed = index % 2 !== 0;

  // Row direction class
  var rowClass = isReversed
    ? "timeline-item timeline-item--reverse"
    : "timeline-item";

  // All badges start as light (unfilled) — filled dynamically by scroll progress
  var badgeClass = "timeline-badge timeline-badge--light";

  // Badge side alignment
  var badgeSideClass = isReversed
    ? "timeline-side timeline-side--badge timeline-side--badge-start"
    : "timeline-side timeline-side--badge timeline-side--badge-end";

  // Card side alignment
  var cardSideClass = isReversed
    ? "timeline-side timeline-side--card timeline-side--card-end"
    : "timeline-side timeline-side--card timeline-side--card-start";

  // All dots start as muted — activated dynamically by scroll progress
  var dotOuterClass = "timeline-dot timeline-dot--muted";
  var dotInnerClass = "timeline-dot-inner timeline-dot-inner--muted";

  // Build thumbnail images HTML (positioned outside the card)
  var thumbnailsHTML = "";
  if (thumbnails.length > 0) {
    var pinSVG = '<svg class="thumb-pin" xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" width="18" height="18" fill="none" stroke="currentColor" stroke-width="1.5" stroke-linecap="round" stroke-linejoin="round">' +
      '<path d="M5.5 12.5L10.167 7.833C12.0811 5.91897 15.2527 5.91897 17.1667 7.833C19.0808 9.74704 19.0808 12.9187 17.1667 14.8327L11.0833 20.9161C9.86057 22.1388 7.8894 22.1388 6.66667 20.9161C5.44393 19.6933 5.44393 17.7222 6.66667 16.4994L12.75 10.4161C13.2811 9.88497 14.1413 9.88497 14.6724 10.4161C15.2036 10.9472 15.2036 11.8074 14.6724 12.3386L9.5 17.5" />' +
    '</svg>';
    thumbnailsHTML = '<div class="timeline-card-images">';
    for (var i = 0; i < thumbnails.length; i++) {
      var rotation = i % 2 === 0 ? '-3deg' : '3deg';
      var pinPosition = i % 2 === 0 ? 'pin-left' : 'pin-right';
      thumbnailsHTML +=
        '<div class="timeline-card-thumb-wrapper ' + pinPosition + '" style="--thumb-rotation: ' + rotation + '">' +
          pinSVG +
          '<img src="' +
          escapeHTML(thumbnails[i].url) +
          '" alt="' +
          escapeHTML(thumbnails[i].alt) +
          '" class="timeline-card-thumb" loading="lazy">' +
        '</div>';
    }
    thumbnailsHTML += "</div>";
  }

  return (
    '<div class="' + rowClass + '">' +
      // Badge side (desktop only)
      '<div class="' + badgeSideClass + '">' +
        '<span class="' + badgeClass + '">' + escapeHTML(era.dateRange) + "</span>" +
      "</div>" +
      // Center dot
      '<div class="timeline-center">' +
        '<div class="timeline-dot-wrapper">' +
          '<span class="' + dotOuterClass + '"><span class="' + dotInnerClass + '"></span></span>' +
        "</div>" +
      "</div>" +
      // Card side
      '<div class="' + cardSideClass + '">' +
        // Mobile-only badge
        '<span class="' + badgeClass + ' timeline-badge--mobile">' + escapeHTML(era.dateRange) + "</span>" +
        '<div>' +
          '<article class="timeline-card hidden">' +
            '<div class="timeline-card-content">' +
              '<h3 class="timeline-card-title">' + escapeHTML(era.label) + "</h3>" +
              '<p class="card-summary">' + escapeHTML(era.summary) + "</p>" +
              '<a href="' + escapeHTML(eraPage) + '" class="read-more">' +
                'Explore this era <i class="hgi-stroke hgi-arrow-right-02"></i>' +
              "</a>" +
            "</div>" +
            thumbnailsHTML +
          "</article>" +
        "</div>" +
      "</div>" +
    "</div>"
  );
}

/**
 * Initialises the timeline scroll progress tracker.
 *
 * Listens for scroll events and updates the progress line height
 * to match how far the user has scrolled through the timeline section.
 *
 * @returns {void}
 */
function initTimelineProgress() {
  var timeline = document.querySelector(".timeline");
  var progressLine = document.querySelector(".timeline-line-progress");
  var timelineLine = document.querySelector(".timeline-line");
  if (!timeline || !progressLine || !timelineLine) return;

  function updateProgress() {
    var lineRect = timelineLine.getBoundingClientRect();
    var viewportCenter = window.innerHeight / 2;

    // Calculate progress directly from the line element's position
    var lineTop = lineRect.top;
    var lineBottom = lineRect.bottom;
    var lineHeight = lineRect.height;

    if (viewportCenter <= lineTop) {
      // Haven't reached the line yet
      progressLine.style.height = "0px";
      progressLine.style.opacity = "0";
    } else if (viewportCenter >= lineBottom) {
      // Past the line — fully filled
      progressLine.style.height = lineHeight + "px";
      progressLine.style.opacity = "1";
    } else {
      // Inside the line — fill to viewport center
      var scrolledInto = viewportCenter - lineTop;
      progressLine.style.height = scrolledInto + "px";
      progressLine.style.opacity = "1";
    }

    // Activate dots and badges using the timeline-item's natural position
    // (not the sticky dot position, which shifts during scroll)
    var progressHeight = parseFloat(progressLine.style.height) || 0;
    var timelineItems = timeline.querySelectorAll(".timeline-item");

    for (var i = 0; i < timelineItems.length; i++) {
      var timelineItem = timelineItems[i];
      var itemRect = timelineItem.getBoundingClientRect();

      // Natural dot offset within the line (item top minus line top + small offset for dot center)
      var dotNaturalOffset = (itemRect.top - lineRect.top) + 12;

      var dotWrapper = timelineItem.querySelector(".timeline-dot-wrapper");
      var badges = timelineItem.querySelectorAll(".timeline-badge");
      var dotOuter = dotWrapper ? dotWrapper.querySelector(".timeline-dot") : null;
      var dotInner = dotWrapper ? dotWrapper.querySelector(".timeline-dot-inner") : null;

      if (progressHeight >= dotNaturalOffset) {
        // Line has reached this dot — activate it
        if (dotOuter) {
          dotOuter.classList.remove("timeline-dot--muted");
          dotOuter.classList.add("timeline-dot--primary");
        }
        if (dotInner) {
          dotInner.classList.remove("timeline-dot-inner--muted");
          dotInner.classList.add("timeline-dot-inner--primary");
        }
        for (var j = 0; j < badges.length; j++) {
          badges[j].classList.remove("timeline-badge--light");
          badges[j].classList.add("timeline-badge--filled");
        }
      } else {
        // Line hasn't reached — keep muted
        if (dotOuter) {
          dotOuter.classList.remove("timeline-dot--primary");
          dotOuter.classList.add("timeline-dot--muted");
        }
        if (dotInner) {
          dotInner.classList.remove("timeline-dot-inner--primary");
          dotInner.classList.add("timeline-dot-inner--muted");
        }
        for (var k = 0; k < badges.length; k++) {
          badges[k].classList.remove("timeline-badge--filled");
          badges[k].classList.add("timeline-badge--light");
        }
      }
    }
  }

  window.addEventListener("scroll", updateProgress);
  updateProgress();
}

/* ========================================================================
 * ERA PAGE RENDERING (era1.html, era2.html, era3.html)
 *
 * Finds the matching era by ID, updates the era header, and renders
 * all events as individual event cards.
 * ======================================================================== */

/**
 * Renders an era detail page by populating the header and event cards.
 *
 * Finds the era matching the given eraId in the data, updates the
 * era header section (title, date range, summary), and renders each
 * event as a card in the events container.
 *
 * If the era is not found, renders a "not found" message.
 * If the era has no events, renders an empty state message.
 *
 * @param {Object} data - The parsed data.json object
 * @param {string} eraId - The era identifier ("dialup", "broadband", or "mobile-digital")
 * @returns {void}
 */
function renderEraPage(data, eraId) {
  // Find the era matching the given ID
  var era = null;
  for (var i = 0; i < data.eras.length; i++) {
    if (data.eras[i].id === eraId) {
      era = data.eras[i];
      break;
    }
  }

  // If no matching era found, show an error message
  if (!era) {
    renderFatalError("Era not found: " + eraId);
    return;
  }

  // Update the era header section with the era's details
  var eraHeader = document.querySelector(".era-header");
  if (eraHeader) {
    var headerH1 = eraHeader.querySelector("h1");
    var dateRange = eraHeader.querySelector(".era-date-range");
    var summary = eraHeader.querySelector(".era-summary");

    if (headerH1) headerH1.textContent = era.label;
    if (dateRange) dateRange.textContent = era.dateRange;
    if (summary) summary.textContent = era.summary;
  }

  // Get the events container
  var eventsContainer = document.getElementById("events-container");
  if (!eventsContainer) {
    console.error("Events container (#events-container) not found in DOM");
    return;
  }

  // Handle empty events array — show an informational message
  if (!era.events || era.events.length === 0) {
    eventsContainer.innerHTML =
      '<div class="no-events"><p>No events found for this era.</p></div>';
    console.info("No events in era: " + era.label);
    return;
  }

  // Build event cards HTML for all events in this era
  var eventsHTML = "";
  for (var j = 0; j < era.events.length; j++) {
    eventsHTML += renderEventCard(era.events[j]);
  }

  // Insert the generated HTML into the events container
  eventsContainer.innerHTML = eventsHTML;

  // Initialise scroll animations on the newly rendered event cards
  initScrollAnimations();

  // Attach image error handlers to all rendered images
  attachImageErrorHandlers();
}

/**
 * Generates the HTML string for a single event card.
 *
 * Each card contains a figure with the event image and credit,
 * plus a text section with the event title, date, description,
 * and a source citation link.
 *
 * @param {Object} event - The event object with all 9 required fields
 * @returns {string} HTML string for the event card
 */
function renderEventCard(event) {
  // Use a fallback description if the event description is missing
  var description =
    event.description && event.description.trim().length > 0
      ? event.description
      : "Description unavailable — see source link.";

  return `
    <article class="event-card hidden">
      <figure>
        <img
          src="${escapeHTML(event.imageUrl)}"
          alt="${escapeHTML(event.imageAlt)}"
          loading="lazy"
        >
        <figcaption>${escapeHTML(event.imageCredit)}</figcaption>
      </figure>
      <div class="event-text">
        <time>${escapeHTML(event.dateRange)}</time>
        <h3>${escapeHTML(event.title)}</h3>
        <p>${escapeHTML(description)}</p>
        <a href="${escapeHTML(event.sourceUrl)}" class="source-citation" target="_blank" rel="noopener noreferrer">
          <i class="hgi-stroke hgi-file-02"></i> ${escapeHTML(event.sourceLabel)}
        </a>
      </div>
    </article>`;
}

/* ========================================================================
 * NAVIGATION LOGIC
 *
 * Handles scroll-based nav background change, hamburger menu toggle,
 * mobile menu close on link click, and active page link highlighting.
 * ======================================================================== */

/**
 * Initialises all navigation-related event listeners and behaviours.
 *
 * This function sets up:
 *   - Scroll listener for `.scrolled` class on the nav bar
 *   - Hamburger button click handler for mobile menu toggle
 *   - Click handler to close mobile menu when a link is clicked
 *   - Active page link highlighting based on current URL
 *
 * @returns {void}
 */
function initNavigation() {
  var navbar = document.querySelector(".navbar");
  var hamburger = document.querySelector(".hamburger");
  var navLinks = document.querySelector(".nav-links");

  // --- Scroll effect: add .scrolled class when user scrolls down ---
  if (navbar) {
    window.addEventListener("scroll", function () {
      // Add the scrolled class when past 50px from the top
      if (window.scrollY > 50) {
        navbar.classList.add("scrolled");
      } else {
        navbar.classList.remove("scrolled");
      }
    });
  }

  // --- Hamburger menu toggle for mobile viewports ---
  if (hamburger && navLinks) {
    hamburger.addEventListener("click", function () {
      // Toggle the nav-open class on the parent (navbar container)
      var navContainer = hamburger.closest(".navbar");
      if (navContainer) {
        var isOpen = navContainer.classList.toggle("nav-open");
        // Update aria-expanded attribute for accessibility
        hamburger.setAttribute("aria-expanded", isOpen ? "true" : "false");
      }
    });

    // --- Close mobile menu when any nav link is clicked ---
    var links = navLinks.querySelectorAll("a");
    for (var i = 0; i < links.length; i++) {
      links[i].addEventListener("click", function () {
        var navContainer = hamburger.closest(".navbar");
        if (navContainer) {
          navContainer.classList.remove("nav-open");
          hamburger.setAttribute("aria-expanded", "false");
        }
      });
    }
  }

  // --- Highlight the active page link based on current URL ---
  highlightActiveLink();
}

/**
 * Highlights the navigation link corresponding to the current page.
 *
 * Compares each nav link's href with the current page filename and
 * adds the `.active` class to the matching link. Removes `.active`
 * from all other links.
 *
 * @returns {void}
 */
function highlightActiveLink() {
  // Get the current page filename from the URL
  var path = window.location.pathname;
  var currentPage = path.substring(path.lastIndexOf("/") + 1).toLowerCase();

  // Default to "index.html" if the path ends with "/" or is empty
  if (currentPage === "" || currentPage === "/") {
    currentPage = "index.html";
  }

  // Find all nav links and update the active class
  var navLinks = document.querySelectorAll(".nav-links a");
  for (var i = 0; i < navLinks.length; i++) {
    var linkHref = navLinks[i].getAttribute("href").toLowerCase();

    // Remove active class from all links first
    navLinks[i].classList.remove("active");

    // Add active class to the matching link
    if (linkHref === currentPage) {
      navLinks[i].classList.add("active");
    }
  }
}

/* ========================================================================
 * SCROLL ANIMATIONS — IntersectionObserver
 *
 * Elements with the `.hidden` class start invisible and shifted down.
 * When they enter the viewport, the observer adds the `.visible` class
 * to trigger a CSS fade-in + slide-up transition.
 * ======================================================================== */

/**
 * Sets up IntersectionObserver to animate elements as they scroll
 * into the viewport.
 *
 * Observes all elements with the `.hidden` class (timeline cards,
 * event cards). When an element enters the viewport (threshold 0.1),
 * the `.visible` class is added and `.hidden` is removed, triggering
 * the CSS transition defined in style.css.
 *
 * Falls back to immediately showing all elements if IntersectionObserver
 * is not supported by the browser.
 *
 * @returns {void}
 */
function initScrollAnimations() {
  // Get all elements that should animate on scroll
  var hiddenElements = document.querySelectorAll(".hidden");

  // Guard: if no hidden elements, nothing to observe
  if (hiddenElements.length === 0) return;

  // Check for IntersectionObserver support (not available in very old browsers)
  if (!("IntersectionObserver" in window)) {
    // Fallback: immediately make all elements visible
    for (var i = 0; i < hiddenElements.length; i++) {
      hiddenElements[i].classList.remove("hidden");
      hiddenElements[i].classList.add("visible");
    }
    return;
  }

  // Create the observer with a 10% visibility threshold
  var observer = new IntersectionObserver(
    function (entries) {
      for (var j = 0; j < entries.length; j++) {
        // When the element becomes at least 10% visible
        if (entries[j].isIntersecting) {
          entries[j].target.classList.remove("hidden");
          entries[j].target.classList.add("visible");
          // Stop observing once visible (one-time animation)
          observer.unobserve(entries[j].target);
        }
      }
    },
    {
      threshold: 0.1,
    },
  );

  // Start observing each hidden element
  for (var k = 0; k < hiddenElements.length; k++) {
    observer.observe(hiddenElements[k]);
  }
}

/* ========================================================================
 * IMAGE ERROR HANDLING
 *
 * When a dynamically rendered image fails to load, the onerror handler
 * replaces it with the placeholder image (images/placeholder.png) and
 * logs the broken URL to the console for debugging.
 * ======================================================================== */

/**
 * Attaches onerror handlers to all dynamically rendered images.
 *
 * Finds all <img> elements inside `.timeline-card` and `.event-card`
 * containers and attaches a handler that swaps the broken source with
 * the placeholder image.
 *
 * @returns {void}
 */
function attachImageErrorHandlers() {
  // Select all images inside timeline and event cards
  var images = document.querySelectorAll(".timeline-card img, .event-card img");

  for (var i = 0; i < images.length; i++) {
    images[i].addEventListener("error", function () {
      handleImageError(this);
    });
  }
}

/**
 * Handles a broken image by replacing its source with the placeholder.
 *
 * Logs the original broken URL to the console for debugging purposes.
 * Sets the image source to images/placeholder.png.
 * Only triggers once per image to prevent infinite error loops in case
 * the placeholder itself is missing.
 *
 * @param {HTMLImageElement} img - The image element that failed to load
 * @returns {void}
 */
function handleImageError(img) {
  // Prevent infinite error loop if placeholder is also missing
  if (img.src.indexOf("placeholder.png") !== -1) {
    return;
  }

  // Log the broken URL for debugging
  console.warn("Broken image URL: " + img.src);

  // Replace with placeholder image
  img.src = "images/placeholder.png";
  img.alt = "Image not available";
}

/* ========================================================================
 * ERROR UI — Fatal Error Banner
 *
 * Renders a full-page red error banner when data cannot be loaded or
 * parsed. This provides a clear user-facing message rather than a
 * blank page or cryptic browser error.
 * ======================================================================== */

/**
 * Renders a full-page fatal error banner inside <main>.
 *
 * Displayed when the fetch fails (network error), the HTTP response
 * is not OK (404, 500), or the JSON is malformed. Includes a dismiss
 * button that removes the banner from the DOM.
 *
 * @param {string} message - The error message to display to the user
 * @returns {void}
 */
function renderFatalError(message) {
  var main = document.querySelector("main");
  if (!main) return;

  // Create the error banner HTML
  var errorHTML = `
    <div class="error-banner error-banner--fatal" role="alert">
      <span class="error-banner__icon" aria-hidden="true"><i class="hgi-stroke hgi-alert-02"></i></span>
      <p class="error-banner__message">${escapeHTML(message)}</p>
      <button class="error-banner__dismiss" aria-label="Dismiss error">&times;</button>
    </div>`;

  // Insert the error banner at the top of <main>
  main.insertAdjacentHTML("afterbegin", errorHTML);

  // Attach dismiss handler to the close button
  var dismissBtn = main.querySelector(".error-banner__dismiss");
  if (dismissBtn) {
    dismissBtn.addEventListener("click", function () {
      var banner = this.closest(".error-banner");
      if (banner) banner.remove();
    });
  }
}

/* ========================================================================
 * UTILITY FUNCTIONS
 * ======================================================================== */

/**
 * Escapes HTML special characters to prevent XSS when inserting
 * user-controlled data into the DOM via template literals.
 *
 * Replaces &, <, >, ", and ' with their HTML entity equivalents.
 *
 * @param {string} str - The raw string to escape
 * @returns {string} The escaped string safe for HTML insertion
 */
function escapeHTML(str) {
  if (typeof str !== "string") return "";

  return str
    .replace(/&/g, "&amp;")
    .replace(/</g, "&lt;")
    .replace(/>/g, "&gt;")
    .replace(/"/g, "&quot;")
    .replace(/'/g, "&#039;");
}
