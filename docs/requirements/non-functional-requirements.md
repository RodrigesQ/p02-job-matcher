# Non-Functional Requirements — P02 Job Matcher

| Field | Value |
|---|---|
| Document ID | NFR-001 |
| Version | 0.1 |
| Status | Draft |
| Review status | Pending review |
| Related Epic | E01 — Product vision & requirements |
| Related Issue | E01-04 |
| Last updated | 2026-12-22 |

## 1. Purpose

This document defines the non-functional requirements (NFRs) for P02 Job Matcher.

It describes the expected quality attributes and operational constraints of the system, including performance, security, privacy, reliability, maintainability, usability, compatibility and testability.

These requirements guide future architecture and implementation decisions. They do not authorize implementation or prescribe a final technology stack.

## 2. Scope and principles

The initial product is a local-first application intended for individual use. The architecture should avoid unnecessary complexity while preserving a reasonable path toward possible future web deployment.

The system shall prioritize:

- Protection and minimization of personal data.
- Explainable and reproducible matching behaviour.
- Reliable handling of external vacancy sources.
- Clear separation of application responsibilities.
- Automated verification and repeatable development workflows.
- User review and control over generated outputs.
- Maintainability appropriate for a portfolio project and continued personal use.

## 3. Priority definitions

- **P0:** Essential quality requirement for the MVP.
- **P1:** Important quality requirement, subject to MVP feasibility and scope.
- **P2:** Optional improvement or future enhancement.

Numeric thresholds marked TBD must be established before the relevant implementation or release acceptance.

## 4. Performance

### NFR-PERF-001 — Interactive responsiveness

**Priority:** P0

Common local user operations should complete within a reasonable time and provide feedback when processing takes longer.

Applicable operations include opening vacancy lists, viewing vacancy details, editing a profile, applying filters and reviewing application history.

**Acceptance criteria:**
- Common operations do not leave the interface appearing unresponsive without feedback.
- Long-running operations expose a recognizable processing state.
- Target response times are defined after the initial performance baseline is measured.

**Target:** TBD.

### NFR-PERF-002 — Vacancy collection efficiency

**Priority:** P1

Vacancy collection should avoid unnecessary repeated requests and should handle multiple sources without allowing one slow source to block all other source processing.

**Acceptance criteria:**
- Collection can identify the source responsible for a delay or failure.
- Source-specific processing can be monitored separately.
- Request frequency respects applicable source limits.
- Collection performance can be measured.

**Target:** TBD.

### NFR-PERF-003 — Matching performance

**Priority:** P0

Matching should remain practical for the expected MVP vacancy collection and candidate profile size.

**Acceptance criteria:**
- Matching execution time can be measured.
- Deterministic matching does not require an external AI service.
- Semantic matching delays or failures do not silently invalidate deterministic results.

**Target dataset and response time:** TBD.

## 5. Reliability and resilience

### NFR-REL-001 — External source isolation

**Priority:** P0

Failure or unavailability of one external vacancy source shall not make previously collected data or unrelated application functionality unavailable.

**Acceptance criteria:**
- Source failures are isolated and identifiable.
- Previously stored vacancy information remains accessible.
- A failed source does not prevent processing successful results from other sources.

### NFR-REL-002 — Data integrity

**Priority:** P0

The system shall preserve the integrity of stored candidate, vacancy and application activity information during normal operations and recoverable failures.

**Acceptance criteria:**
- Invalid input is not silently stored as valid data.
- Updates do not unintentionally erase unrelated records.
- Relevant operations report success or failure clearly.
- Backup and recovery expectations are documented before release.

### NFR-REL-003 — Graceful degradation

**Priority:** P0

The system shall retain essential functionality when optional external services are unavailable.

**Acceptance criteria:**
- Deterministic matching remains available without AI services.
- Previously collected vacancies remain accessible without source connectivity.
- Optional reporting or integration failures do not corrupt unrelated data.

### NFR-REL-004 — Error transparency

**Priority:** P0

Errors shall be represented in a way that helps the user understand what failed and whether retrying is appropriate.

**Acceptance criteria:**
- Errors identify the affected operation where possible.
- External service failures are distinguishable from local validation errors.
- Sensitive information is not exposed in error messages.

## 6. Security

### NFR-SEC-001 — Secure data handling

**Priority:** P0

The system shall protect locally stored personal and application data against unauthorized access to the extent supported by the selected operating environment and architecture.

**Acceptance criteria:**
- Data storage locations and access assumptions are documented.
- Sensitive data is not unnecessarily duplicated.
- Security limitations of a single-user local application are documented.

### NFR-SEC-002 — Secrets management

**Priority:** P0

API keys, access tokens and other secrets shall not be stored in source code or committed to the repository.

**Acceptance criteria:**
- Secrets are supplied through an appropriate local configuration mechanism.
- Example configuration files contain placeholders, not real credentials.
- Secret-bearing files are excluded from version control where appropriate.
- Automated checks are considered for detecting accidental secret exposure.

### NFR-SEC-003 — Input validation

**Priority:** P0

External vacancy data and user-provided files shall be treated as untrusted input and validated before processing.

**Acceptance criteria:**
- Unexpected or malformed values are handled safely.
- File imports validate supported formats and processing errors.
- External content is not treated as trusted application instructions.
- Invalid data cannot silently bypass validation.

### NFR-SEC-004 — Dependency security

**Priority:** P1

Project dependencies should be reviewed and updated using a repeatable process.

**Acceptance criteria:**
- Direct dependencies are documented.
- Known security issues can be identified through suitable tooling.
- Dependency updates can be tested before integration.

## 7. Privacy and data protection

### NFR-PRIV-001 — Data minimization

**Priority:** P0

The system shall collect and process only personal information necessary for the agreed functionality.

**Acceptance criteria:**
- Required and optional profile fields are distinguished.
- Unnecessary sensitive information is not requested.
- Analytical reports exclude personal identity data by default.

### NFR-PRIV-002 — External data transfer transparency

**Priority:** P0

Any transfer of candidate profile information or other personal data to an external service shall be documented and subject to an explicit, reviewed data-handling decision.

**Acceptance criteria:**
- External services receiving personal data are identifiable.
- The categories of transmitted data are documented.
- Data transfer is not silently introduced through optional AI functionality.
- A local deterministic alternative remains available where required by the product design.

### NFR-PRIV-003 — Data retention and deletion

**Priority:** P1

Data retention and deletion behaviour should be defined for candidate profiles, imported CV information, vacancies and application activity.

**Acceptance criteria:**
- Data categories and retention expectations are documented.
- User deletion expectations are specified.
- Backup implications are considered.
- Exact retention periods are TBD until reviewed.

### NFR-PRIV-004 — Privacy-aware logging

**Priority:** P0

Logs shall avoid unnecessary personal information, CV contents, personal identity codes, credentials and other sensitive values.

**Acceptance criteria:**
- Logs focus on operation status and diagnostic context.
- Sensitive values are excluded or appropriately redacted.
- Logging behaviour is reviewed for external service requests and failures.

## 8. Maintainability and modularity

### NFR-MAINT-001 — Separation of responsibilities

**Priority:** P0

The system should separate vacancy source integration, data processing, candidate profile management, matching, reporting and user interaction into understandable components.

**Acceptance criteria:**
- Component responsibilities are documented.
- Source-specific integration logic is not unnecessarily coupled to matching logic.
- Changes to one source can be tested without requiring unrelated components to be rewritten.

### NFR-MAINT-002 — Consistent code quality

**Priority:** P0

The project shall use consistent coding conventions and automated quality checks appropriate to the selected technology stack.

**Acceptance criteria:**
- Formatting and linting expectations are documented.
- Automated checks can be run locally.
- Critical checks are included in CI.

### NFR-MAINT-003 — Documentation

**Priority:** P0

Important system behaviour, configuration, development and operational procedures shall be documented.

**Acceptance criteria:**
- A developer can identify how to configure and run the project.
- Required environment variables and external services are documented.
- Architecture and significant technical decisions are recorded.
- Known limitations are visible.

### NFR-MAINT-004 — Future extensibility

**Priority:** P1

The design should allow additional vacancy sources and future deployment options without requiring unnecessary redesign of the core domain behaviour.

**Acceptance criteria:**
- Source-specific integration boundaries are identifiable.
- Core vacancy and matching concepts are not tied to one source.
- Future web deployment remains a documented possibility, not an MVP commitment.

## 9. Testability and quality assurance

### NFR-TEST-001 — Automated testability

**Priority:** P0

Core business rules shall be designed so that they can be verified through automated tests.

**Acceptance criteria:**
- Vacancy normalization and validation can be tested independently.
- Duplicate detection can be tested using controlled input data.
- Matching rules can be tested with deterministic fixtures.
- Report generation can be tested using known input records.

### NFR-TEST-002 — External service isolation in tests

**Priority:** P0

Automated tests shall not depend on live vacancy websites or paid external AI services unless a separately identified integration test explicitly requires them.

**Acceptance criteria:**
- Unit tests use controlled inputs.
- External service responses can be simulated or replaced.
- Standard test execution does not require real credentials.
- Integration tests clearly identify external dependencies.

### NFR-TEST-003 — Reproducible test execution

**Priority:** P0

The project shall provide a repeatable way to execute the required automated checks.

**Acceptance criteria:**
- Test commands are documented.
- Test results can be interpreted consistently.
- Required checks are suitable for execution in CI.
- Environment-dependent assumptions are documented.

### NFR-TEST-004 — Requirement traceability

**Priority:** P1

Important functional requirements shall be traceable to acceptance criteria and automated tests.

**Acceptance criteria:**
- Requirement IDs are stable.
- Test cases identify the requirements they verify where practical.
- Uncovered requirements can be identified during review.

## 10. Usability and accessibility

### NFR-UX-001 — Understandable user feedback

**Priority:** P0

The application shall communicate important states and outcomes in clear language.

**Acceptance criteria:**
- Loading, success, empty and error states are distinguishable.
- Matching scores include an understandable explanation.
- Missing vacancy or profile information is not presented as a confirmed negative result.

### NFR-UX-002 — User control

**Priority:** P0

The user shall retain control over profile information, saved vacancies, application records and generated reports.

**Acceptance criteria:**
- Important generated information can be reviewed.
- User edits are not silently overwritten by automated extraction.
- Report generation requires user review before finalization.

### NFR-UX-003 — Consistent interaction

**Priority:** P1

Common operations should follow consistent interaction patterns and use consistent terminology.

**Acceptance criteria:**
- Equivalent operations behave consistently across relevant views.
- Vacancy and application statuses have documented meanings.
- Validation feedback identifies the affected field or operation where possible.

### NFR-UX-004 — Accessibility considerations

**Priority:** P1

The user interface should consider readable typography, sufficient contrast, keyboard interaction and clear labels.

**Acceptance criteria:**
- Interactive controls have understandable labels.
- Information is not conveyed by colour alone.
- Keyboard operation is considered for essential workflows.

## 11. Compatibility and portability

### NFR-COMP-001 — Local operating environment

**Priority:** P0

The MVP shall support the agreed local operating environment, which must be documented before implementation.

**Acceptance criteria:**
- Supported operating system and runtime versions are identified.
- Setup instructions describe required dependencies.
- Unsupported environments are documented.

**Initial target environment:** TBD.

### NFR-COMP-002 — Data portability

**Priority:** P1

The system should avoid unnecessary dependence on proprietary data representations for user-owned records and generated reports.

**Acceptance criteria:**
- Data export and backup expectations are documented.
- Generated PDF reports can be opened by standard PDF readers.
- Any additional export formats are selected based on MVP needs.

### NFR-COMP-003 — Future deployment flexibility

**Priority:** P2

The system may evolve from local-first use toward a web deployment model.

**Acceptance criteria:**
- Future deployment constraints are documented.
- The MVP does not require a web deployment.
- No premature infrastructure complexity is introduced solely for a hypothetical future deployment.

## 12. Observability and diagnostics

### NFR-OBS-001 — Operational diagnostics

**Priority:** P1

The system should provide enough diagnostic information to understand important collection, matching and report-generation failures.

**Acceptance criteria:**
- Relevant operations have identifiable outcomes.
- Errors can be associated with the relevant component or source.
- Diagnostic output avoids unnecessary personal information.

### NFR-OBS-002 — Performance measurement

**Priority:** P1

The system should support measuring important operations to guide later optimization.

**Acceptance criteria:**
- Collection and matching execution can be measured.
- Performance observations can be compared across changes.
- Optimization decisions are based on observed bottlenecks.

## 13. Development and delivery process

### NFR-DEV-001 — CI reproducibility

**Priority:** P0

Required automated checks shall be executable in a consistent CI environment.

**Acceptance criteria:**
- CI runs the agreed test and quality checks.
- CI does not require personal local credentials.
- Failure of required checks prevents an incorrect successful validation result.

### NFR-DEV-002 — Version control discipline

**Priority:** P0

Source code and project documentation shall be maintained under version control using a documented branch and review workflow.

**Acceptance criteria:**
- Branch naming and pull request expectations are documented.
- Changes can be reviewed before integration.
- Generated files and local secrets are handled according to repository policy.

### NFR-DEV-003 — Release traceability

**Priority:** P1

Important releases should be traceable to reviewed changes and verified checks.

**Acceptance criteria:**
- Release versions or identifiers are recorded.
- Relevant changes and known limitations can be reviewed.
- Release verification expectations are documented.

## 14. Initial quality targets

The following targets require measurement or an explicit project decision before they can be treated as release criteria.

| Quality area | Initial target |
|---|---|
| Interactive response time | TBD |
| Vacancy collection duration | TBD |
| Matching execution time | TBD |
| Supported vacancy volume | TBD |
| Data backup frequency | TBD |
| Recovery expectations | TBD |
| Automated test coverage threshold | TBD |
| Supported operating system/runtime | TBD |
| Log retention period | TBD |
| Personal data retention period | TBD |

Targets must be realistic for the agreed MVP and local-first usage model.

## 15. Open decisions

1. Which operating system and runtime versions are officially supported?
2. What is the expected initial vacancy dataset size?
3. Which response-time targets are meaningful for MVP workflows?
4. What backup and recovery approach is appropriate?
5. Which personal data categories require special handling?
6. What retention and deletion rules should apply?
7. Which test coverage threshold is appropriate?
8. Which accessibility expectations are essential for the initial interface?
9. Which diagnostics should be retained locally?
10. Which CI checks are mandatory for accepting a change?

## 16. Traceability

| Requirement group | Related backlog area |
|---|---|
| Performance and reliability | E02, E03, E05, E07, E08 |
| Security and privacy | E02, E06, E08, E11 |
| Maintainability and modularity | E02, E03, E04, E07, E10 |
| Testability and QA | E11 |
| Usability | E09, E10 |
| Compatibility and portability | E02, E12 |
| Observability | E03, E08, E11 |
| Development and delivery | E12 |

Detailed verification scenarios and requirement-to-test traceability will be expanded in E01-06 and E01-07.

## 17. Review status

This document is a draft. Numeric targets, supported environments, retention rules and quality thresholds remain subject to review.

No implementation work is authorized by this document alone.
