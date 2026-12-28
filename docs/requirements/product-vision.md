# Product Vision — P02 Job Matcher

**Document ID:** PV-001
**Project:** P02 Job Matcher
**Version:** 0.2 — Draft
**Status:** Pending review
**Product type:** Hybrid personal job search assistant and portfolio software project

## 1. Product Vision

P02 Job Matcher is a hybrid job search and matching application designed to help an individual organize and improve the job search process through automated vacancy collection, data normalization, duplicate detection, intelligent matching, filtering, application tracking, and reporting.

The application will initially support local execution on a personal computer while maintaining an architecture that allows future deployment as a web application.

The project has two equally important objectives:

1. Deliver a genuinely useful personal job search assistant.
2. Demonstrate professional software engineering, automation, testing, AI/ML integration, and DevOps practices as a portfolio project.

## 2. Problem Statement

Searching for suitable jobs across multiple portals is repetitive and time-consuming.

Job information is distributed across different sources, presented in inconsistent formats, and frequently duplicated.

Manually evaluating every vacancy against personal skills, experience, location preferences, and employment conditions requires significant effort.

Tracking applications and maintaining job search activity records also creates additional administrative work.

The project aims to reduce this effort through a structured and partially automated workflow.

## 3. Target Users

### Primary user

An individual job seeker who wants to:

- Collect vacancies from multiple job sources.
- Identify relevant opportunities.
- Evaluate compatibility with their skills and experience.
- Track application status and job search history.
- Organize information required for NVA job search activity records.
- Generate PDF reports for personal use and submission.

### Secondary audience

Technical reviewers, recruiters, and potential employers evaluating the project as a software engineering portfolio example.

## 4. Product Objectives

### 4.1 Personal productivity objectives

- Reduce repetitive manual vacancy collection.
- Support broad coverage of Latvian job portals and relevant international sources.
- Centralize job information from supported sources.
- Identify duplicate vacancies.
- Provide transparent job matching results.
- Preserve application history between collection runs.
- Support structured job search reporting.
- Generate NVA diary documents based on the supplied form example.
- Generate extended PDF reports for selected periods and activities.

### 4.2 Portfolio objectives

Demonstrate practical experience with:

- Python application development.
- Software architecture and modular design.
- Automated testing and Test-Driven Development.
- Gherkin and behavior-driven requirements.
- External data source integrations.
- Data normalization and validation.
- Rule-based and AI/ML-assisted matching.
- Reliable offline and CI execution.
- Git, GitHub, pull requests, and code review.
- GitHub Actions and CI/CD.
- PDF document generation.
- Technical documentation and maintainability.

## 5. Product Operating Model

The application will follow a hybrid development and deployment strategy.

### Initial operating mode — Local application

- Runs on the user's personal computer.
- Supports local configuration.
- Stores application data locally using a storage solution selected during architecture design.
- Supports scheduled or manually initiated job collection where technically feasible.
- Can operate without requiring an always-running public server.
- Supports local PDF report generation.

### Future operating mode — Web application

The architecture should allow future migration or extension to:

- A web-based user interface.
- A separately deployable backend.
- Centralized data storage.
- Secure configuration and secret management.
- Optional remote access.

The initial implementation must not require building the full web application.

## 6. High-Level Capabilities

### 6.1 Vacancy source integrations

The application should support an extensible integration architecture for Latvian and international job sources.

Potential sources include:

- NVA.
- CV.lv.
- CVMarket.lv.
- Visidarbi.lv.
- SS.com job listings.
- LinkedIn.
- Indeed.
- EURES.
- Glassdoor.
- Remote OK.
- We Work Remotely.
- Additional employer career pages and relevant job portals.

This is a candidate source list, not a guarantee that every source can be automated.

Each source should use an independent adapter or integration module.

Integration methods must respect the source's available APIs, access restrictions, and terms of use.

### 6.2 Vacancy data management

- Collect vacancy information.
- Normalize data into a consistent internal model.
- Validate incoming data.
- Detect duplicates.
- Preserve vacancy history.
- Track changes in vacancy information and status.

### 6.3 Candidate profile

- Maintain a candidate skills profile.
- Store relevant experience and qualifications.
- Support language and location preferences.
- Support employment conditions and other matching criteria.

### 6.4 Hybrid job matching

The matching system will combine three complementary layers.

1. Rule-based evaluation:
   - Location and remote work conditions.
   - Salary.
   - Experience.
   - Skills.
   - Languages.
   - Employment conditions.

2. AI/ML semantic evaluation:
   - Semantic comparison of candidate skills and vacancy descriptions.
   - Recognition of related skills.
   - Contextual evaluation of experience.
   - Analysis of candidate profile and vacancy requirements.

3. Combined matching evaluation:
   - Combination of rule-based and AI/ML results.
   - Explainable matching score.
   - Identification of missing or relevant skills.
   - Configurable matching criteria.
   - Deterministic fallback when AI services are unavailable.

The system must not rely exclusively on an unexplained AI-generated score.

### 6.5 Application and activity tracking

- Record job applications.
- Track application dates and methods.
- Store employer contact information.
- Track application outcomes.
- Preserve interview and communication history.
- Support notes and follow-up activities.

### 6.6 NVA diary and PDF reporting

The application must support generation of an NVA job search diary PDF based on the user-supplied DOCX example.

The supplied example contains two pages with four vacancy activity sections and includes:

- Job seeker's name and personal code.
- NVA branch.
- Vacancy profession or position.
- Employer or workplace name.
- Application method.
- Employer contact information.
- Application date.
- Vacancy source: independently found or offered by NVA.
- Application result.
- Rejection reason.
- Diary submission date.
- Attachments information.
- NVA receipt date.

The generated document should preserve the original form's structure and field meanings as closely as technically feasible.

The system should support additional activity pages when the number of records exceeds the supplied form's capacity.

The PDF should be suitable for previewing, saving, printing, and submission. Acceptance of the generated document by NVA must not be assumed without verification.

### 6.7 Extended reporting

The application should also support:

- Job search activity summaries.
- Application and interview statistics.
- Vacancy source effectiveness reports.
- Matching score analysis.
- Skills gap analysis.
- Custom date ranges and filters.
- Extended PDF reports.

PDF is the primary report export format.

Other export formats, such as DOCX and XLSX, may be supported where useful.

Before generating an export, the user must be able to review and confirm the content.

## 7. Product Principles

- Local-first initial delivery.
- Modular and extensible architecture.
- Independent adapters for vacancy sources.
- Testability from the beginning.
- Privacy-conscious handling of personal data.
- Explicit and transparent matching criteria.
- Graceful handling of unavailable external services.
- Reproducible development and CI execution.
- No unnecessary complexity in the MVP.
- Human control over final job application decisions.
- User review before generating or submitting reports.
- Sensitive personal information must only be included where necessary and authorized.

## 8. Success Criteria

Success will be evaluated using two groups of indicators.

### 8.1 Personal product success

- Supported job sources can be processed consistently.
- Duplicate vacancies do not create duplicate application records.
- Matching results can be explained.
- Application history is preserved.
- The application can run locally using documented instructions.
- NVA diary PDF can be generated from recorded activities.
- PDF output can be previewed before saving.
- Extended reports can be generated for selected periods.
- Exported data is validated before document generation.

Quantitative targets for collection reliability, processing time, and matching quality will be established during detailed requirements work.

### 8.2 Portfolio success

- Requirements are documented and traceable.
- Core behavior is covered by automated tests.
- CI executes the agreed quality checks.
- Architecture and technology decisions are documented.
- External integrations have appropriate failure handling.
- AI functionality has a deterministic fallback.
- PDF generation is tested.
- Installation and usage are documented.
- Sensitive data handling is addressed in the design.

## 9. MVP Scope Boundaries

The first demonstrable MVP is a narrow, end-to-end local workflow:

- One permitted live vacancy source (prioritize the NVA open-data CSV after verifying the dataset and its reuse conditions).
- One reliable candidate CV/profile input path, with unsupported formats clearly reported.
- Normalized vacancy records with source provenance and original vacancy links.
- Explainable hybrid matching with a deterministic fallback that works without a paid AI service.
- A usable view of ranked vacancy results.

Additional live sources (including CV.lv and CVMarket.lv), application-history enhancements, NVA diary PDF generation, extended reports and advanced AI are roadmap capabilities, not blockers for the first demonstration. A source's presence on the roadmap does not grant permission to collect or republish its data.

The detailed three-day MVP boundary and source conditions are maintained in `docs/requirements/MVP_CV_JOB_MATCHING_AND_SOURCES.md`. This product vision remains Draft / Pending review; the scope wording does not constitute final owner approval.

## 10. Assumptions and Open Questions

- Which vacancy sources can be integrated reliably and lawfully?
- Which sources should be prioritized for the MVP?
- Which collection methods are available for each source?
- Which local storage technology best fits the initial implementation?
- Which candidate profile fields are necessary?
- How should matching scores be calculated and explained?
- Which AI provider, if any, should be supported?
- What additional NVA document requirements apply to generated PDFs?
- Can the supplied form layout be reproduced without changing its meaning?
- Which additional report formats are useful?
- Which capabilities are essential for the first usable release?

## 11. Related Documents

- `docs/backlog/backlog.json`
- `docs/backlog/epics/E01.md`
- `docs/backlog/issues/E01-01.md`
- `docs/features/vacancy_sources.feature`
- `docs/requirements/MVP_CV_JOB_MATCHING_AND_SOURCES.md`
- `docs/requirements/`

## 12. Approval

Current status: Draft — not yet approved.

This document must be reviewed before E01-01 is considered complete.
