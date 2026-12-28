# Functional Requirements — P02 Job Matcher

| Field | Value |
|---|---|
| Document ID | FR-001 |
| Version | 0.1 |
| Status | Draft |
| Review status | Pending review |
| Related Epic | E01 — Product vision & requirements |
| Related Issue | E01-03 |
| Last updated | 2026-12-22 |

## 1. Purpose

This document defines the functional requirements for P02 Job Matcher. It translates the product vision and user journeys into identifiable, testable system capabilities.

The requirements cover the complete product roadmap. The first demonstrable MVP prioritizes one permitted live vacancy source, candidate CV/profile input, normalized vacancies, explainable matching and original source links. Application tracking, NVA diary generation and extended reporting remain planned capabilities and are not blockers for the first end-to-end demonstration.

This document defines expected system behaviour. It does not prescribe a final technical architecture or implementation.

## 2. Scope and priority definitions

### 2.1 Priority levels

- **P0 — Essential:** Required for the first demonstrable end-to-end MVP.
- **P1 — Planned:** Important product capability, but not a blocker for the first MVP demonstration.
- **P2 — Optional:** Future enhancement; not required for the initial release.

The detailed three-day MVP boundary and source conditions are described in `docs/requirements/MVP_CV_JOB_MATCHING_AND_SOURCES.md`. This functional requirements document describes the broader product roadmap; priorities must remain consistent with that MVP boundary. Its review status remains Draft / Pending review until formally approved.

### 2.2 Functional areas

1. Vacancy source integration.
2. Vacancy normalization and validation.
3. Duplicate detection and vacancy lifecycle.
4. Candidate profile and CV information.
5. Vacancy search, filtering and presentation.
6. Hybrid vacancy matching and explanations.
7. Shortlist and application tracking.
8. NVA job-search activity diary.
9. Extended reporting.
10. User control, review and error handling.

## 3. Vacancy source integration

### FR-SRC-001 — Source configuration

**Priority:** P0

The system shall maintain a configurable list of vacancy sources and their integration status.

The initial source selection shall be determined by feasibility, data accessibility, relevance and applicable access conditions.

**Acceptance criteria:**
- Each configured source has a unique identifier and display name.
- Source status and integration availability can be represented.
- Unsupported or unavailable sources are not presented as successfully integrated.

### FR-SRC-002 — Extensible support for multiple vacancy sources

**Priority:** P1

The system should support adding multiple independent vacancy sources through source-specific integration components. The first demonstrable MVP requires only one permitted live source; the adapter contract should allow additional sources to be added later.

Candidate roadmap sources include NVA CVVP, CV.lv and CVMarket.lv. Their inclusion in the roadmap does not establish permission for automated collection or republication.

**Acceptance criteria:**
- Vacancy records retain their original source reference.
- Source-specific processing does not require the entire collection workflow to be redesigned.
- Only sources with an individually verified and permitted collection method are enabled.
- Additional live sources are not required to accept the first MVP.

### FR-SRC-003 — Source access and failure handling

**Priority:** P0

The system shall handle source unavailability, access restrictions, invalid responses and temporary collection failures without corrupting previously collected data.

**Acceptance criteria:**
- Failed collection attempts are identifiable.
- Failure information includes the affected source and an understandable reason where available.
- Previously stored vacancy data remains available after a collection failure.
- The system respects applicable API conditions, access restrictions and source terms.

### FR-SRC-004 — Collection history

**Priority:** P1

The system should retain collection execution information, including source, execution time, outcome and relevant error details.

**Acceptance criteria:**
- Collection executions can be distinguished.
- Successful and failed executions can be reviewed.
- Collection history does not silently overwrite vacancy provenance.

## 4. Vacancy data processing

### FR-DATA-001 — Canonical vacancy representation

**Priority:** P0

The system shall represent collected vacancies using a common canonical data structure regardless of the original source.

The structure shall support, where available:

- Vacancy title and description.
- Employer name.
- Original vacancy URL and source.
- Publication and collection dates.
- Location and work arrangement.
- Salary range and currency.
- Employment type and working conditions.
- Required and desirable skills.
- Experience and education requirements.
- Application instructions and deadline.

**Acceptance criteria:**
- Vacancies from different sources can be represented in the common structure.
- Missing source fields are represented as unknown or unavailable, not invented.
- Original source information remains traceable.

### FR-DATA-002 — Data normalization

**Priority:** P0

The system shall normalize relevant vacancy fields to support consistent searching, filtering and matching.

**Acceptance criteria:**
- Location, salary, currency and employment information use consistent representations where conversion is possible.
- Original values can be retained when normalization changes their representation.
- Unrecognized values are not silently converted into incorrect values.

### FR-DATA-003 — Vacancy validation

**Priority:** P0

The system shall validate collected vacancy records before making them available for matching.

**Acceptance criteria:**
- Records missing essential identifying information are rejected or marked incomplete.
- Invalid field values are identifiable.
- Validation results can be distinguished from collection failures.

### FR-DATA-004 — Duplicate detection

**Priority:** P0

The system shall identify exact and probable duplicate vacancies collected from different sources.

**Acceptance criteria:**
- Exact duplicates can be identified using stable vacancy identifiers or comparable attributes.
- Probable duplicates can be flagged for further evaluation.
- The original source references are retained.
- Uncertain matches are not silently treated as confirmed duplicates.

### FR-DATA-005 — Vacancy lifecycle

**Priority:** P1

The system should track relevant vacancy changes, including updated details, expired vacancies and unavailable source links.

**Acceptance criteria:**
- A vacancy can be marked active, expired or unavailable.
- Relevant changes can be distinguished from the original collected record.
- Historical application information is not deleted when a vacancy expires.

## 5. Candidate profile and CV

### FR-PROFILE-001 — Candidate profile

**Priority:** P0

The system shall allow the user to maintain a candidate profile containing relevant employment preferences and professional information.

The profile may include:

- Skills and competencies.
- Professional experience.
- Education.
- Languages and proficiency.
- Preferred location and work arrangement.
- Desired employment type.
- Salary expectations.
- Other matching preferences.

**Acceptance criteria:**
- The user can create and edit profile information.
- Optional information can remain unspecified.
- Profile information is available to the matching process.
- The user can review the information used for matching.

### FR-PROFILE-002 — CV information import

**Priority:** P1

The system should support importing CV information from an agreed input format, subject to technical feasibility.

**Acceptance criteria:**
- Supported input formats are explicitly identified.
- Extracted information can be reviewed before being added to the candidate profile.
- Uncertain or missing information is not presented as confirmed fact.
- The original CV is not modified without user approval.

### FR-PROFILE-003 — Skills representation

**Priority:** P0

The system shall represent candidate skills in a consistent form suitable for comparison with vacancy requirements.

**Acceptance criteria:**
- Skills can be added, edited and removed.
- Related skill terms can be represented without losing the original wording.
- The user can review extracted or suggested skills.

## 6. Vacancy search and presentation

### FR-SEARCH-001 — Vacancy browsing

**Priority:** P0

The system shall allow the user to browse collected vacancies.

**Acceptance criteria:**
- The user can view the available vacancy list.
- Each vacancy displays its title, employer, source and available key information.
- The user can access the original vacancy source when a valid URL is available.

### FR-SEARCH-002 — Vacancy filtering

**Priority:** P0

The system shall allow filtering vacancies using available structured fields.

Initial filter candidates include location, employment type, work arrangement, salary, source, skills and matching score.

**Acceptance criteria:**
- Filters can be applied to the available vacancy collection.
- Missing data does not produce misleading filter results.
- The user can remove or change applied filters.

### FR-SEARCH-003 — Vacancy sorting

**Priority:** P1

The system should allow sorting vacancies by relevant attributes, including publication date and matching score.

**Acceptance criteria:**
- Sorting order is clear to the user.
- Vacancies without the selected value are handled consistently.

### FR-SEARCH-004 — Vacancy details

**Priority:** P0

The system shall present the available details of an individual vacancy, including its source and matching explanation where available.

**Acceptance criteria:**
- The vacancy detail view distinguishes original source data from normalized values.
- Missing information is identified as unavailable.
- The original vacancy URL is accessible when available.

## 7. Hybrid vacancy matching

### FR-MATCH-001 — Deterministic matching criteria

**Priority:** P0

The system shall evaluate vacancies against configurable candidate criteria using deterministic rules.

Initial criteria include:
- Skills.
- Professional experience.
- Location and work arrangement.
- Salary expectations.
- Employment conditions.
- Language requirements.

**Acceptance criteria:**
- Matching criteria are identifiable.
- Rule-based results are reproducible for the same input data and configuration.
- Missing information is not automatically interpreted as a match.

### FR-MATCH-002 — Semantic skills similarity

**Priority:** P1

The system should support semantic comparison of candidate skills and vacancy requirements to identify related terminology and potentially relevant competencies.

**Acceptance criteria:**
- Semantic similarity is distinguishable from exact skill matches.
- Related or suggested skills can be inspected.
- Semantic results do not silently replace the original vacancy or profile data.

### FR-MATCH-003 — Combined matching score

**Priority:** P0

The system shall combine deterministic criteria and, when available, semantic similarity into an explainable matching result.

**Acceptance criteria:**
- The combined score follows a documented scoring approach.
- The contribution of relevant criteria can be explained.
- Missing or unavailable inputs are handled explicitly.
- The result is not presented as an objective guarantee of employment suitability.

### FR-MATCH-004 — Matching explanation and skills gaps

**Priority:** P0

The system shall explain relevant reasons for a matching result and identify missing or insufficiently evidenced skills where possible.

**Acceptance criteria:**
- Positive matching factors can be reviewed.
- Missing or weaker matching factors can be reviewed.
- Suggested related skills are distinguished from confirmed candidate skills.

### FR-MATCH-005 — Deterministic fallback

**Priority:** P0

The system shall retain a usable deterministic matching mode when an AI or semantic matching service is unavailable.

**Acceptance criteria:**
- Matching remains available without an external AI service.
- Fallback behaviour is identifiable.
- The system does not fabricate semantic results when the service is unavailable.

## 8. Shortlist and application tracking

### FR-TRACK-001 — Saved vacancies

**Priority:** P0

The system shall allow the user to save vacancies for later review.

**Acceptance criteria:**
- A vacancy can be added to and removed from the shortlist.
- Saved vacancies remain identifiable independently of the current search results.
- Expired vacancies can remain visible in historical context.

### FR-TRACK-002 — Application activity

**Priority:** P0

The system shall allow the user to record job-search and application activities associated with vacancies.

Activities may include reviewing a vacancy, preparing an application, submitting an application, receiving a response and attending an interview.

**Acceptance criteria:**
- An activity can be associated with a vacancy when applicable.
- The user can record its date, type and relevant notes.
- Activity history can be reviewed.

### FR-TRACK-003 — Application status

**Priority:** P0

The system shall allow the user to maintain an application status.

Initial statuses may include planned, in progress, submitted, interview, offer, rejected and withdrawn.

**Acceptance criteria:**
- The user can change an application status.
- Status changes do not erase previous activity records.
- The user can distinguish vacancies without an application from submitted applications.

## 9. NVA diary and extended reporting

### FR-REPORT-001 — Job-search activity data

**Priority:** P1

The system shall maintain the information required to generate a job-search activity diary based on the user-provided NVA DOCX sample.

Potential fields include:
- User name and other required personal details.
- NVA branch.
- Vacancy and position.
- Employer.
- Application method.
- Contact information.
- Activity date and source.
- Activity result and rejection reason.
- Diary submission date.
- Attachments and NVA receipt date, where applicable.

The final field set and layout must be confirmed against the supplied sample and reviewed requirements.

**Acceptance criteria:**
- Required fields are mapped to the source template.
- Field meanings are preserved where technically feasible.
- Missing required information is reported before generation.
- Personal identity data is not included in analytical reports by default.

### FR-REPORT-002 — NVA diary PDF

**Priority:** P1

The system shall generate an NVA job-search activity diary as a PDF based on the approved interpretation of the supplied DOCX template.

**Acceptance criteria:**
- The PDF preserves the original form structure and field meanings as far as technically feasible.
- The initial layout supports four vacancy activity sections as indicated by the sample.
- Additional pages can be generated when more activities need to be included.
- The user can preview the document before saving or submitting it.
- The user can review and confirm the generated information.
- The PDF is suitable for viewing, saving and printing.
- The system does not guarantee acceptance by NVA.

### FR-REPORT-003 — Extended activity reports

**Priority:** P1

The system should generate extended job-search activity reports for a user-selected period.

Potential report content includes:
- Activity summaries.
- Application and interview statistics.
- Vacancy source effectiveness.
- Matching score analysis.
- Skills gap analysis.

**Acceptance criteria:**
- The user can select a date range.
- Available report filters are clearly identified.
- Statistics are based on recorded data.
- The report distinguishes unavailable data from zero values.
- The user can review the report before generation is finalized.

### FR-REPORT-004 — PDF report output

**Priority:** P1

The system should support PDF output for extended reports.

Additional output formats may be evaluated separately.

**Acceptance criteria:**
- Generated reports identify the selected period.
- Report content is readable and suitable for saving or printing.
- The user can review the report before finalizing it.

## 10. Privacy, control and error handling

### FR-CONTROL-001 — User review and approval

**Priority:** P0

The system shall allow the user to review and confirm important generated or extracted information before it is used in consequential outputs.

**Acceptance criteria:**
- Extracted profile information can be reviewed.
- Generated NVA diary information can be reviewed before finalization.
- Analytical reports can be reviewed before generation is finalized.

### FR-CONTROL-002 — Sensitive data minimization

**Priority:** P0

The system shall minimize the collection and use of personal and sensitive information to what is necessary for the agreed functionality.

**Acceptance criteria:**
- Personal identity information is not included in analytical reports by default.
- Sensitive information is not sent to external services without an explicitly reviewed and authorized data flow.
- Data handling requirements are documented before implementation.

### FR-CONTROL-003 — Understandable errors

**Priority:** P0

The system shall provide understandable feedback when an operation cannot be completed.

**Acceptance criteria:**
- Errors identify the affected operation where possible.
- The user can distinguish validation errors from external service failures.
- An error does not silently present incomplete output as successful.

## 11. MVP boundary

The following capabilities are proposed for the MVP, subject to final approval in E01-05:

- A selected and feasible initial set of vacancy sources.
- Vacancy normalization, validation and duplicate detection.
- Candidate profile management.
- Deterministic matching with explainable results.
- Semantic matching where feasible, with deterministic fallback.
- Vacancy browsing, filtering and shortlist.
- Application activity tracking.
- NVA diary PDF generation based on the supplied template.
- Basic extended PDF reporting.
- Automated tests and CI checks.

The following are not assumed to be MVP requirements:

- Integration with every candidate vacancy source.
- Advanced AI or custom model training.
- Complex predictive analytics.
- Full web application deployment.
- Guaranteed acceptance of generated documents by NVA.

## 12. Open decisions

The following decisions remain open and must be resolved in the relevant backlog tasks:

1. Which vacancy sources are feasible and should be prioritized?
2. Which collection methods are permitted for each source?
3. Which candidate profile fields are mandatory?
4. Which matching criteria and weights should be used?
5. Which semantic matching provider or model, if any, should be selected?
6. What is the final vacancy identity and duplicate resolution strategy?
7. Which NVA DOCX fields and layout constraints are mandatory?
8. Which extended reports are essential for the MVP?
9. Which data storage and retention rules should apply?

## 13. Traceability

| Requirement group | Related backlog area |
|---|---|
| Vacancy source integration | E03 |
| Vacancy data processing | E04, E05 |
| Candidate profile and CV | E06 |
| Hybrid vacancy matching | E07, E08 |
| Vacancy search and presentation | E09 |
| Shortlist and application tracking | E09 |
| NVA diary and reporting | E10 |
| Privacy, quality and error handling | E11 |
| CI and delivery process | E12 |

Detailed Gherkin scenarios and requirement-to-test traceability will be expanded in E01-06 and E01-07.

## 14. Review status

This document is a draft. Requirements, priorities, MVP boundaries and open decisions require review before approval.

No implementation is authorized by this document alone.
