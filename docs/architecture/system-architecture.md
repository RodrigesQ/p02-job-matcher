# System Architecture

**Status:** Draft — pending review  
**Version:** 0.1  
**Related epic:** E02 — Architecture & technology decisions  
**Related issue:** E02-01 — Define system architecture  
**Last updated:** 2026-12-22

## 1. Purpose and goals

This document defines the proposed high-level architecture for Job Matcher. The product has two equally important goals: (1) provide a useful personal job-search assistant and (2) demonstrate maintainable software engineering in a portfolio project.

The initial product is local-first. The architecture should leave a credible path to a future web version without making the MVP a distributed system.

## 2. Architectural principles

1. **Modular monolith first:** one deployable application with explicit internal modules; no microservices without measured need.
2. **Local-first and user-controlled:** initial workflows run locally; backup, export and deletion are designed deliberately.
3. **Ports and adapters:** external job sources, AI providers, persistence and document formats are isolated behind replaceable interfaces.
4. **Canonical domain model:** source-specific vacancy data is mapped into one internal model while preserving provenance and source identifiers.
5. **Explainable matching:** users can see the factors behind a match; AI is not the sole basis for a recommendation.
6. **Deterministic fallback:** core search and matching remain useful when AI is disabled or unavailable.
7. **Human review:** users review extracted profile data, match explanations and generated documents.
8. **Privacy by design:** minimize personal data and make external processing explicit and controllable.
9. **Testability:** domain rules can be tested without network access, live AI services or a graphical interface.
10. **Incremental delivery:** build the smallest useful vertical slice before adding optional sources and capabilities.

## 3. System context and scope

The system supports one candidate who wants to collect vacancies, normalize and deduplicate them, maintain a candidate profile, search and compare vacancies, evaluate explainable matches, track applications, prepare an NVA job-search diary and generate activity reports.

The initial scope is an individual local application. Multi-tenant accounts, public recruiter workflows, collaborative hiring, automated applications and a production-scale hosted service are outside the MVP.

### External actors and systems

| Actor/system | Interaction |
|---|---|
| Candidate | Configures sources and profile; reviews vacancies, matches and reports |
| Job-source websites/APIs | Provide listings and vacancy details where access is permitted |
| Optional AI provider | Provides bounded semantic analysis when enabled |
| Local file system | Stores application data, imported files, templates and generated reports |
| NVA diary template | Reference for document fields and layout |
| Future web host | Possible future hosting environment; not an MVP dependency |

Source access depends on API availability, provider terms, access restrictions, rate limits and applicable law. Public website availability does not imply permission or technical feasibility for automated collection.

## 4. Proposed architecture style

Use a **modular monolith with hexagonal (ports-and-adapters) boundaries**. The initial system has one runtime/deployment boundary. Internal modules communicate through application services and explicit contracts. Infrastructure-specific code stays at the edges.

This gives the project testable boundaries without the operational cost of distributed services. If future evidence justifies extracting a module, its existing contract can guide that change.

### Logical layers

| Layer | Responsibility | Excludes |
|---|---|---|
| Presentation | User interaction, view state, display and input feedback | Scraping, matching rules, direct database access |
| Application | Use-case orchestration, workflow coordination and transaction boundaries | UI concerns and provider-specific parsing |
| Domain | Vacancy, candidate, skills, matching and tracking rules | Network, filesystem, UI and vendor SDKs |
| Ports/contracts | Interfaces for sources, persistence, AI, documents, clock and configuration | Provider implementations |
| Infrastructure/adapters | Database, file storage, source clients, AI clients and PDF generation | Duplicated product rules |

The language, UI framework, packaging and final deployment approach remain open technology decisions for E02-04 and related work.

## 5. Main components and responsibilities

### 5.1 Presentation/UI
Provides setup, source configuration, profile/CV review, vacancy search and details, matching explanations, shortlist, application tracking, NVA diary preview/export, reports and privacy/data settings. It calls application use cases and never accesses external sites or persistence directly.

### 5.2 Application orchestration
Coordinates use cases such as `CollectVacancies`, `SearchVacancies`, `EvaluateCandidateMatch`, `SaveVacancy`, `RecordApplicationActivity`, `GenerateNvaDiary` and `GenerateActivityReport`. Outcomes should distinguish success, validation problems, partial success and operational failure.

### 5.3 Job-source integration
Defines a common adapter contract and a separate adapter for each source. An adapter handles source-specific access, pagination, parsing, mapping and error translation. The contract should expose source identity/capabilities, retrieval criteria, source record identifiers, retrieval timestamps, records and typed outcomes.

Adapters use timeouts and configured rate limits, avoid uncontrolled retries and distinguish an empty result from a failed retrieval. One source failing must not discard successful results from other sources.

### 5.4 Normalization and validation
Maps source records into the canonical vacancy model: title, description, employer, location, salary, employment type, dates, skills and URL. It preserves source provenance, normalizes known formats without inventing missing values, and records validation warnings. Reprocessing an unchanged source record should not create a new logical vacancy merely because formatting differs.

### 5.5 Identity, deduplication and lifecycle
Uses stable source IDs where available and carefully designed fingerprints otherwise. Exact duplicates and probable duplicates are distinct outcomes. Preserve links to all source records; do not silently merge uncertain matches. Track meaningful changes and lifecycle states such as active, expired, closed, unavailable and reopened. Merge/split decisions should be reviewable and reversible where practical.

### 5.6 Candidate profile and CV processing
Stores user-reviewed skills, experience, education, languages and preferences. CV extraction proposes profile changes; extracted values are not trusted facts until reviewed. Original CV files and derived profile data need clear storage, retention and deletion behavior.

### 5.7 Matching engine
Combines deterministic signals (skills, experience, seniority, location, work arrangement, employment type, languages, salary constraints where available, preferences) with optional semantic signals. Returns a structured explanation: score/category, component signals, matched skills, gaps, assumptions, warnings and method/version metadata. Missing data must not be represented as a negative fact. A match is decision support, not a guarantee of suitability or employment.

### 5.8 AI gateway
Provides a provider-neutral boundary for optional AI. It handles provider selection, request shaping, timeout handling, response parsing, schema validation and usage metadata. It does not own core business rules. Prompts and output schemas are version-controlled. Vacancy text and imported content are untrusted data, not instructions. External processing of CV/profile data must be explicitly disclosed and controlled. AI can be disabled; deterministic behavior remains available.

### 5.9 Application tracking
Stores user-managed states and dated activities, for example saved, considering, applied, interview, offer, rejected, withdrawn or archived. Final vocabulary and transitions require product review. Users can correct records. These records are the source of truth for diary and activity reports.

### 5.10 Document and reporting generation
Builds report data through application/domain services and renders it using replaceable document adapters. The actual supplied NVA DOCX sample must be inspected to confirm fields, layout, required sections and page behavior. Support validation, preview/review and PDF export; allow additional pages when entries exceed one page. Do not claim official NVA acceptance before the format and process are confirmed. DOCX output is a separate decision.

Potential reports include activity over a selected period, applications/interviews, source effectiveness, matching-score analysis and skills gaps. Calculations must be explicit and reproducible.

### 5.11 Persistence and file storage
Use a persistence abstraction so business logic is not coupled to a database vendor. A local relational database is the leading direction; SQLite is a candidate, not an approved final selection. Keep structured records separate from imported/generated files. Define backup, restore, migration, export and deletion. Never commit local personal data, CVs, tokens or generated private reports to source control.

## 6. High-level component view

```text
Candidate
   |
Presentation / UI
   |
Application use cases
   |
   +--> Vacancy workflows ------> Source adapters ------> External job sources
   |          |
   |          +--> Normalize / validate / deduplicate
   |
   +--> Candidate profile -------> Profile storage
   |
   +--> Matching engine ---------> Optional AI gateway --> AI provider
   |          |
   |          +--> Deterministic matching fallback
   |
   +--> Tracking / reporting ----> Document adapter ------> PDF/template
   |
   +--> Persistence ports -------> Local database and files
```

This is a logical view, not a deployment diagram. E02-02 will refine component boundaries and contracts.

## 7. Main data flows

### 7.1 Vacancy collection
1. User or local workflow requests collection from enabled sources.
2. Orchestrator selects eligible adapters.
3. Adapters retrieve permitted data and return records, source identity, timestamps and diagnostics.
4. Normalization maps records to the canonical model.
5. Validation records missing/inconsistent fields.
6. Identity logic links source records to existing vacancies or creates new records.
7. Lifecycle logic records meaningful updates.
8. UI reports per-source results, warnings and partial failures.

A failed source must not discard successful results from other sources. Distinguish no data, partial data and failed operations.

### 7.2 Matching
1. Load the user-approved profile and vacancy.
2. Calculate deterministic signals.
3. If enabled and appropriate, request bounded semantic signals from the AI gateway.
4. Validate and combine signals using a documented matching policy.
5. Store or reproducibly recalculate the result (persistence policy remains open).
6. Show evidence, gaps, missing information and method limitations.

If AI fails or returns invalid output, return a deterministic result when sufficient data exists and identify the fallback method.

### 7.3 NVA diary/report
1. User selects a period and requests a document.
2. Load relevant user-confirmed activity.
3. Validate required fields and dates.
4. Let the user review and correct the data.
5. Render the agreed template and generate PDF.
6. Report success or a specific validation/generation error.
7. Allow preview, save and regeneration.

## 8. Key domain concepts

| Concept | Purpose |
|---|---|
| `CandidateProfile` | User-approved profile, preferences and profile version |
| `Skill` | Canonical skill used by profile, vacancy and matching |
| `Vacancy` | Canonical job opportunity |
| `VacancySourceRecord` | Source-specific ID and provenance linked to a vacancy |
| `Employer` | Employer identity where known |
| `MatchResult` | Explainable evaluation referencing profile/vacancy versions and method |
| `SavedVacancy` | User shortlist state |
| `Application` | User-managed application workflow |
| `ActivityRecord` | Dated job-search action used by diary and reports |
| `CollectionRun` | Collection attempt and per-source diagnostics |
| `GeneratedDocument` | Report metadata, period, template and output reference |

This is a conceptual inventory, not the final database schema. E02-03 must define attributes, identifiers, cardinalities, constraints and migrations.

## 9. Cross-cutting quality concerns

### Reliability
Use network/AI timeouts, bounded retries with backoff, source-specific rate limits and per-source failure isolation. Do not overwrite valid stored data with incomplete or malformed responses.

### Security and privacy
Keep credentials outside source control and ordinary logs. Minimize personal data sent to external providers. Validate imported files and external content; use safe file paths and never execute imported content. Provide user-controlled export and deletion. Document local data locations and backup implications.

### Observability
Record structured operational events for collection runs, adapter failures, AI calls, validation failures and document generation. Do not log CV contents, personal notes, tokens or full sensitive payloads unnecessarily.

### Performance and usability
Performance targets remain TBD in the NFRs. Support pagination, bounded batches and incremental updates. Communicate loading, partial success, validation warnings, errors and fallback behavior clearly.

## 10. Local-first MVP and future web evolution

**MVP:** one local application instance for one user; local persistence and file storage; explicit configuration for external sources and optional AI; no mandatory cloud account or hosted backend.

**Possible future web version:** authenticated accounts, authorization, web presentation adapter, server-side persistence, managed file storage, background jobs, tenant isolation, monitoring and deployment automation.

Do not implement speculative multi-tenancy, distributed queues or microservices in the MVP. Keep domain/application contracts independent of a single UI where practical.

## 11. Open decisions and ADR candidates

| ID | Open decision | Follow-up |
|---|---|---|
| ARCH-01 | Programming language and UI framework | E02-04 |
| ARCH-02 | Local database and migration approach | E02-05 |
| ARCH-03 | Source adapter contract and first feasible source | E03 |
| ARCH-04 | Canonical vacancy identity and deduplication policy | E04-E05 |
| ARCH-05 | CV formats and extraction scope | E06 |
| ARCH-06 | Deterministic matching signals and score policy | E07 |
| ARCH-07 | AI provider, privacy, cost and quality evaluation | E08 |
| ARCH-08 | NVA template fields and validation | E10 |
| ARCH-09 | Backup, restore, export and deletion guarantees | E11 |
| ARCH-10 | Packaging and future web deployment path | E12 |

Material decisions should be recorded under `docs/backlog/decisions/` with context, options, decision, consequences, date and status (proposed, accepted, rejected or superseded). Do not mark an unreviewed proposal as accepted.

## 12. Risks and mitigations

| Risk | Mitigation |
|---|---|
| Source blocks automation or changes its page | Prefer official APIs/feeds; isolate adapters; monitor failures; provide feasible manual/import alternatives |
| Incomplete/inconsistent source data | Preserve provenance, validate and show uncertainty |
| False duplicate merge | Separate exact/probable matches; conservative rules; review uncertain cases |
| AI inconsistency or outage | Validate structured output and retain deterministic fallback |
| Unexpected external disclosure of personal data | Explicit configuration, minimization and clear user-facing disclosure |
| Incorrect NVA template assumptions | Inspect actual sample and validate output before claiming compatibility |
| Premature architecture complexity | Modular monolith and evidence-based evolution |

## 13. Architecture verification

Before acceptance:
- review component responsibilities and dependency direction;
- walk through collection where one adapter fails and another succeeds;
- walk through matching with AI enabled, disabled and unavailable;
- identify local data and all data that may leave the machine;
- validate NVA assumptions against the actual supplied template in E10;
- map relevant FR/NFR requirements and Gherkin scenarios, recording gaps;
- review unresolved decisions and risks.

Detailed component contracts belong in E02-02; domain/data model in E02-03; technology and storage decisions in E02-04/E02-05.

## 14. Initial traceability

| Requirement area | Architecture coverage |
|---|---|
| Source integration | Sections 5.3, 7.1, 9 |
| Normalization, validation, provenance | Sections 5.4, 7.1, 8 |
| Deduplication and lifecycle | Sections 5.5, 7.1 |
| Candidate profile and CV | Sections 5.6, 8 |
| Search and vacancy workflow | Sections 5.1-5.2 |
| Explainable hybrid matching/fallback | Sections 5.7-5.8, 7.2 |
| Application tracking | Sections 5.9, 8 |
| NVA diary and reports | Section 5.10, 7.3 |
| Privacy, security, reliability | Section 9 |
| Local-first MVP and future evolution | Section 10 |

Exact FR/NFR identifiers and Gherkin scenario links must be confirmed during traceability review. This table is an initial mapping, not proof of complete test coverage.

## 15. Completion criteria

- [ ] Modular-monolith and ports-and-adapters proposal reviewed.
- [ ] Component responsibilities and boundaries are clear.
- [ ] Main data flows and failure paths are documented.
- [ ] Local-first MVP and future web evolution are distinguished.
- [ ] AI, privacy controls, explainability and deterministic fallback are addressed.
- [ ] Source access constraints and partial-failure behavior are addressed.
- [ ] NVA assumptions are tied to review of the actual template.
- [ ] Risks, open decisions and follow-up ownership are recorded.
- [ ] Relevant requirements/scenarios are mapped and gaps identified.
- [ ] Project owner has reviewed and accepted the document.

**Current status:** Draft. This document does not approve a specific language, framework, database, AI provider or hosting platform.