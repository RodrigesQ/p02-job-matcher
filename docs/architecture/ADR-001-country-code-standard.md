# ADR-001: Country Code Standard

- Status: Accepted
- Date: 2026-12-26

## Context

The Job Matcher application starts with Latvian job vacancies but
must support vacancies from other countries in the future.

A consistent international country identification standard is required.

## Decision

Use ISO 3166-1 alpha-2 as the canonical country code format
throughout the application and database.

Examples:
- Latvia: LV
- Lithuania: LT
- Estonia: EE
- Germany: DE

## Data handling

- Store country codes in uppercase alpha-2 format.
- Import adapters may receive alpha-2, alpha-3 or numeric-3 codes.
- Import adapters must normalize supported input formats to alpha-2.
- Validate codes against the official ISO 3166-1 country list,
  not only against a two-letter regular expression.

## Consequences

- The canonical database representation is consistent.
- International vacancy sources can be integrated without changing
  the core domain model.
- Country-code normalization belongs in the import/integration layer.
