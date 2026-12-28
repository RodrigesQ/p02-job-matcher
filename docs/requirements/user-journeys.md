# User Journeys

**Project:** P02 Job Matcher  
**Version:** 0.1  
**Status:** Draft — Pending review

## 1. Primary user

The primary user is an individual job seeker who wants to organize job-search activities, discover relevant vacancies, evaluate matching opportunities and maintain application records.

The product also serves as a professional portfolio project demonstrating software engineering, testing, integrations and AI-assisted development.

## 2. Journey: Initial setup

**Goal:** Prepare the application for personal use.

1. The user starts the application.
2. The user reviews the application purpose and available capabilities.
3. The user configures basic preferences.
4. The user creates or imports a candidate profile.
5. The user reviews extracted information.
6. The user corrects or confirms profile information.
7. The application saves the profile.

**Alternative flows:**
- The user skips optional profile fields.
- CV import fails or uses an unsupported format.
- Extracted information is incomplete or incorrect.
- The user cancels profile creation.

**Expected outcome:** A usable candidate profile exists, with unknown information kept distinct from confirmed information.

## 3. Journey: Vacancy collection

**Goal:** Collect vacancies from supported sources.

1. The user reviews available vacancy sources.
2. The user enables or configures supported sources.
3. The user starts or schedules collection.
4. The application retrieves available vacancy information.
5. The application normalizes the collected data.
6. The application records source provenance.
7. The application reports collection results and source failures.

**Alternative flows:**
- A source is unavailable.
- A source restricts access.
- A source returns incomplete information.
- A source returns malformed data.
- One source fails while other sources remain available.

**Expected outcome:** Valid collected vacancies are available for review without losing source information.

## 4. Journey: Vacancy discovery and evaluation

**Goal:** Find vacancies relevant to the candidate.

1. The user opens the vacancy list.
2. The user searches or applies filters.
3. The user sorts the results.
4. The user opens a vacancy.
5. The user reviews vacancy details and source information.
6. The user reviews matching results and explanations.
7. The user decides whether to shortlist the vacancy.

**Alternative flows:**
- No vacancies match the selected filters.
- Some vacancy fields are unavailable.
- The source vacancy is no longer available.
- Matching information is incomplete.

**Expected outcome:** The user can evaluate opportunities and understand the available matching information.

## 5. Journey: Matching and skills analysis

**Goal:** Understand how well a vacancy matches the candidate profile.

1. The application compares candidate information with vacancy requirements.
2. Deterministic matching evaluates available criteria.
3. Semantic matching may provide additional similarity information when available.
4. The application combines supported matching results.
5. The application presents matching factors and potential skills gaps.
6. The user reviews the explanation.

**Alternative flows:**
- An AI provider is unavailable.
- AI output is invalid or incomplete.
- Candidate information is insufficient.
- A skill is semantically related but is not an exact match.

**Expected outcome:** The user receives an explainable result. Deterministic matching remains available when AI functionality fails.

## 6. Journey: Shortlist and application tracking

**Goal:** Manage selected vacancies and application progress.

1. The user saves a vacancy.
2. The vacancy appears in the shortlist.
3. The user decides to apply.
4. The user records the application.
5. The user updates application status.
6. The user records relevant activities, dates and notes.
7. The user reviews application history.

**Alternative flows:**
- The user removes a vacancy from the shortlist.
- The vacancy expires or disappears from its source.
- The user corrects an application record.
- An activity is entered with incomplete information.

**Expected outcome:** Application records and activity history remain available for job-search reporting.

## 7. Journey: NVA diary preparation (post-MVP)

**Delivery priority:** Planned after the first demonstrable MVP. This journey is not a first-release acceptance requirement.

**Goal:** Prepare a reviewable job-search activity diary.

1. The user records job-search activities.
2. The user opens the diary preparation workflow.
3. The application maps recorded activities to the diary structure.
4. The application validates required information.
5. The application generates a PDF using the approved template mapping.
6. The user previews the document.
7. The user corrects missing or incorrect information.
8. The user confirms and saves the document.

**Alternative flows:**
- Required information is missing.
- The activity count exceeds the initial four sections.
- PDF generation fails.
- The user identifies incorrect information in the preview.

**Expected outcome:** A reviewable PDF is generated, preserving the intended document structure and including additional pages when needed. The application does not guarantee official NVA acceptance.

## 8. Journey: Extended reporting

**Goal:** Understand job-search progress.

1. The user opens reporting.
2. The user selects a reporting period.
3. The user selects available report filters.
4. The application aggregates recorded activities.
5. The application presents activity and application statistics.
6. The user reviews source effectiveness and matching insights where data is available.
7. The user previews and saves the report.

**Alternative flows:**
- The selected period contains no data.
- Some metrics cannot be calculated.
- The user changes the reporting period.
- The report cannot be generated.

**Expected outcome:** The user receives a report based on recorded data, with unavailable metrics clearly distinguished from zero values.

## 9. Cross-cutting user expectations

- The user remains in control of profile and application information.
- Extracted or AI-generated information can be reviewed and corrected.
- Missing information is not silently fabricated.
- Source failures do not unnecessarily interrupt unrelated workflows.
- Personal information is handled according to defined privacy requirements.
- Important operations provide understandable feedback.
- Generated documents can be reviewed before finalization.

## 10. Open questions

1. Which vacancy sources are feasible and prioritized for the first MVP release?
2. Which profile fields are mandatory?
3. Which application statuses and activity types are required?
4. Which exact NVA diary template version will be used?
5. Which report formats are required for the first release?
6. Which operations should run automatically and which require user confirmation?
7. Which data retention and export controls are required?

## 11. Traceability

Related documents:

- `docs/requirements/product-vision.md`
- `docs/requirements/functional-requirements.md`
- `docs/requirements/non-functional-requirements.md`
- `docs/requirements/MVP_CV_JOB_MATCHING_AND_SOURCES.md`
- `docs/requirements/requirements-traceability.md`
- `docs/backlog/issues/E01-02.md`
- `docs/features/`

## 12. Definition of completion

- [ ] Primary user and goals are reviewed.
- [ ] Main user journeys are reviewed.
- [ ] Alternative and failure flows are reviewed.
- [ ] Journeys are consistent with functional requirements.
- [ ] MVP boundaries are respected.
- [ ] Open questions are resolved or recorded.
- [ ] Document is approved.
