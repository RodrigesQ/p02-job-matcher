# Technology Architecture Decisions

**Related issue:** E02-05 — Define local storage and architecture decisions
**Status:** Approved — owner approval received 2026-12-28
**Last updated:** 2026-12-28

## 1. Purpose

This document records the architecture decisions required for the first MVP of Job Matcher.

The project uses a modular monolith with Python, Streamlit, SQLite, and SQLAlchemy. Source integrations and optional AI capabilities must remain isolated from the core matching workflow.

All decisions in this document have been approved by the project owner. Implementation and testing remain subject to the relevant development tasks.

## 2. Existing approved direction

The following direction is already established in the project documentation:

- The MVP is a local Windows application.
- Python is the primary implementation language.
- Streamlit provides the user interface.
- SQLite is the initial local database.
- SQLAlchemy is used for database access.
- The application follows a modular monolith architecture.
- External job sources are isolated behind source-specific adapters.
- AI functionality is optional. Core workflows must work without an AI API.
- Tests must be deterministic and must not require live external services.

This document does not reopen those choices.

## 3. Database schema migrations

**Decision status:** Approved — 2026-12-28.

### Context

The application uses SQLite and SQLAlchemy. Database structures will evolve as profile, vacancy, matching, and application-tracking features are implemented.

A migration strategy is needed to prevent schema changes from silently breaking existing local databases.

### Approved decision

Use Alembic for versioned database schema migrations from the first persistent MVP release.

### Alternatives considered

- SQLAlchemy `create_all()` only:
  - Simpler initial setup.
  - Does not provide a complete versioned migration history for evolving schemas.
- Hand-written SQL migration scripts:
  - Gives direct control.
  - Requires the project to maintain its own migration tracking and execution conventions.
- Alembic:
  - Provides versioned migrations and upgrade/downgrade workflows.
  - Adds a dependency and some initial setup.

### Consequences

- Schema changes must be represented by migration revisions.
- Application startup must not silently modify an existing database schema.
- Migration behavior must be covered by tests.
- A documented recovery procedure is required before migrations are used on important user data.

### MVP scope

Alembic-based versioned migration support is in scope and approved. Complex multi-database migration support is out of scope.

## 4. Local database backups and restore

**Decision status:** Approved — 2026-12-28.

### Context

The application stores user profiles, saved vacancies, and application-related data locally. Accidental data loss must be recoverable.

### Approved decision

- Store application data outside the Git repository.
- Use SQLite's supported backup mechanism to create consistent database backups.
- Do not rely on copying an actively written database file as the only backup method.
- Document and test a manual restore procedure.
- Retain the latest 7 successful backups. Remove older backups only after a new backup has completed successfully.

### Approved application data and backup location

Use an application-specific directory under the current Windows user's local application data directory, for example:

`%LOCALAPPDATA%\JobMatcher\backups`

Approved application data directory: `%LOCALAPPDATA%\JobMatcher`. Approved backup retention: the latest 7 successful backups.

### Alternatives considered

- Store backups inside the repository:
  - Easy to find.
  - Risks accidental commits, synchronization conflicts, and mixing user data with source code.
- Store backups in OneDrive:
  - May provide synchronization.
  - Introduces synchronization and file-locking considerations.
- Store backups under local application data:
  - Keeps runtime data separate from the repository.
  - Requires a separate backup strategy if the computer or disk fails.

### Consequences

- Database backups must not be committed to Git.
- Restore instructions must identify the database file and required application shutdown steps.
- Backup creation and restoration must be tested.

### MVP scope

A reliable manual backup and restore workflow, using the approved local application data directory and 7-backup retention policy, is in scope. Automated cloud backup and cross-device synchronization are deferred.

## 5. Source failure isolation

**Decision status:** Approved — 2026-12-28.

### Context

The application may retrieve vacancies from multiple external sources. A source may be unavailable, change its response format, or return invalid data.

### Approved decision

A failure in one source adapter must not prevent other source adapters from completing successfully.

Each source execution should produce an independently identifiable result, including:

- Source identifier.
- Successful vacancies, if any.
- Execution outcome.
- Error details when unsuccessful.
- Retrieval timestamp and relevant provenance.

Invalid source data must not be converted into fabricated canonical vacancy values.

### Consequences

- Source adapters must handle and report their own failures.
- The application layer must be able to combine successful results with source-specific errors.
- Tests must cover successful, empty, malformed, and failed source responses.
- Live external services are not required for adapter contract tests.

### MVP scope

Independent source execution and error reporting are in scope. Automatic retries, circuit breakers, and sophisticated scheduling are deferred.

## 6. AI trust boundary

**Decision status:** Approved — 2026-12-28.

### Context

An AI service may help with profile interpretation or vacancy matching. AI responses can be incomplete, inaccurate, or inconsistent.

### Approved decision

AI is an optional supporting component, not the authority for canonical application data or user decisions.

- The core workflow must remain usable without an AI API.
- AI output must be treated as untrusted input.
- AI output must be validated before it is used by application logic.
- AI must not silently overwrite user-approved profile or vacancy data.
- The user remains responsible for confirming important profile information and application decisions.
- AI-generated explanations must not be presented as verified facts unless supported by source data.

### Consequences

- AI integrations must be isolated behind a dedicated interface.
- Tests must use deterministic mocked AI responses.
- API keys must be stored outside source control.
- AI service failures must not stop core matching functionality.

### MVP scope

Optional AI assistance may be added after the deterministic core workflow. Autonomous application submission and autonomous modification of user data are out of scope.

## 7. Approved decisions

The project owner approved the following decisions on 2026-12-28:

1. Alembic will provide versioned database schema migrations from the first persistent MVP release.
2. Application data and backups will be stored under `%LOCALAPPDATA%\JobMatcher`, outside the Git repository.
3. The application will retain the latest 7 successful backups. Older backups may be removed only after a new backup completes successfully.
4. A failure in one source adapter must not prevent other source adapters from completing.
5. AI output is untrusted input. AI must not silently overwrite user-approved data or make user decisions autonomously.

Implementation and testing of these decisions remain subject to their respective development tasks.
## 8. Remaining risks and implementation follow-ups

The following risks remain and must be addressed during implementation:

- **Local data loss:** Backups stored on the same computer do not protect against disk failure or device loss. Cloud or external-device backup is deferred.
- **Migration recovery:** Alembic migrations must be tested against an existing database, and a verified backup must be available before applying migrations to important user data.
- **Backup integrity:** The SQLite backup and restore workflow must be tested, including retention behavior. Older backups must never be deleted before a new backup succeeds.
- **Source reliability:** Adapters must return isolated errors and must not block successful results from other sources.
- **AI reliability and privacy:** AI output must be validated, and API credentials must remain outside source control.

These are implementation follow-ups, not unresolved architecture choices.

## 9. Acceptance criteria for E02-05

- [x] Local storage and architecture decisions are documented.
- [x] Migration strategy is approved and documented.
- [x] Backup location and restore approach are approved and documented.
- [x] Source failure isolation is documented.
- [x] AI trust boundary is documented.
- [x] Alternatives and trade-offs are recorded.
- [x] MVP scope and deferred capabilities are explicit.
- [x] Open risks and owner decisions are identified.
- [x] The document is reviewed against the project handover and MVP requirements.

## 10. Related documentation

- `docs/WORKING_AGREEMENTS.md`
- `docs/PROJECT_HANDOVER.md`
- `docs/requirements/MVP_CV_JOB_MATCHING_AND_SOURCES.md`
