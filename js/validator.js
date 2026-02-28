/**
 * validator.js — JSON Data Validator for CM1040 Egypt Internet History
 *
 * This module provides validation functions for the data/data.json dataset.
 * It checks that era and event objects contain all required fields with
 * correct types before the template engine renders them into the DOM.
 *
 * Each function returns a ValidationResult: { valid: boolean, errors: string[] }
 *
 * This file is pure logic — it does NOT touch the DOM.
 * It must be loaded before app.js via a <script> tag.
 *
 * @author Emad Attia
 * @version 1.0.0
 */

/* ========================================================================
 * CONSTANTS
 * ======================================================================== */

/**
 * Required fields for an Era object.
 * Each era must have these fields present and of the correct type.
 * @type {string[]}
 */
const ERA_REQUIRED_FIELDS = ["id", "label", "dateRange", "summary", "events"];

/**
 * Valid era ID values — must match one of the three defined eras.
 * Used to verify the era id against the expected set.
 * @type {string[]}
 */
const VALID_ERA_IDS = ["dialup", "broadband", "mobile-digital"];

/**
 * Required fields for an Event object.
 * All 9 fields must be present and non-empty strings (except specific format checks).
 * @type {string[]}
 */
const EVENT_REQUIRED_FIELDS = [
  "id",
  "dateRange",
  "title",
  "description",
  "imageUrl",
  "imageAlt",
  "imageCredit",
  "sourceUrl",
  "sourceLabel",
];

/* ========================================================================
 * VALIDATION FUNCTIONS
 * ======================================================================== */

/**
 * Validates a single Era object from the data.json eras array.
 *
 * Checks that all required fields (id, label, dateRange, summary, events)
 * are present and of the correct type. The id must be one of the three
 * valid era identifiers. The events field must be an array.
 *
 * @param {Object} era - The era object to validate
 * @returns {{ valid: boolean, errors: string[] }} Validation result with
 *   a boolean indicating success and an array of human-readable error messages
 *
 * @example
 *   const result = validateEraData(eraObj);
 *   if (!result.valid) {
 *     result.errors.forEach(err => console.warn(err));
 *   }
 */
function validateEraData(era) {
  // Accumulate all error messages rather than failing on the first one
  var errors = [];

  // Guard: the era parameter must be a non-null object
  if (!era || typeof era !== "object") {
    errors.push("Era data is not a valid object");
    return { valid: false, errors: errors };
  }

  // Check each required field for presence and correct type
  for (var i = 0; i < ERA_REQUIRED_FIELDS.length; i++) {
    var field = ERA_REQUIRED_FIELDS[i];

    if (field === "events") {
      // The events field must be an array (can be empty — renderEraPage handles that)
      if (!Array.isArray(era.events)) {
        errors.push(
          "Era '" +
            (era.id || "unknown") +
            "' has invalid 'events' — must be an array",
        );
      }
    } else {
      // All other required fields must be non-empty strings
      if (era[field] === undefined || era[field] === null) {
        errors.push(
          "Era '" +
            (era.id || "unknown") +
            "' is missing required field '" +
            field +
            "'",
        );
      } else if (typeof era[field] !== "string") {
        errors.push(
          "Era '" +
            (era.id || "unknown") +
            "' has invalid '" +
            field +
            "' — expected string, got " +
            typeof era[field],
        );
      } else if (era[field].trim().length === 0) {
        errors.push(
          "Era '" +
            (era.id || "unknown") +
            "' has empty required field '" +
            field +
            "'",
        );
      }
    }
  }

  // Validate that the era id is one of the three allowed values
  if (typeof era.id === "string" && VALID_ERA_IDS.indexOf(era.id) === -1) {
    errors.push(
      "Era has invalid id '" +
        era.id +
        "' — must be one of: " +
        VALID_ERA_IDS.join(", "),
    );
  }

  // Return the validation result
  return {
    valid: errors.length === 0,
    errors: errors,
  };
}

/**
 * Validates a single Event object from an era's events array.
 *
 * Checks that all 9 required fields are present and are non-empty strings.
 * Applies format-specific validation:
 *   - imageUrl must start with 'images/' (locally stored images)
 *   - sourceUrl must start with 'http://' or 'https://' (valid external URL)
 *
 * @param {Object} event - The event object to validate
 * @param {number} [index] - Optional index of the event in the parent array,
 *   used for more descriptive error messages
 * @returns {{ valid: boolean, errors: string[] }} Validation result with
 *   a boolean indicating success and an array of human-readable error messages
 *
 * @example
 *   era.events.forEach(function(event, idx) {
 *     const result = validateEventData(event, idx);
 *     if (!result.valid) {
 *       result.errors.forEach(err => console.warn(err));
 *     }
 *   });
 */
function validateEventData(event, index) {
  // Accumulate all error messages rather than failing on the first one
  var errors = [];

  // Build an identifier string for error messages — use event id if available, else the index
  var eventIdentifier =
    event && event.id
      ? "'" + event.id + "'"
      : "at index " + (index !== undefined ? index : "?");

  // Guard: the event parameter must be a non-null object
  if (!event || typeof event !== "object") {
    errors.push("Event " + eventIdentifier + " is not a valid object");
    return { valid: false, errors: errors };
  }

  // Check each required field for presence, type (must be string), and non-emptiness
  for (var i = 0; i < EVENT_REQUIRED_FIELDS.length; i++) {
    var field = EVENT_REQUIRED_FIELDS[i];

    if (event[field] === undefined || event[field] === null) {
      // Field is missing entirely
      errors.push(
        "Event " +
          eventIdentifier +
          " is missing required field '" +
          field +
          "'",
      );
    } else if (typeof event[field] !== "string") {
      // Field exists but is wrong type (should be string)
      errors.push(
        "Event " +
          eventIdentifier +
          " has invalid '" +
          field +
          "' — expected string, got " +
          typeof event[field],
      );
    } else if (event[field].trim().length === 0) {
      // Field is present but empty after trimming whitespace
      errors.push(
        "Event " +
          eventIdentifier +
          " has empty required field '" +
          field +
          "'",
      );
    }
  }

  // Format-specific validation for imageUrl: must point to a local image path
  if (typeof event.imageUrl === "string" && event.imageUrl.trim().length > 0) {
    if (!event.imageUrl.startsWith("images/")) {
      errors.push(
        "Event " +
          eventIdentifier +
          " has invalid imageUrl — must start with 'images/'",
      );
    }
  }

  // Format-specific validation for sourceUrl: must be a valid HTTP(S) URL
  if (
    typeof event.sourceUrl === "string" &&
    event.sourceUrl.trim().length > 0
  ) {
    if (
      !event.sourceUrl.startsWith("http://") &&
      !event.sourceUrl.startsWith("https://")
    ) {
      errors.push(
        "Event " +
          eventIdentifier +
          " has invalid sourceUrl — must start with 'http://' or 'https://'",
      );
    }
  }

  // Return the validation result
  return {
    valid: errors.length === 0,
    errors: errors,
  };
}
