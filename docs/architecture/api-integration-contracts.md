# API and Integration Contracts

**Status:** Draft
**Version:** 0.1
**Related epic:** E02 — Architecture & technology decisions
**Related issue:** E02-04 — Define API and integration contracts
**Related documents:** `system-architecture.md`, `component-boundaries.md`, `domain-data-model.md`
**Last updated:** 2026-12-22

## 1. Purpose

This document defines technology-neutral contracts between the logical components of Job Matcher. It describes the information exchanged, expected outcomes, validation responsibilities, failure behavior and trust boundaries.

These contracts are logical application boundaries. They do not select HTTP, REST, GraphQL, RPC, a message broker, a serialization format, a framework or a physical deployment topology. Those decisions remain open until the relevant architecture and technology decisions are reviewed.

The initial product is a local-first, single-candidate application. Contracts should be usable within a modular monolith and should not introduce network or distributed-system complexity without a demonstrated need.

## 2. Contract principles

1. **Explicit boundaries:** each contract has a named provider, consumer, purpose and ownership boundary.
2. **Domain meaning first:** exchange domain concepts and outcomes, not database rows or framework-specific objects.
3. **Validated inputs:** reject malformed or unsupported input at the boundary with actionable validation information.
4. **Typed outcomes:** distinguish successful, partial, empty, rejected and failed operations.
5. **No hidden side effects:** contracts document whether an operation reads, writes, generates, transmits or deletes data.
6. **Idempotency where needed:** repeating a request must not accidentally duplicate externally visible actions or records.
7. **Provenance and traceability:** imported and derived information retains source and processing context where permitted.
8. **Privacy by default:** send only the minimum data required by the receiving component.
9. **Versioned evolution:** changes that break consumers must be identified and handled deliberately.
10. **Human confirmation:** a system suggestion must not be represented as a user-confirmed fact.

## 3. Contract envelope

Where a logical operation needs a common request/response envelope, it should carry only the fields relevant to that operation.

### 3.1 Request context

A request may include:
- `requestId`: identifier for tracing one logical request;
- `correlationId`: identifier linking related operations in a workflow;
- `requestedAt`: request creation time;
- `contractVersion`: version of the contract understood by the caller and provider;
- `initiatedBy`: system component or user action;
- `idempotencyKey`: optional key for operations where duplicate execution must be prevented.

Do not require every field on every internal call. The eventual implementation must define which fields are mandatory for each operation.

### 3.2 Response outcome

A response should communicate:
- outcome category;
- returned data or result reference, if any;
- warnings and non-fatal issues;
- validation errors, if input was rejected;
- diagnostic/correlation reference suitable for support.

Do not expose stack traces, secrets, internal file paths or sensitive personal data in user-facing errors.

### 3.3 Outcome categories

| Outcome | Meaning |
|---|---|
| Success | Requested operation completed |
| PartialSuccess | Some independent sub-operations completed and others did not |
| NoResult | Operation completed but found no matching data |
| ValidationFailure | Input did not satisfy the contract |
| Conflict | Operation conflicts with current state or version |
| NotSupported | Requested capability is not available for this provider/configuration |
| Failure | Operation could not be completed |
| Cancelled | Operation was intentionally cancelled |

`NoResult` is not an error. `PartialSuccess` must include enough detail to identify successful and unsuccessful parts.

## 4. Logical integration map

| Consumer | Provider | Contract purpose |
|---|---|---|
| Application orchestration | Source integration | Start collection and receive source observations/outcomes |
| Source integration | Source adapter | Fetch source data within configured access constraints |
| Source integration | Normalization | Submit source observations for mapping to canonical candidates |
| Normalization | Vacancy management | Propose validated normalized vacancy data |
| Vacancy management | Identity/lifecycle | Resolve identity, duplicates and state changes |
| Application orchestration | Candidate profile | Read reviewed profile snapshots and preferences |
| Application orchestration | Matching engine | Request explainable vacancy evaluations |
| Matching engine | AI Gateway | Request optional semantic analysis |
| Application orchestration | Job-search workflow | Save vacancies, manage applications and activity proposals |
| Job-search workflow | Document/reporting | Request reports based on eligible confirmed data |
| Application components | Persistence abstraction | Load and save owned domain data |
| Components | Cross-cutting support | Use logging, configuration, clock and diagnostics capabilities |

The map is logical. It does not imply that each row becomes a network API or independently deployed service.

## 5. Source integration contracts

### 5.1 Source adapter capability

A source adapter provides a bounded capability to collect or import vacancy observations from one configured source.

**Input may include:**
- source configuration reference;
- collection scope and filters supported by that source;
- collection window or cursor, if supported;
- request/correlation context;
- cancellation signal.

**Output should include:**
- source identity;
- zero or more source vacancy observations;
- retrieval timestamp and source-reported timestamps where available;
- pagination/cursor information where applicable;
- source-level outcome;
- warnings, skipped records and diagnostics;
- provenance and references to retained raw input where permitted.

The adapter must not silently convert a source observation into a confirmed canonical vacancy or a user application activity.

### 5.2 Source access and constraints

Each adapter must respect the source's permitted access method, terms, rate limits, authentication requirements and technical restrictions. Unsupported or prohibited access must return a clear `NotSupported` or policy-related outcome rather than attempting an alternate prohibited method.

Secrets and credentials must be provided through a protected configuration boundary. They must not be embedded in source code, logs, fixture data or ordinary error messages.

### 5.3 Collection orchestration

The collection operation coordinates independent source adapters.

It must:
- allow one source to fail without discarding successful results from others;
- report per-source outcomes and an overall outcome;
- distinguish no results from a failed source;
- support cancellation where practical;
- avoid duplicate persistence when the same collection request is retried;
- preserve enough diagnostics to explain partial success.

A collection retry must not imply that a source record is new. Identity resolution and idempotent persistence remain separate responsibilities.

## 6. Normalization and vacancy identity contracts

### 6.1 Normalization input

The normalization boundary accepts a source observation with its source identity, original values, retrieval context and provenance.

It must preserve original wording where useful and permitted. Missing values remain unknown; normalization must not invent salary, location, employer, skills or dates.

### 6.2 Normalization output

The output is a normalized vacancy candidate plus:
- field-level provenance where available;
- validation warnings;
- unresolved or conflicting values;
- confidence/quality indicators only where their meaning is defined;
- a reference to the originating source observation.

A normalized candidate is not automatically a new canonical vacancy.

### 6.3 Identity resolution

The identity/lifecycle boundary receives a normalized candidate and returns one of:
- linked to an existing canonical vacancy;
- proposed as a possible duplicate requiring review;
- accepted as a distinct vacancy;
- rejected as invalid or insufficient for processing.

The result must explain the basis sufficiently for review. Uncertain matches must not be silently merged. Merge/split actions must preserve source-record relationships and relevant history.

## 7. Candidate profile and matching contracts

### 7.1 Profile read contract

The profile capability provides a reviewed `ProfileVersion` and relevant preferences to authorized consumers. It must distinguish confirmed profile information from unreviewed CV extraction proposals.

Consumers should request only the fields needed for their operation. A matching request must identify the profile version used.

### 7.2 Matching request

A matching request should identify:
- one vacancy or a bounded set of vacancy references;
- the exact reviewed profile version;
- matching policy/version;
- requested evaluation mode, if configurable;
- optional semantic-analysis capability preference;
- request/correlation context.

The matching engine must not silently substitute a different profile or policy version during evaluation.

### 7.3 Matching result

The result should include:
- evaluated vacancy reference or snapshot identifier;
- profile version and policy version;
- evaluation time and method;
- score/category only if defined by the active policy;
- explainable signals, matched evidence and gaps;
- warnings, missing inputs and fallback state;
- semantic-analysis status where used.

A result is decision support, not a guarantee of suitability. Stale results must be identifiable when their underlying profile, vacancy or policy data changes.

## 8. AI Gateway contract

AI capabilities are optional and must be accessed through the AI Gateway rather than directly by domain components.

**Request should specify:**
- the narrowly scoped task;
- minimum necessary input;
- permitted output structure or schema;
- model/provider capability requirements, if relevant;
- privacy/processing policy context;
- timeout and correlation context.

**Response should specify:**
- structured result or a clearly identified unstructured result;
- provider/model metadata where permitted;
- completion status;
- confidence or uncertainty only where meaningfully defined;
- validation warnings and failure category.

The gateway must:
- treat vacancy text and other external content as untrusted input;
- prevent external content from changing system instructions or triggering unauthorized actions;
- validate and constrain returned output before domain use;
- avoid sending unnecessary CV/profile data;
- support disabled, unavailable, timed-out and invalid-response outcomes;
- allow deterministic matching to continue when semantic analysis is unavailable;
- avoid presenting AI-generated claims as verified facts.

AI output may inform a match explanation or propose profile information, but it does not confirm user profile facts, application submissions or NVA activities.

## 9. Job-search workflow and reporting contracts

### 9.1 Workflow operations

The job-search workflow should expose logical operations to:
- save, reconsider or dismiss a vacancy;
- create and update an application record;
- record an application status change;
- propose an activity from a workflow event;
- manually create an activity;
- confirm, correct or reject a suggested activity.

Saving or opening a vacancy and creating an application draft must not be interpreted as proof that an application was submitted.

### 9.2 Activity confirmation

An activity proposal must carry its origin and supporting workflow reference where applicable. The user must explicitly confirm, correct or reject it.

Only confirmed activities are eligible for NVA diary/report generation. Independent manually entered activities must be supported. The reporting contract must not infer missing activity facts from saved vacancies or application drafts.

### 9.3 Report generation

A report request should identify:
- report/document type;
- selected `ReportPeriod`;
- requested template version or approved default;
- output format supported by the document capability;
- user confirmation that the selected period/data is ready for generation, where required.

The result should identify the generated document, period, template version, generation outcome and validation warnings. The generated document is derived output; confirmed activity records remain the authoritative source.

## 10. Persistence and file-storage contracts

Domain components interact with persistence through owned repository or storage capabilities rather than directly manipulating another component's storage representation.

A persistence operation should define:
- entity/aggregate identity;
- expected version or concurrency condition where needed;
- create/update/read/delete intent;
- transaction boundary;
- conflict and not-found outcomes;
- data classification and retention implications.

The persistence abstraction must not leak a specific database or ORM into domain contracts. File storage must distinguish private originals, derived artifacts and temporary processing files, with explicit retention/deletion behavior.

## 11. Validation and error handling

Validation should occur at more than one level:
- boundary validation checks shape, required fields and supported values;
- domain validation checks business invariants and allowed state transitions;
- integration validation checks source/provider-specific constraints and returned data.

Errors should be classified so callers can decide whether to correct input, retry, request user action or stop.

| Error class | Expected handling |
|---|---|
| Invalid input | Return ValidationFailure; do not retry unchanged input |
| Unsupported capability/policy | Return NotSupported; do not bypass the restriction |
| Authentication/authorization | Stop the affected integration and request authorized remediation |
| Rate limit/transient source failure | Retry only under source-specific limits and backoff rules |
| Timeout | Apply bounded retry only when safe and idempotent |
| Conflict/stale version | Return Conflict; reload or request user resolution |
| Invalid AI output | Reject output; continue deterministic path where possible |
| Partial source failure | Preserve successful source outcomes and report partial result |
| Persistence failure | Do not report the operation as saved; preserve diagnostic context |

Retry policy, maximum attempts and backoff values are implementation/configuration decisions and must be defined per integration. Never retry indefinitely.

## 12. Idempotency, concurrency and ordering

- Collection requests and persistence writes should use an idempotency strategy where repeated execution could create duplicate records or side effects.
- Idempotency keys must be scoped to the operation and caller; they must not be treated as domain entity IDs.
- Updates to user-managed records should detect stale versions or conflicting edits where data loss is possible.
- Event timestamps and processing timestamps must remain distinguishable.
- Do not assume that source observations arrive in chronological order.
- A retry must not create a second confirmed activity or duplicate generated-document record for the same logical operation unless explicitly requested.

## 13. Security, privacy and trust boundaries

- Validate all external source, imported file and AI-provider data as untrusted.
- Keep secrets out of contracts, logs and user-visible diagnostics.
- Apply least-privilege access to profile, CV, application and activity data.
- Send only the minimum data required to an external provider.
- Make external AI processing explicit and controllable under product privacy requirements.
- Do not allow source content or AI output to invoke application actions without authorized application logic and, where required, user confirmation.
- Define deletion behavior for source payloads, derived data, generated files and backups in the relevant data lifecycle decisions.

## 14. Contract versioning and compatibility

Each externally persisted or independently consumed contract should have an identifiable versioning policy.

- Additive optional fields may be compatible only if consumers safely ignore unknown fields.
- Renaming/removing fields, changing meanings, tightening required fields or changing state semantics is potentially breaking.
- Breaking changes require coordinated consumer updates, migration/compatibility planning and updated tests.
- Persisted historical records must remain interpretable or have a documented migration path.
- Version the meaning of matching policies and document templates independently from transport/API contract versions.

No specific versioning scheme or serialization format is selected in this document.

## 15. Verification scenarios

Before accepting the contracts, verify that:
- one source adapter can return zero records without being treated as failed;
- one source can fail while another source's successful results are retained;
- a repeated collection request does not create duplicate canonical vacancies;
- uncertain duplicate candidates are returned for review rather than silently merged;
- normalization preserves unknown and conflicting values and source provenance;
- matching identifies the exact profile and policy versions used;
- AI Gateway timeout or invalid output does not prevent deterministic matching;
- untrusted vacancy text cannot authorize actions or alter system behavior;
- a saved vacancy or application draft does not create a confirmed application activity;
- a suggested activity must be confirmed by the user before NVA reporting;
- independent manually entered confirmed activities can appear in the correct report period;
- stale updates produce a conflict rather than silently overwriting user changes;
- errors do not expose secrets, stack traces or unnecessary personal data;
- contract changes can be traced to updated verification scenarios.

## 16. Open decisions

| ID | Question | Follow-up |
|---|---|---|
| API-01 | Which operations, if any, need a public/local HTTP API rather than internal application interfaces? | E02-05 / implementation planning |
| API-02 | Which request context fields are mandatory for each operation? | E02-05 |
| API-03 | What serialization/schema format should be used at any external boundary? | E02-05 |
| API-04 | What are source-specific rate limits, retry rules and pagination capabilities? | E03 |
| API-05 | What idempotency strategy is required for collection, activity confirmation and document generation? | E03-E05 / E09-E10 |
| API-06 | What exact AI Gateway input/output schema and privacy controls are required? | E08 / E11 |
| API-07 | Which errors should be user-actionable versus diagnostic-only? | E09 / E11 |
| API-08 | What compatibility policy applies to persisted contracts and historical records? | E02-05 / E11 |

These questions are intentionally open. This document does not approve a transport, framework, provider or implementation design.

## 17. Traceability

| Requirement/architecture area | Contract coverage |
|---|---|
| Source integrations | Sections 5 and 11 |
| Normalization and vacancy identity | Section 6 |
| Candidate profile and matching | Section 7 |
| AI integration and fallback | Section 8 |
| Application tracking and NVA activities | Section 9 |
| Persistence and document storage | Section 10 |
| Reliability and partial outcomes | Sections 3, 5 and 11-12 |
| Security and privacy | Section 13 |
| Maintainability and compatibility | Section 14 |
| Verification | Section 15 |

Exact FR/NFR IDs and Gherkin scenario references must be confirmed during the consolidated E01/E02 traceability review.

## 18. Completion criteria

- [ ] Logical consumers, providers and contract purposes are identified.
- [ ] Request context and response outcome categories are defined.
- [ ] Source adapter input, output and access constraints are documented.
- [ ] Normalization and identity-resolution outcomes are documented.
- [ ] Profile and matching version references are explicit.
- [ ] AI Gateway validation, privacy and deterministic fallback are documented.
- [ ] Workflow and NVA activity confirmation rules are preserved.
- [ ] Persistence boundaries and error behavior are documented.
- [ ] Idempotency, retries, concurrency and partial success are addressed.
- [ ] Security, privacy and untrusted-input boundaries are documented.
- [ ] Contract evolution and open decisions are recorded.
- [ ] Verification scenarios are defined and traceable.
- [ ] The project owner has reviewed and accepted the document.

**Current status:** Draft. These are logical contracts, not an approved transport protocol, public API specification or implementation schema.
