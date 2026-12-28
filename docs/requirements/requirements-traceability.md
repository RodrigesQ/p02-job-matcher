# Requirements Traceability Matrix

**Project:** P02 Job Matcher  
**Version:** 0.1  
**Status:** Draft — Pending review  
**Purpose:** Connect product requirements, MVP scope, Gherkin scenarios and future automated tests.

## 1. Traceability conventions

| ID prefix | Description |
|---|---|
| FR | Functional requirement |
| NFR | Non-functional requirement |
| MVP | MVP capability |
| GHR | Gherkin feature specification |
| TST | Future automated test identifier |

A requirement is considered covered by a Gherkin scenario when the scenario verifies its observable expected behaviour. The existence of a feature file alone does not establish complete coverage.

## 2. Functional requirement coverage

| Requirement area | Requirement IDs | Gherkin feature | Coverage status |
|---|---|---|---|
| Vacancy source integrations | FR-SRC-001–004 | vacancy_sources.feature | Initial scenarios drafted |
| Vacancy data and normalization | FR-DATA-001–005 | vacancy_data.feature | Initial scenarios drafted |
| Candidate profile and CV | FR-PROFILE-001–003 | candidate_profile.feature | Initial scenarios drafted |
| Search and filtering | FR-SEARCH-001–004 | vacancy_search.feature | Initial scenarios drafted |
| Hybrid matching | FR-MATCH-001–005 | hybrid_matching.feature | Initial scenarios drafted |
| Application tracking | FR-TRACK-001–003 | application_tracking.feature | Initial scenarios drafted |
| NVA diary and reports | FR-REPORT-001–004 | nva_diary.feature; reporting_and_privacy.feature | Initial scenarios drafted |
| User control and privacy | FR-CONTROL-001–003 | reporting_and_privacy.feature | Initial scenarios drafted |

**Important:** Requirement ID ranges are provisional references to the functional requirements document. Individual requirement-to-scenario mapping must be confirmed during review.

## 3. Non-functional requirement coverage

| NFR area | Expected verification approach | Current Gherkin coverage |
|---|---|---|
| Performance | Measured performance tests | Not yet specified |
| Reliability | Failure and recovery scenarios | Partially drafted |
| Security | Security tests and review | Not yet specified |
| Privacy | Data handling and privacy tests | Partially drafted |
| Maintainability | Code quality and architecture checks | Not applicable to current feature scenarios |
| Testability | Automated test strategy | To be defined |
| Usability | User workflow and usability evaluation | Partially represented |
| Compatibility | Platform and environment tests | Not yet specified |
| Observability | Logging and diagnostics tests | Partially represented |
| Development workflow | CI and repository checks | Not yet specified |

## 4. MVP capability traceability

| MVP capability | Related requirement area | Gherkin feature |
|---|---|---|
| Local-first operation | NFR-REL, NFR-SEC, NFR-PRIV | To be expanded |
| One permitted live vacancy source | FR-SRC | vacancy_sources.feature |
| Vacancy normalization | FR-DATA | vacancy_data.feature |
| Duplicate detection | FR-DATA | To be expanded |
| Candidate profile | FR-PROFILE | candidate_profile.feature |
| Vacancy browsing and filtering | FR-SEARCH | vacancy_search.feature |
| Explainable hybrid matching | FR-MATCH | hybrid_matching.feature |
| Shortlist and tracking | FR-TRACK | application_tracking.feature |
| NVA diary PDF (post-MVP) | FR-REPORT | nva_diary.feature |
| Extended reports (post-MVP) | FR-REPORT | reporting_and_privacy.feature |
| Automated quality checks | NFR-TEST, NFR-DEV | To be defined |

## 5. Gherkin coverage inventory

| Feature file | Primary responsibility | Review status |
|---|---|---|
| vacancy_sources.feature | Source collection and failure handling | Draft |
| vacancy_data.feature | Normalization and validation | Draft |
| candidate_profile.feature | Candidate information management | Draft |
| vacancy_search.feature | Search and filtering | Draft |
| hybrid_matching.feature | Matching and deterministic fallback | Draft |
| application_tracking.feature | Shortlist and application history | Draft |
| nva_diary.feature | NVA diary generation | Draft |
| reporting_and_privacy.feature | Reports and privacy | Draft |

## 6. Future automated test traceability

Each approved Gherkin scenario should receive a stable test identifier when automated tests are designed.

Proposed convention:

- `TST-SRC-*` — source integration tests
- `TST-DATA-*` — data processing tests
- `TST-PROFILE-*` — candidate profile tests
- `TST-SEARCH-*` — search tests
- `TST-MATCH-*` — matching tests
- `TST-TRACK-*` — application tracking tests
- `TST-NVA-*` — NVA diary tests
- `TST-REPORT-*` — reporting tests
- `TST-SEC-*` — security and privacy tests

No test implementation is included in this issue.

## 7. Known coverage gaps

The following areas require additional scenarios or explicit verification criteria:

1. Exact and probable vacancy duplicate detection.
2. Vacancy update and expiration lifecycle.
3. CV import errors and unsupported formats.
4. Search sorting and combined filters.
5. Matching score calculation and score interpretation.
6. AI provider timeout, malformed output and unavailable service.
7. User correction of extracted candidate information.
8. Data export, deletion and retention.
9. Local-first operation and recovery after interruption.
10. Performance and compatibility verification.
11. Logging without exposing sensitive personal information.
12. CI quality gates and test execution.

## 8. Review rules

- Every approved functional requirement must map to at least one verification method.
- Critical user journeys must have positive and negative scenarios.
- Non-functional requirements must have measurable verification criteria where practical.
- Missing coverage must be explicitly recorded rather than assumed.
- Test identifiers must remain stable after automated tests are implemented.
- Changes to requirements must trigger a traceability review.

## 9. Current limitations

This matrix is an initial mapping, not proof of complete requirements coverage.

The requirement IDs, feature references and coverage statuses must be verified against the actual approved requirement documents. NFR coverage requires dedicated verification criteria beyond ordinary functional Gherkin scenarios.

## 10. Definition of completion

- [ ] All functional requirements are mapped individually.
- [ ] All NFRs have a verification method.
- [ ] All MVP capabilities have traceable acceptance criteria.
- [ ] Every Gherkin scenario has a requirement reference.
- [ ] Critical coverage gaps are resolved or accepted.
- [ ] Future test identifiers are defined.
- [ ] Traceability has been reviewed and approved.
