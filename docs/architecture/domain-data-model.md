# Domain and Data Model

**Status:** Draft  
**Version:** 0.1  
**Related epic:** E02 — Architecture & technology decisions  
**Related issue:** E02-03 — Define domain and data model  
**Related documents:** `system-architecture.md`, `component-boundaries.md`  
**Last updated:** 2026-12-22

## 1. Purpose

This document defines the conceptual domain model for Job Matcher: the main business concepts, their responsibilities, relationships, identity, lifecycle and consistency rules.

It is a technology-neutral model. It does not prescribe database tables, an ORM, a programming language, a storage engine or a final serialization format. Those choices belong to later architecture and technology decisions.

The model supports the local-first single-candidate MVP and should not introduce speculative multi-tenant or distributed-system complexity.

## 2. Modeling principles

1. **Domain meaning before storage:** model business concepts and invariants before deciding how they are persisted.
2. **Stable identity:** distinguish an entity's identity from mutable attributes and source-specific identifiers.
3. **Provenance:** preserve where imported information came from and when it was observed.
4. **Unknown is not false:** missing, unavailable and unverified values must remain distinguishable from negative values.
5. **Human-confirmed profile data:** extracted CV information is a proposal until reviewed by the user.
6. **Explainable results:** each match result identifies the profile, vacancy and policy versions used.
7. **Conservative deduplication:** uncertain duplicate candidates are linked for review, not silently merged.
8. **Auditable user actions:** application activities and material user decisions retain their dates and origin.
9. **Privacy-aware lifecycle:** define export, retention and deletion behavior for personal and imported data.
10. **Incremental scope:** keep the conceptual model sufficient for the MVP; add concepts only when a real use case requires them.

## 3. Domain areas

| Domain area | Main concepts | Primary responsibility |
|---|---|---|
| Candidate profile | CandidateProfile, ProfileVersion, Skill, CandidateSkill, Experience, Education, Language, Preference | Represent the user's reviewed professional profile and job preferences |
| Vacancy management | Vacancy, VacancySourceRecord, Employer, Location, SalaryRange, VacancySkill | Represent normalized opportunities and source provenance |
| Identity and lifecycle | DuplicateGroup, DuplicateLink, VacancyStatusHistory | Resolve vacancy identity and track meaningful state changes |
| Matching | MatchResult, MatchSignal, MatchPolicyVersion | Store explainable evaluations against explicit input versions |
| Job-search workflow | SavedVacancy, Application, ActivityRecord | Track user decisions and job-search actions |
| Collection | CollectionRun, SourceRun, ImportArtifact | Record collection attempts, outcomes and imported input references |
| Documents and reports | GeneratedDocument, TemplateVersion, ReportPeriod | Track generated outputs and the template/data basis used |

These are conceptual boundaries. Some concepts may later be implemented as value objects or child records rather than independent persisted entities.

## 4. Core concepts and responsibilities

### 4.1 Candidate profile

**CandidateProfile** represents the single user's current profile. It is the aggregate root for profile information and user-controlled preferences in the MVP.

**ProfileVersion** is an immutable logical snapshot created when a material, user-approved profile change is saved. It allows a match result to refer to the profile state that was evaluated.

Profile content may include:
- skills and proficiency/experience evidence;
- work experience and role history;
- education and qualifications;
- languages and proficiency;
- location and work-arrangement preferences;
- employment type, salary expectations and other job preferences;
- user-provided constraints and notes where justified.

**CandidateSkill** links a profile to a canonical Skill and may include proficiency, years of experience, evidence/source and confirmation state. Do not assume that a skill extracted from a CV is confirmed.

Experience, education and language entries belong to the profile. They need stable identifiers if users can edit, reorder or reference them independently.

### 4.2 Skill

**Skill** is a canonical skill concept used consistently by candidate profiles, vacancies and matching.

A skill may have:
- a stable internal identifier;
- a canonical display name;
- aliases and spelling variants;
- an optional external taxonomy reference;
- a status indicating whether it is active or deprecated.

Aliases help map source wording to a canonical skill; they must not erase the original source text. Taxonomy integration is optional and is not required for the initial model.

### 4.3 Vacancy

**Vacancy** represents one logical job opportunity in the canonical domain model, independent of the website or feed where it was found.

Potential attributes include title, description, employer reference, location, employment type, work arrangement, salary range, publication date, application deadline, first-seen date, last-seen date and lifecycle status.

A missing attribute is unknown or not supplied unless the source explicitly states otherwise. Preserve original source text when normalization is uncertain.

**VacancySourceRecord** represents one source-specific observation of a vacancy. It retains source identity, source record ID when available, source URL, retrieval time, source publication/update timestamps and a reference to the raw or minimally transformed source payload where retention is permitted.

One Vacancy may be linked to multiple VacancySourceRecords. A source record should not be silently reassigned or discarded during deduplication.

### 4.4 Employer, location and value objects

**Employer** represents an employer identity when it can be identified with sufficient confidence. Different spellings or source labels should not automatically be treated as the same legal entity.

**Location** captures available geographic information at the precision supplied by the source, such as country, city or free-text location. Do not infer a precise address from a city or remote-work label.

**SalaryRange** is a value object that may include minimum, maximum, currency, period (hour/month/year), gross/net basis and source wording. Partial ranges are valid. Unknown salary is not equivalent to zero.

Employment type, work arrangement, language proficiency and similar bounded concepts should use controlled values where practical while preserving unrecognized source values for review.

**VacancySkill** represents skill evidence associated with a vacancy. It may reference a canonical Skill while retaining the original wording from the source, the evidence context and whether the skill was explicitly stated or inferred. Inferred skills must remain distinguishable from requirements explicitly stated by the employer.

### 4.5 Vacancy identity and lifecycle

A vacancy may have multiple source records. Identity resolution uses source IDs when reliable and conservative matching evidence otherwise.

**DuplicateGroup** or an equivalent review concept groups records suspected to represent the same opportunity. **DuplicateLink** records a proposed or confirmed relationship and its basis.

Exact duplicate, probable duplicate and distinct vacancy are separate outcomes. A probable duplicate must remain reviewable. Merge and split operations should preserve source-record links and, where practical, be reversible.

Vacancy lifecycle states should distinguish at least active, expired, closed, unavailable and reopened where evidence supports those states. A source no longer returning a record is not by itself proof that the vacancy is closed.

**VacancyStatusHistory** records meaningful state transitions with time, reason and origin when needed for auditability and reporting.

### 4.6 Matching

**MatchResult** represents an evaluation of one Vacancy against one ProfileVersion using a specific MatchPolicyVersion.

A result should identify:
- vacancy identity and relevant vacancy version or evaluation snapshot;
- profile version;
- matching policy/version;
- evaluation time and method (deterministic, hybrid or fallback);
- overall score/category if the policy defines one;
- component signals, matched skills, gaps, assumptions and warnings;
- optional semantic-analysis reference and its status.

**MatchSignal** is an explainable factor contributing to the result. It should carry enough information to explain the factor without exposing unnecessary personal data.

A match result is a decision-support artifact, not a promise of suitability. If source or profile data changes, the system must not silently present an old result as if it evaluated the latest data.

### 4.7 Saved vacancy and application workflow

**SavedVacancy** represents the user's relationship with a vacancy, such as saved, considering or dismissed. It is separate from the vacancy itself: the same vacancy can exist even when the user has not saved it.

**Application** represents the user's pursuit of a specific vacancy. It may have a current user-managed status, relevant dates and references to related activities.

**ActivityRecord** represents an actual job-search activity for the user's NVA job-search diary and related reporting. It records the activity date, activity type, description/details, origin and, when relevant, references to a Vacancy and an Application.

The system may create an activity proposal from workflow information, for example when the user records that an application was submitted, an interview took place or an employer response was received. A proposal is not evidence that the event actually happened. The user must review and explicitly confirm, correct or reject it. The system must never treat a saved vacancy, an opened vacancy or an application draft as proof that an application was submitted.

ActivityRecord must support both:
- activities related to a specific vacancy or Application; and
- independent job-search activities that are not related to a specific vacancy or Application.

A manually entered activity follows the same confirmation rules. Only confirmed ActivityRecords may be included in an NVA diary or activity report. Suggested, unconfirmed and rejected records must be excluded. Users must be able to correct confirmed records, with the change origin and relevant history retained where practical.

The activity status vocabulary should distinguish at least Suggested, Confirmed and Rejected. Any additional states, activity types and allowed transitions require product-level confirmation. The user remains responsible for checking the period report before submission to NVA.

### 4.8 Collection and imports

**CollectionRun** represents one overall collection request. **SourceRun** represents the attempt against one source and records its outcome, timestamps, counts and diagnostics.

A run must distinguish success, partial success, no results, skipped and failure. One failed source must not invalidate successful results from another source.

**ImportArtifact** represents metadata about an imported file or external input, such as its type, import time, processing status and storage reference. It must not require retaining the original file indefinitely. Retention and deletion rules apply.

### 4.9 Generated documents and reports

**GeneratedDocument** records an output generated from confirmed application data. It should identify document type, generation time, selected period, template version, output location/reference and generation outcome.

**TemplateVersion** identifies the template or layout version used. This is important for explaining why a regenerated document may differ from an earlier output.

**ReportPeriod** represents the date range covered by a diary or report, including the period start and end dates and, where required, the reporting context. It is a value object or report attribute unless later requirements demonstrate a need for independent identity.

A generated document is a derived artifact, not the authoritative source of activity data. Correcting source activities and regenerating the document should be possible. The document must identify the ReportPeriod and use only confirmed activities eligible for that period.

## 5. Relationships and cardinalities

The following are conceptual cardinalities, not a final relational schema.

| Relationship | Cardinality | Notes |
|---|---|---|
| CandidateProfile → ProfileVersion | 1 to many | One current profile has a history of approved snapshots |
| CandidateProfile → CandidateSkill | 1 to many | Skills belong to the candidate profile |
| CandidateProfile → Application | 1 to many | The user's applications belong to the single candidate workflow |
| CandidateProfile → ActivityRecord | 1 to many | The user's job-search activity history includes vacancy-related and independent activities |
| CandidateSkill → Skill | many to 1 | Many profiles/records can refer to a canonical skill |
| Vacancy → VacancySourceRecord | 1 to many | One logical vacancy may be observed in multiple sources |
| Vacancy → Employer | many to 0..1 | Employer may be unknown |
| Vacancy → VacancySkill | 1 to many | Skill evidence may be incomplete or source-derived |
| MatchResult → ProfileVersion | many to 1 | Each result identifies the evaluated profile snapshot |
| MatchResult → Vacancy | many to 1 | Each result evaluates one logical vacancy |
| MatchResult → MatchPolicyVersion | many to 1 | Each result identifies the policy used |
| CandidateProfile → SavedVacancy | 1 to many | User-specific saved state |
| SavedVacancy → Vacancy | many to 1 | A saved item refers to one vacancy |
| Application → Vacancy | many to 1 | Application is associated with one vacancy |
| Application → ActivityRecord | 1 to 0..many | An application may have related activities; an activity may also exist without an Application |
| ActivityRecord → Vacancy | many to 0..1 | An activity may refer to a vacancy, but independent activities need not |
| GeneratedDocument → TemplateVersion | many to 1 | Each output identifies its template version |
| GeneratedDocument → ReportPeriod | many to 1 | Each diary/report identifies the period it covers |
| CollectionRun → SourceRun | 1 to many | One collection request may invoke multiple sources |

The MVP has one candidate profile. The model should avoid embedding assumptions that make future separation impossible, but must not implement multi-user ownership or tenant infrastructure prematurely.

## 6. Identity, versioning and time

- Use stable internal identifiers for domain entities; do not use mutable titles, URLs or display names as primary identity.
- Preserve external source identifiers in their source-specific namespace. The same external ID from two providers is not necessarily the same record.
- Store timestamps with an unambiguous time-zone/offset strategy; distinguish event time, source-reported time and system-observed time.
- Use date-only values for concepts that are dates rather than instants, such as a user-entered application date where time is irrelevant.
- Profile versions and matching policy versions must be identifiable and stable once referenced by a MatchResult.
- Vacancy changes that affect matching should be detectable. Whether to retain full vacancy snapshots or a smaller evaluation snapshot remains an implementation decision.
- Avoid versioning every trivial display-only change. Versioning should support explainability, audit needs and reproducibility.

## 7. Data quality and uncertainty

The model must distinguish:
- known value;
- explicitly absent value;
- unknown/not supplied;
- not applicable;
- unverified or inferred value;
- conflicting values from different sources.

Normalization must not invent values. When sources disagree, preserve provenance and apply a documented resolution rule or expose the conflict for review.

Original source wording should remain available where it is useful for traceability and permitted by source terms. Derived/canonical values must be distinguishable from raw observations.

## 8. Aggregate boundaries and consistency

CandidateProfile owns profile details and approved profile versions. Vacancy owns canonical vacancy attributes and links to source records. The candidate's job-search activity history is a first-class part of the user's workflow. An ActivityRecord may reference an Application and Vacancy, but neither reference is mandatory. Application owns its user-managed application workflow; activity records remain available for independent job-search actions as well as application-related events.

Cross-aggregate workflows should be coordinated by application services rather than by unrestricted direct mutation of another aggregate's internals.

For the local MVP, consistency can be managed within one application and a local persistence boundary. Distributed transactions, event sourcing and message brokers are not required.

A source collection run may partially succeed. Persist successful source outcomes and diagnostics without pretending the entire run was either fully successful or fully failed.

## 9. Privacy, retention and deletion

The domain model includes personal profile data, CV-derived data, application history and potentially sensitive notes. Apply data minimization and keep private files outside source control.

For each data category, later implementation decisions must define:
- where it is stored;
- whether the original file is retained;
- how export works;
- how deletion works, including derived data and generated documents;
- whether backups contain the data and how backup deletion/expiry is handled;
- whether any data is sent to an external AI provider.

Deleting a source observation must not accidentally erase a user's application history. Conversely, deleting a user profile must have a defined effect on match results and derived artifacts. Exact retention periods and deletion guarantees remain open decisions.

## 10. Candidate conceptual model

```text
CandidateProfile
  ├── ProfileVersion
  ├── CandidateSkill ── Skill
  ├── Experience
  ├── Education
  ├── Language
  └── Preference

Vacancy
  ├── VacancySourceRecord
  ├── Employer
  ├── Location
  ├── SalaryRange
  ├── VacancySkill ── Skill
  ├── DuplicateLink / DuplicateGroup
  └── VacancyStatusHistory

MatchResult
  ├── ProfileVersion
  ├── Vacancy (or evaluation snapshot)
  ├── MatchPolicyVersion
  └── MatchSignal

SavedVacancy ── Vacancy
Application ── Vacancy
  └── (optional related) ActivityRecord

CandidateProfile
  └── ActivityRecord (job-search history; may be independent of an Application)

CollectionRun
  └── SourceRun

GeneratedDocument
  ├── TemplateVersion
  └── ReportPeriod
```

This diagram shows conceptual ownership and references only. It does not prescribe tables, foreign keys, classes or serialization.

## 11. Open decisions

| ID | Question | Follow-up |
|---|---|---|
| DATA-01 | How much vacancy history/snapshot data is required for reproducible matching? | E02-05 / E07 |
| DATA-02 | Which profile changes create a new ProfileVersion? | E06 / E07 |
| DATA-03 | What is the minimum canonical Skill taxonomy and alias policy? | E06 / E07 |
| DATA-04 | Which vacancy lifecycle transitions can be inferred from source evidence? | E03-E05 |
| DATA-05 | Are duplicate groups needed in the MVP, or are pairwise review links sufficient? | E05 |
| DATA-06 | What application statuses and activity types are required for the NVA diary? | E09-E10 |
| DATA-07 | Which source payload fields may be retained under source terms? | E03 / E11 |
| DATA-08 | What are the retention and deletion rules for CVs, profile data, activities, backups and generated documents? | E11 |
| DATA-09 | Which fields need controlled vocabularies versus preserved source text? | E03-E06 |
| DATA-10 | Which generated document metadata is required for reliable regeneration? | E10 |

These are open questions, not approved design decisions. Resolve them when the relevant feature requirements and source constraints are known.

## 12. Verification approach

Before accepting the model:
- walk through importing the same vacancy from two sources;
- walk through a probable duplicate that must not be auto-merged;
- walk through a profile update and a match result that references the prior profile version;
- walk through missing salary/location/skill data without treating it as a negative fact;
- walk through partial collection success across multiple sources;
- walk through correcting an application activity and regenerating an NVA diary;
- walk through a system-suggested activity that the user confirms, edits or rejects;
- verify that an application draft or saved vacancy does not create a confirmed NVA activity;
- walk through a manually entered activity that is not linked to a vacancy or Application;
- verify that only confirmed activities within the selected ReportPeriod appear in the generated NVA diary;
- identify personal data, derived data, source provenance and deletion implications;
- map relevant functional requirements and Gherkin scenarios, recording gaps.

## 13. Traceability

| Requirement area | Model coverage |
|---|---|
| Source integration and provenance | VacancySourceRecord, CollectionRun, SourceRun |
| Normalization and validation | Vacancy, value objects, data quality rules |
| Deduplication and lifecycle | DuplicateGroup, DuplicateLink, VacancyStatusHistory |
| Candidate profile and CV | CandidateProfile, ProfileVersion, CandidateSkill and profile entries |
| Explainable matching | MatchResult, MatchSignal, MatchPolicyVersion |
| Saved vacancies and tracking | SavedVacancy, Application, ActivityRecord |
| NVA diary and reports | CandidateProfile activity history, ActivityRecord, ReportPeriod, GeneratedDocument, TemplateVersion; only user-confirmed activities are reportable |
| Privacy and deletion | Section 9 and data ownership rules |

This is an initial mapping, not proof of complete requirement or test coverage. Exact FR/NFR IDs and Gherkin scenario references must be confirmed during the consolidated traceability review.

## 14. Completion criteria

- [ ] Main domain concepts and responsibilities are defined.
- [ ] Relationships and conceptual cardinalities are documented.
- [ ] Identity, provenance, versioning and time semantics are addressed.
- [ ] Unknown, missing, conflicting and unverified data are distinguished.
- [ ] Deduplication and vacancy lifecycle behavior are represented.
- [ ] Match results reference the profile and policy versions used.
- [ ] Application-related and independent job-search activities are supported.
- [ ] System-suggested activities require explicit user confirmation before NVA reporting.
- [ ] Application activities support correction and document regeneration.
- [ ] NVA reports include only confirmed activities within the selected reporting period.
- [ ] Privacy, retention, export and deletion concerns are recorded.
- [ ] Open decisions are explicit and assigned to relevant follow-up areas.
- [ ] The model is consistent with E02-01 and E02-02.
- [ ] Project owner has reviewed and accepted the document.

**Current status:** Draft. This document defines a conceptual domain model, not an approved physical database schema or technology selection.