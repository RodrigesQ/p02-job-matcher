# Component Boundaries

**Status:** Draft — pending review  
**Version:** 0.1  
**Related epic:** E02 — Architecture & technology decisions  
**Related issue:** E02-02 — Define component boundaries  
**Related architecture:** `docs/architecture/system-architecture.md`  
**Last updated:** 2026-12-22

## 1. Purpose

This document refines the logical components introduced in the system architecture. It defines each component's responsibility, owned data, inputs, outputs, dependencies and failure behavior. These are logical boundaries for a local-first modular monolith, not a requirement to create separate processes, packages or deployable services.

The boundaries are technology-neutral. Concrete classes, modules, database tables and API shapes will be decided during implementation planning and the relevant E02/E03-E10 work.

## 2. Boundary rules

1. **Dependency direction:** presentation depends on application use cases; application coordinates domain and ports; domain does not depend on presentation, infrastructure, external services or vendor SDKs.
2. **Single ownership:** each business capability has one authoritative owner for its rules and state transitions.
3. **Explicit contracts:** cross-component communication uses documented request/result types or domain events; components do not reach into another component's private storage.
4. **Infrastructure at the edge:** network, filesystem, database, PDF and AI-provider details remain behind ports and adapters.
5. **No hidden side effects:** operations that access the network, write files, call AI or modify persistent state are explicit in use-case contracts.
6. **Partial success is visible:** independent source failures are reported per source; one failed adapter must not invalidate successful results from others.
7. **Human approval is preserved:** extracted profile data, uncertain duplicate decisions, match explanations and generated documents remain reviewable by the user.
8. **Versioned evaluation:** match results identify the profile, vacancy and matching-policy versions used.
9. **Privacy boundaries:** components pass only the minimum data required; sensitive payloads are excluded from ordinary logs.
10. **Modular monolith:** in-process calls are the default. Do not introduce queues, microservices or distributed transactions without a demonstrated need.

## 3. Logical component map

| Component | Primary responsibility | Owns / authoritative data |
|---|---|---|
| Presentation | Screens, user input, view state and feedback | Transient UI state only |
| Application orchestration | Use-case coordination and transaction boundaries | Workflow execution context |
| Source integration | Source-specific retrieval and source record identity | Source adapter configuration and retrieval diagnostics |
| Normalization and validation | Mapping and validation of source data | Normalization rules and validation outcomes |
| Vacancy identity and lifecycle | Vacancy identity, source links, duplicate decisions and lifecycle | Canonical vacancy identity, source-record links and lifecycle state |
| Candidate profile and CV | Profile editing and review of extracted CV data | User-approved profile and profile versions |
| Matching engine | Deterministic and combined match evaluation | Matching policy and structured match results |
| AI gateway | Optional external semantic processing | Provider configuration metadata and AI-call diagnostics, not profile truth |
| Application tracking | Shortlist, application states and dated activities | User-managed application and activity records |
| Document and reporting | Report preparation, validation and rendering | Generated-document metadata and report definitions |
| Persistence and file storage | Durable storage and file operations | Physical storage implementation, migrations and file references |
| Cross-cutting support | Configuration, clock, logging and privacy controls | Shared technical configuration, not business-owned records |

The table describes logical ownership. It does not imply that each row must become a separate deployable unit or database.

## 4. Component contracts

### 4.1 Presentation

**Responsibilities**
- Collect user input and display application state.
- Present source configuration, profile review, vacancy search/details, match explanations, shortlist, application tracking and document preview/export.
- Show validation messages, partial results, warnings, fallback use and actionable errors.
- Request user confirmation for sensitive or irreversible actions.

**Inputs**
- User actions and form values.
- Application use-case results and view models.

**Outputs**
- Commands/queries to application use cases.
- User-visible progress and result presentation.

**Must not**
- Call job websites, AI providers, databases or PDF libraries directly.
- Implement matching, deduplication or lifecycle business rules.
- Treat extracted or AI-generated content as approved user data.

### 4.2 Application orchestration

**Responsibilities**
- Implement user-facing workflows such as `CollectVacancies`, `SearchVacancies`, `ReviewCandidateProfile`, `EvaluateCandidateMatch`, `UpdateShortlist`, `RecordApplicationActivity`, `GenerateNvaDiary` and `GenerateActivityReport`.
- Coordinate component calls, authorization/user intent checks where applicable, transaction boundaries and result aggregation.
- Translate domain and infrastructure outcomes into stable use-case results.
- Preserve partial success and correlation identifiers.

**Inputs**
- Explicit use-case requests.
- Results from domain services and outbound ports.

**Outputs**
- Typed use-case results containing outcome, data, warnings and diagnostics safe for the caller.
- Commands to domain services and ports.

**Must not**
- Contain provider-specific parsing or duplicate domain rules.
- Expose raw provider exceptions or sensitive payloads to presentation.
- Hide network, AI or file-system side effects.

### 4.3 Source integration

**Responsibilities**
- Provide one adapter per enabled job source.
- Handle source-specific request construction, permitted access, pagination, parsing, timeouts and rate limits.
- Preserve source ID, canonical/source URL where permitted, retrieval timestamp and source attribution.
- Translate source responses into a common source-record contract.

**Inputs**
- Collection criteria, source configuration and cancellation/timeout context.
- External responses from permitted endpoints or user-provided imports.

**Outputs**
- Zero or more source records plus source-level outcome and diagnostics.
- Distinguishable outcomes: success with records, success with no records, partial result, access blocked/rate limited, invalid response, timeout and unavailable source.

**Must not**
- Decide canonical vacancy identity or merge probable duplicates.
- Apply candidate-specific matching.
- Bypass access controls, authentication requirements, robots policies or provider terms.

### 4.4 Normalization and validation

**Responsibilities**
- Map source-specific fields into canonical vacancy attributes.
- Normalize known date, salary, location, employment-type and text representations.
- Preserve raw/source provenance references where retention is permitted.
- Identify missing, malformed, conflicting or unsupported values without inventing facts.

**Inputs**
- Source records and source mapping/configuration.
- Canonical schema and validation rules.

**Outputs**
- Normalized vacancy candidate.
- Field-level validation warnings/errors and provenance metadata.

**Must not**
- Fetch data from external sources.
- Decide whether two vacancies are the same entity.
- Silently discard conflicting source values or turn missing data into negative facts.

### 4.5 Vacancy identity and lifecycle

**Responsibilities**
- Assign and maintain canonical vacancy identity.
- Link one or more source records to a canonical vacancy.
- Apply exact-duplicate rules and identify probable duplicates for review.
- Track meaningful changes and lifecycle states.
- Preserve source attribution and make uncertain merge/split decisions reviewable.

**Inputs**
- Normalized vacancy candidates and validation outcomes.
- Existing canonical vacancies and source-record links.
- User decisions for uncertain duplicate cases.

**Outputs**
- Created, updated, unchanged or potentially duplicate outcomes.
- Lifecycle changes and audit-relevant diagnostics.

**Must not**
- Perform source retrieval or source-specific parsing.
- Rewrite original source provenance.
- Automatically merge uncertain records without an approved policy.

### 4.6 Candidate profile and CV

**Responsibilities**
- Maintain user-approved skills, experience, education, languages and preferences.
- Accept CV files through a controlled import boundary.
- Convert extraction output into proposed profile changes for user review.
- Track profile versions so match results can be interpreted later.

**Inputs**
- User edits and explicit import requests.
- Extracted candidate data from a parser/optional extraction service.

**Outputs**
- Validated profile updates and new profile versions.
- Reviewable extraction proposals, warnings and import outcomes.

**Must not**
- Treat extracted values as verified facts without user approval.
- Send CV/profile content to an external AI service unless the user has explicitly enabled and been informed about that processing.
- Own vacancy matching policy.

### 4.7 Matching engine

**Responsibilities**
- Calculate deterministic match signals from approved profile data and canonical vacancy data.
- Combine eligible deterministic and optional semantic signals according to a documented policy.
- Produce explanations, matched skills, gaps, assumptions, warnings and method/version metadata.
- Handle unavailable or incomplete inputs explicitly.

**Inputs**
- Versioned candidate profile and vacancy.
- Matching policy/configuration.
- Optional validated semantic signals from the AI gateway.

**Outputs**
- Structured `MatchResult`, including score/category where supported, component signals, explanation, limitations and input/policy versions.
- A deterministic result when AI is disabled or unavailable and sufficient deterministic data exists.

**Must not**
- Call a provider SDK directly.
- Infer negative facts from missing information.
- Present a score as a guarantee of suitability or employment.
- Modify the candidate profile or vacancy.

### 4.8 AI gateway

**Responsibilities**
- Isolate provider-specific APIs and model configuration.
- Enforce explicit enablement, data-minimization rules, timeouts and bounded usage.
- Submit only the fields needed for the requested task.
- Validate structured output against a versioned schema and record safe usage metadata.
- Return typed unavailable, timeout, rejected, invalid-output and success outcomes.

**Inputs**
- Explicitly authorized AI request with purpose and minimized payload.
- Provider/model configuration and output schema version.

**Outputs**
- Validated semantic signals or structured extraction suggestions.
- Safe diagnostics and usage metadata.

**Must not**
- Own business decisions, canonical data or matching policy.
- Make external processing implicit.
- Treat vacancy text, CV text or model output as trusted instructions.
- Log full CVs, personal notes, tokens or sensitive prompts by default.

### 4.9 Application tracking

**Responsibilities**
- Maintain saved-vacancy/shortlist state, application status and dated user activities.
- Validate allowed state transitions once the vocabulary is approved.
- Allow user corrections and retain the history needed for diary/report generation.

**Inputs**
- User commands to save, update status or record an activity.
- Canonical vacancy reference and relevant dates/details.

**Outputs**
- Updated application/tracking records and validation outcomes.
- Period-filtered activity data for reporting.

**Must not**
- Infer that an application was submitted from an external action unless explicitly integrated and confirmed.
- Generate NVA documents directly.
- Rewrite source vacancy facts.

### 4.10 Document and reporting

**Responsibilities**
- Build report datasets from confirmed tracking/activity records.
- Validate required fields and selected reporting period.
- Prepare NVA diary content for user review.
- Render through replaceable document/PDF adapters and support additional pages.
- Record output metadata and generation outcome.

**Inputs**
- User-selected period and document type.
- Confirmed activity records, template definition and user corrections.

**Outputs**
- Reviewable document model, validation report and generated file reference.
- Typed generation errors and metadata.

**Must not**
- Invent activity or fill missing required facts without user input.
- Claim official NVA acceptance before template/process validation.
- Embed PDF-library or DOCX-library details in domain logic.

### 4.11 Persistence and file storage

**Responsibilities**
- Implement repository and file-storage ports.
- Persist canonical records and relationships consistently.
- Manage schema migrations, file references and safe file operations.
- Support planned backup, restore, export and deletion workflows.

**Inputs**
- Repository operations and file-storage commands from application/infrastructure boundaries.

**Outputs**
- Persisted records, stable identifiers, file references and typed storage outcomes.

**Must not**
- Own business policy such as matching or duplicate decisions.
- Leak database-specific types into domain contracts.
- Store secrets or private user files in source control.

## 5. Dependency rules

The intended dependency direction is:

```text
Presentation
    |
    v
Application use cases
    |
    +------> Domain services and entities
    |
    +------> Outbound ports/contracts
                  ^
                  |
           Infrastructure adapters
             |       |       |
          Sources  Storage   AI/PDF
```

Rules:
- Domain code depends only on domain concepts and stable abstractions.
- Application code may depend on domain and port interfaces, not concrete provider SDKs.
- Infrastructure implements ports and may depend on external libraries.
- Presentation depends on application-facing contracts, not repositories or adapters.
- Components do not access another component's private tables/files directly.
- Shared utilities must remain technical and small; business rules belong to the owning component.
- Avoid circular dependencies. If two components need each other's behavior, introduce a narrowly scoped application service or contract and clarify ownership.

## 6. Key cross-component contracts

The following are conceptual contracts, not final programming-language declarations.

| Contract | Producer | Consumer | Minimum content |
|---|---|---|---|
| `SourceRecord` | Source adapter | Normalization | Source key, source record ID, retrieved time, source fields, provenance |
| `NormalizedVacancyCandidate` | Normalization | Vacancy identity/lifecycle | Canonical fields, source link, field warnings |
| `VacancyResolution` | Vacancy identity/lifecycle | Application workflow | Canonical vacancy ID, outcome, duplicate/review indicators |
| `ProfileSnapshot` | Candidate profile | Matching engine | Profile ID/version and approved attributes |
| `MatchEvaluationRequest` | Application workflow | Matching engine | Profile snapshot, vacancy version, policy reference |
| `MatchResult` | Matching engine | Application/presentation | Score/category, signals, explanation, gaps, versions, method |
| `SemanticAnalysisRequest` | Matching engine/profile workflow | AI gateway | Purpose, minimized payload, schema version, authorization context |
| `SemanticAnalysisResult` | AI gateway | Matching engine/profile workflow | Validated structured output, provider/model metadata, warnings |
| `ActivityRecord` | Application tracking | Reporting | Activity ID, type, date, confirmed details and source |
| `DocumentGenerationResult` | Document/reporting | Application/presentation | Outcome, file reference, validation messages, template/version |

Contracts should use stable domain-level values and typed outcomes. Avoid passing database rows, UI objects, raw HTTP responses or vendor SDK types across boundaries.

## 7. Failure handling and partial outcomes

| Failure | Owning component | Required behavior |
|---|---|---|
| One source unavailable | Source integration/application | Record source failure; continue independent sources; report partial success |
| Source returns malformed data | Source integration/normalization | Reject or quarantine affected record; retain safe diagnostics |
| Required canonical field missing | Normalization/validation | Preserve unknown value; issue warning or validation outcome according to field criticality |
| Possible duplicate | Vacancy identity/lifecycle | Keep records distinct pending configured rule or user review |
| AI disabled/unavailable | AI gateway/matching | Use deterministic path where possible; identify method and limitations |
| AI output invalid | AI gateway | Reject invalid output; do not silently coerce; use deterministic fallback where possible |
| Profile extraction uncertain | Candidate profile | Present proposal for user review; do not auto-approve |
| Storage write fails | Persistence/application | Report failure; do not claim success; avoid partial inconsistent state |
| Required diary data missing | Tracking/document reporting | Return field-level validation issues; allow correction |
| PDF rendering fails | Document/reporting | Preserve source activity; report generation failure and allow retry |

Retries must be bounded and used only for operations where retry is safe. Use idempotency keys or equivalent safeguards for operations that may be repeated.

## 8. Data ownership and consistency

- Candidate profile owns approved profile data and profile versions.
- Vacancy identity/lifecycle owns canonical vacancy identity and source-record relationships; source adapters own source-specific retrieval details.
- Matching engine owns match policy and match-result interpretation metadata; it references, rather than copies as authoritative, profile/vacancy versions.
- Application tracking owns user-entered application and activity history.
- Document/reporting owns generated-document metadata; source activity remains authoritative in tracking.
- Persistence implements storage but does not decide business ownership.

For updates crossing multiple components, application use cases coordinate the operation. Define transaction scope when the data model is designed. Avoid distributed transactions in the local MVP. Where a file and database record must be created together, define cleanup/recovery behavior for partial failure.

## 9. Privacy and trust boundaries

1. Local storage is the default location for profile, CV, tracking and generated documents in the MVP.
2. External source requests disclose only what is required to retrieve vacancies; do not send candidate profile data to job sources unless a separately reviewed feature requires it.
3. AI requests are disabled unless explicitly enabled by the user. CV/profile content requires explicit disclosure and consent before external processing.
4. Imported files, vacancy descriptions and AI outputs are untrusted input. Validate type, size, encoding and structure; do not execute embedded content.
5. Logs and diagnostics use identifiers and summarized error categories rather than full personal payloads.
6. Export and deletion workflows must account for database records, original files, generated files and backups; exact guarantees are to be specified in security/privacy work.
7. Credentials and tokens are stored outside source control and are not displayed in logs.

## 10. Suggested module/package layout

The following is illustrative and does not select a language or framework:

```text
src/
  presentation/
  application/
    use_cases/
    contracts/
  domain/
    vacancy/
    candidate/
    matching/
    tracking/
    reporting/
  ports/
    sources/
    repositories/
    ai/
    documents/
    files/
  infrastructure/
    sources/
    persistence/
    ai/
    documents/
    files/
  shared/
    configuration/
    observability/
```

A module may be split further when implementation complexity warrants it. Do not create empty packages solely to match this diagram.

## 11. Decisions deliberately left open

- Programming language, UI framework and exact package/module layout.
- Exact source adapter method signatures and first source selection.
- Canonical vacancy schema, identifiers and duplicate thresholds.
- Database schema, transaction boundaries and migration tooling.
- Matching weights, score thresholds and semantic-signal policy.
- AI provider/model, pricing, retention and quality evaluation.
- CV parser and supported file formats.
- NVA template field mapping and rendering library.
- Backup, restore, export and deletion guarantees.
- Whether any future web version requires separate deployment components.

These decisions belong to E02-03/E02-04/E02-05 and the relevant E03-E11 work. This document does not approve a technology choice.

## 12. Open questions for review

1. Are the proposed ownership boundaries clear, especially vacancy identity versus normalization and source integration?
2. Should shortlist be a separate logical capability or remain part of application tracking?
3. Should CV parsing be a sub-capability of candidate profile or a separate adapter behind a port?
4. Which operations need user confirmation, and which may run automatically after configuration?
5. What minimum audit history is required for duplicate decisions, profile edits and application activities?
6. Which failure outcomes must be visible to the user versus retained only as diagnostics?

## 13. Traceability

| Requirement area | Relevant components |
|---|---|
| Source collection and source failures | Source integration, application orchestration |
| Canonical data and validation | Normalization and validation |
| Deduplication and lifecycle | Vacancy identity and lifecycle |
| Profile and CV | Candidate profile and CV |
| Search and workflow | Presentation, application orchestration, vacancy components |
| Explainable hybrid matching | Matching engine, AI gateway |
| Shortlist and applications | Application tracking |
| NVA diary and reports | Application tracking, document and reporting |
| Privacy and security | All components; especially AI gateway, persistence and file storage |
| Local-first operation | Presentation, application, persistence and file storage |

Exact FR identifiers, NFR verification criteria and Gherkin scenario links must be mapped during requirements traceability review. This table is an initial mapping, not proof of complete coverage.

## 14. Completion criteria

- [ ] Each logical component has a clear responsibility and explicit exclusions.
- [ ] Data ownership is assigned and overlaps are identified.
- [ ] Dependency direction prevents domain-to-infrastructure coupling.
- [ ] Cross-component contracts and their minimum content are documented.
- [ ] Partial success and failure behavior are defined for key workflows.
- [ ] Privacy and trust boundaries are explicit, especially for AI and imported files.
- [ ] Transaction, idempotency and file/database consistency concerns are identified.
- [ ] Open decisions are assigned to follow-up work rather than prematurely finalized.
- [ ] Relevant requirements and scenarios are mapped, with gaps recorded.
- [ ] Project owner has reviewed and accepted the document.

**Current status:** Draft. These are proposed logical boundaries for the MVP; they do not mandate separate processes, microservices, a specific language, framework or database.