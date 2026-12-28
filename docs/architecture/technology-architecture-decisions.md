# Technology Architecture Decisions

**Epic:** E02 – Architecture & technology decisions  
**Issue:** E02-05  
**Status:** Draft  
**Version:** 0.1  
**Last updated:** 2026-12-23

## 1. Purpose

This document defines the decision-making framework and decision register for selecting the technologies and implementation approaches used by the Job Matcher project.

It does not automatically select a programming language, framework, database, UI toolkit, AI provider or other implementation technology.

The purpose is to make technology decisions explicit, traceable, comparable and reversible where practical.

Technology decisions must support both primary project goals:

1. Build a useful personal job-search assistant.
2. Develop a credible, maintainable portfolio project demonstrating software engineering practices.

## 2. Decision principles

Technology decisions must follow these principles:

- Requirements first: technology must support documented functional and non-functional requirements.
- Local-first: the initial solution should work locally without requiring a permanently available cloud service.
- Privacy by design: personal CV and job-search data must remain under user control.
- Human control: automated recommendations must not silently perform consequential user actions.
- Explainability: matching and other important system decisions should be understandable.
- Deterministic fallback: optional AI functionality must not be required for core system operation.
- Testability: components must support automated testing and isolated verification.
- Maintainability: prefer understandable solutions over unnecessary complexity.
- Portability: avoid unnecessary dependency on one provider or platform.
- Incremental delivery: select technologies when the relevant implementation scope is sufficiently understood.
- Evidence-based selection: document assumptions, trade-offs and verification results.
- Reversibility: identify migration and exit costs before accepting significant dependencies.

## 3. Decision lifecycle

Every architecture decision uses one of these statuses:

| Status | Meaning |
|---|---|
| Proposed | A decision or alternative has been identified. |
| Under evaluation | Alternatives and trade-offs are being assessed. |
| Accepted | The decision has been reviewed and explicitly accepted. |
| Deferred | The decision is intentionally postponed. |
| Superseded | A newer decision replaces the previous one. |

A decision must not be marked Accepted merely because an option appears convenient or familiar.

Deferred decisions must include the reason for postponement and the conditions that will trigger reconsideration.

## 4. Evaluation criteria

Evaluate relevant alternatives against the following criteria.

| Criterion | Evaluation question |
|---|---|
| Requirement fit | Does it satisfy the documented requirements? |
| Local-first support | Can the initial application operate locally? |
| Windows compatibility | Is it practical to develop and run on Windows? |
| Maintainability | Can the solution be understood and changed easily? |
| Testability | Can unit, integration and acceptance tests be implemented? |
| Privacy and security | Can sensitive user data be protected? |
| Integration fit | Does it support required job sources and document workflows? |
| Reliability | How does it behave during errors and partial failures? |
| Performance | Is it appropriate for expected data volume and workload? |
| Resource usage | Are CPU, memory, storage and runtime requirements reasonable? |
| Cost and licensing | Are licensing and operational costs acceptable? |
| Portability | How difficult would migration to another technology be? |
| Exit cost | Can the dependency be replaced without major redesign? |
| Portfolio value | Does it demonstrate relevant engineering skills? |

Not every criterion has equal importance for every decision. The decision record must explain which criteria matter most.

## 5. Architecture decision register

The following decisions are identified but remain open until evaluated.

| ID | Decision | Scope | Initial status |
|---|---|---|---|
| ADR-01 | Application structure and execution model | Desktop, local service, modular application or other model | Proposed |
| ADR-02 | Programming language and runtime | Main implementation language and runtime | Proposed |
| ADR-03 | Persistence technology | Database, file storage and migration approach | Proposed |
| ADR-04 | User interface technology | Desktop UI and possible future web UI | Proposed |
| ADR-05 | Job source integration approach | APIs, feeds, permitted web access and imports | Proposed |
| ADR-06 | AI and semantic capability | Provider, local model or no external AI | Proposed |
| ADR-07 | Document generation | DOCX, PDF and template handling | Proposed |
| ADR-08 | Testing and quality tooling | Test frameworks, linting, type checking and coverage | Proposed |
| ADR-09 | Packaging and configuration | Installation, settings and secrets management | Proposed |
| ADR-10 | Observability, backup and recovery | Logging, diagnostics, backup and restoration | Proposed |

## 6. Decision records

Each ADR must use the following structure.

### ADR template

- **ID:** Unique identifier.
- **Title:** Short description.
- **Status:** One of the defined lifecycle statuses.
- **Date:** Date of the decision.
- **Context:** Problem and requirements that require a decision.
- **Constraints:** Technical, operational, privacy and project constraints.
- **Options:** Realistic alternatives considered.
- **Evaluation:** Comparison against relevant criteria.
- **Decision:** Selected approach, or reason for deferral.
- **Consequences:** Benefits, limitations and new responsibilities.
- **Risks:** Known risks and mitigation.
- **Dependencies:** Other decisions affected.
- **Verification:** How the decision will be validated.
- **Review trigger:** Conditions requiring reconsideration.

A decision must not be accepted without documenting its important consequences and risks.

## 7. Decision-specific considerations

### ADR-01 – Application structure and execution model

Evaluate:

- Modular monolith versus more distributed approaches.
- Local application versus local service architecture.
- Clear separation between presentation, application logic and infrastructure.
- Whether future web access can be added without premature complexity.
- Windows deployment and maintenance requirements.

The current architectural direction is a modular monolith with clear component boundaries. The exact execution model remains open.

<!-- ADR01-CLARIFICATION -->
This is a conceptual architectural direction, not an accepted technology or execution-model decision. The execution model remains subject to an explicit ADR evaluation and approval.

### ADR-02 – Programming language and runtime

Evaluate:

- Windows development and execution support.
- Ecosystem maturity and available libraries.
- Type safety and maintainability.
- Automated testing support.
- Integration with document processing and job sources.
- Packaging and distribution.
- Portfolio relevance.

Do not select a language solely because it is popular.

### ADR-03 – Persistence technology

Evaluate:

- Local-first operation.
- Transaction and consistency support.
- Schema migration.
- Backup and restoration.
- Data portability and export.
- Privacy and deletion requirements.
- Development and testing complexity.

SQLite is a candidate, not an accepted decision.

The conceptual domain model must remain independent of a particular database schema.

<!-- ADR03-CLARIFICATION -->
Database schema migrations must be versioned, repeatable where practical, and verifiable. Migration and recovery procedures must be tested before they are relied upon.

### ADR-04 – User interface technology

Evaluate:

- Usability for searching, filtering and reviewing vacancies.
- Accessibility.
- Windows compatibility.
- Local deployment.
- Maintainability and testing.
- Future expansion possibilities.

Avoid implementing a separate web application unless requirements justify it.

### ADR-05 – Job source integration approach

Evaluate:

- Official APIs and permitted feeds.
- Import from user-provided files or links.
- Source terms and access restrictions.
- Rate limits and reliability.
- Source-specific adapters.
- Provenance and source metadata.
- Partial failures and retry behaviour.

The architecture must not assume that every website permits automated collection.

<!-- ADR05-CLARIFICATION -->
Each source adapter must operate independently. A failure, timeout or access restriction affecting one source must not prevent collection from other available sources. Partial results and source-specific failures must remain observable.

### ADR-06 – AI and semantic capability

Evaluate:

- External provider versus local model versus deterministic-only operation.
- Privacy and personal data processing.
- Cost and usage limits.
- Availability and latency.
- Output validation.
- Provider portability.
- Deterministic fallback.

AI must remain optional. Core matching and application workflows must continue to function without an AI provider.

AI-generated results must be treated as untrusted until validated.

<!-- ADR06-CLARIFICATION -->
AI must not independently confirm NVA diary activities, submit job applications or perform other consequential user actions. Such actions remain under explicit human control.

### ADR-07 – Document generation

Evaluate:

- DOCX and PDF generation.
- Template compatibility.
- Unicode and Latvian language support.
- Formatting consistency.
- Reproducibility.
- Validation of generated documents.

The actual NVA document template must be inspected before claiming compatibility with NVA reporting requirements.

### ADR-08 – Testing and quality tooling

Evaluate:

- Unit and integration testing.
- Acceptance tests based on Gherkin scenarios.
- Test isolation and repeatability.
- Static analysis and formatting.
- CI compatibility.
- Test data and fixtures.

Testing strategy must support TDD and the documented requirements.

### ADR-09 – Packaging and configuration

Evaluate:

- Local installation and updates.
- Configuration management.
- Separation of development and production settings.
- Secret storage.
- Data directory management.
- Backup and recovery.
- Windows compatibility.

Secrets must not be committed to source control.

### ADR-10 – Observability, backup and recovery

Evaluate:

- Structured logging.
- Correlation and request identifiers.
- Error diagnostics.
- Sensitive data redaction.
- Backup frequency and retention.
- Recovery procedures.
- User-visible error handling.

Logs must not unnecessarily expose CV content, personal data or authentication secrets.

<!-- ADR10-CLARIFICATION -->
Backup and recovery verification must include restoration tests. The existence of a backup file alone is not sufficient evidence that data can be successfully restored.

## 8. Cross-decision dependencies

Decisions are related and must be evaluated together where necessary.

| Decision | Related decisions | Dependency |
|---|---|---|
| ADR-01 | ADR-02, ADR-04, ADR-09 | Execution model affects language, UI and packaging. |
| ADR-02 | ADR-03, ADR-04, ADR-07, ADR-08 | Language affects available libraries and tooling. |
| ADR-03 | ADR-01, ADR-02, ADR-10 | Persistence depends on runtime and backup approach. |
| ADR-04 | ADR-01, ADR-02, ADR-08 | UI choice affects application structure and testing. |
| ADR-05 | ADR-01, ADR-02, ADR-08 | Integration approach affects adapters and testing. |
| ADR-06 | ADR-02, ADR-03, ADR-05 | AI integration affects privacy, data flow and runtime. |
| ADR-07 | ADR-02, ADR-03, ADR-08 | Document generation affects libraries and validation. |
| ADR-09 | ADR-01, ADR-02, ADR-03 | Packaging depends on application and storage choices. |
| ADR-10 | ADR-01, ADR-03, ADR-09 | Recovery depends on execution and persistence model. |

## 9. Risks of premature technology selection

The following risks must be considered:

- Selecting a database before data ownership and lifecycle rules are sufficiently clear.
- Selecting an AI provider before privacy and fallback requirements are established.
- Selecting a UI framework before the interaction requirements are understood.
- Choosing an integration approach that violates source access restrictions.
- Introducing distributed architecture without a demonstrated need.
- Depending on proprietary services without a migration strategy.
- Optimising performance before realistic workload assumptions exist.
- Selecting libraries without checking licence and maintenance status.

## 10. Verification scenarios

The decision process must be verifiable.

1. Every proposed technology decision has a unique ADR identifier.
2. Every ADR has a lifecycle status.
3. Accepted decisions include context, alternatives and consequences.
4. Deferred decisions explain why they are postponed.
5. Relevant requirements are linked to decisions.
6. Cross-decision dependencies are documented.
7. No candidate technology is represented as an accepted choice without explicit approval.
8. Privacy and security implications are considered for decisions involving personal data.
9. AI-related decisions preserve deterministic fallback.
10. Document-generation decisions include validation of actual output.

## 11. Open questions

- Which implementation language best balances maintainability, Windows support and portfolio value?
- What is the simplest practical local execution model?
- Which persistence option best supports versioning, provenance and backup?
- What UI approach is appropriate for the initial scope?
- Which job sources provide permitted and reliable integration methods?
- Is external AI justified by measurable improvements?
- What are the actual NVA document compatibility requirements?
- Which packaging approach is practical for the intended user?
- What recovery objectives are appropriate for a personal local application?

These questions must be resolved through explicit decisions rather than assumptions.

## 12. Traceability

Technology decisions must be traceable to:

- E01 product vision and requirements.
- E02-01 system architecture.
- E02-02 component boundaries.
- E02-03 domain and data model.
- E02-04 API and integration contracts.
- Relevant functional and non-functional requirements.
- Relevant Gherkin acceptance scenarios.

The decision register must be updated when an ADR is accepted, deferred or superseded.

## 13. Completion criteria

This document is ready for consolidated E02 review when:

- All ten ADR topics are registered.
- Decision principles and evaluation criteria are documented.
- Decision lifecycle is defined.
- Cross-decision dependencies are documented.
- Open questions and verification scenarios are included.
- No technology is incorrectly presented as selected.
- Consistency with the other E02 documents has been reviewed.

**Current document status: Draft.**
