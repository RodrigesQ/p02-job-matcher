# MVP Requirements: CV-Based Job Matching and Vacancy Sources

**Status:** Proposed for project-owner review  
**Updated:** 2026-12-27  
**Scope:** Three-day MVP delivery target

## 1. Product outcome

Deliver a locally runnable, demonstrable application that accepts a user's CV or skills profile, collects vacancies from permitted Latvian sources, normalizes them into one domain model, ranks them using the hybrid matching engine, and explains why each vacancy is relevant.

The three-day target is a timebox, not a guarantee. Source permissions, current implementation state, and defects may affect delivery. Prioritize a complete end-to-end workflow over a large number of incomplete integrations.

## 2. Primary user workflow

1. User uploads a supported CV file or enters a structured skills profile.
2. Application extracts or accepts skills, experience, education, and languages.
3. Application obtains vacancies from configured, permitted sources.
4. Source adapters normalize records into the canonical `Vacancy` model.
5. Application validates, deduplicates, and stores vacancies.
6. Hybrid matching ranks vacancies against the user profile.
7. User sees ranked results, a useful match explanation, and the original source link.

## 3. Vacancy sources

### 3.1 Primary: NVA CV and Vacancy Portal

- Portal: https://cvvp.nva.gov.lv/#/pub/vakances/saraksts
- Priority: first source to investigate and implement.
- Before automated collection, review applicable terms, technical restrictions, and permitted use.
- Check whether a documented API, feed, or export is available before writing an HTML crawler.
- Do not infer permission for automated collection or republication merely because the search page is publicly accessible.

### 3.2 Candidate: CV.lv / CV-Online

- Portal: https://www.cv.lv/en/search
- Priority: second source candidate.
- Verify whether an authorized free read API, feed, export, or written permission exists.
- An API intended to import vacancies into CV.lv is not evidence of an API for retrieving vacancies from CV.lv.
- Do not implement automated collection until access and reuse conditions are confirmed.

### 3.3 Other portals

CVMarket.lv and any additional portal require an individual review of terms and permissions before automated collection. If permission is absent, unclear, or incompatible with the intended use, do not crawl it.

## 4. Source adapter requirements

- Implement one isolated adapter per approved source.
- Keep source-specific HTTP and parsing logic outside the domain model and matching engine.
- Return validated canonical `Vacancy` objects.
- Preserve source name, source identifier when available, original vacancy URL, and collection timestamp.
- Collect only fields required for matching and display.
- Handle missing fields and source errors without breaking other adapters.
- Use bounded timeouts/retries and conservative request rates.
- Do not bypass authentication, paywalls, CAPTCHAs, rate limits, or other access controls.
- Do not rely on private or undocumented endpoints unless their use is explicitly authorized.
- Treat robots.txt as technical guidance, not legal permission.
- Test parsers against saved, non-sensitive fixtures. Automated tests must not depend on live websites or network availability.

## 5. CV input and matching

The MVP should support one reliable CV input path, with supported formats explicitly documented. Do not promise PDF and DOCX support until both are implemented and tested.

The matching result should:
- rank vacancies against the user's skills and experience;
- expose a score or clearly labelled relevance level;
- explain important matching and missing criteria;
- remain usable without a paid AI API.

AI integration is optional and must not be required for the core workflow.

## 6. Three-day delivery priorities

### Day 1 — source and domain pipeline
- Review and verify the current vacancy-model PR and CI.
- Inspect existing code before adding duplicate functionality.
- Verify NVA CVVP access conditions.
- Implement the first permitted source adapter and canonical mapping.
- Assess CV.lv access options; do not let an uncertain second source block the first working source.

### Day 2 — CV and matching workflow
- Complete the selected CV/profile input path.
- Connect normalized vacancies to the hybrid matching engine.
- Produce ranked results and explanations.
- Add focused unit and integration tests using fixtures.

### Day 3 — usable demonstration
- Complete the minimum interface and useful empty/error states.
- Verify the end-to-end path from CV/profile input to ranked vacancies.
- Check source links and provenance.
- Complete README and local run instructions.
- Run tests, lint, formatting, and CI.
- Review documentation for accuracy and privacy.

## 7. Definition of MVP done

- The application starts using documented instructions.
- At least one permitted real vacancy source is integrated end to end.
- CV/profile input is processed using a documented supported path.
- Matching produces ranked vacancies with understandable explanations.
- Results preserve source attribution and original links.
- Automated tests cover domain validation, source parsing, and the matching workflow without live network dependencies.
- Failure or unavailability of one source does not crash the application.
- Documentation accurately distinguishes live data from fixture/demo data.

A second live source is a stretch goal within the three-day timebox. Clearly labelled fixtures may be used to demonstrate the adapter contract, but must never be represented as live vacancies.

## 8. Open verification items

- Confirm NVA CVVP permitted automated access method and any feed/API.
- Confirm CV.lv authorized retrieval options and reuse conditions.
- Confirm the actual state of the existing hybrid matcher and application interface.
- Decide the smallest reliable CV file-format scope based on current implementation and available time.
- Obtain project-owner review and approval before treating this proposed scope as final.


## 9. Owner-approved source roadmap and deliberately limited MVP scope

The project owner has confirmed that **NVA CVVP, CV.lv, and CVMarket.lv** belong in the planned source strategy. This is product-scope approval to design for these sources; it is not permission from the providers to automate collection or republish their content.

### MVP source scope

- Implement the shared source-adapter interface and canonical Vacancy mapping.
- Prioritize one permitted live integration, with NVA CVVP first.
- The three-day MVP does not require live integrations for all three portals.
- CV.lv and CVMarket.lv must be represented as planned extension points in the architecture/roadmap. Their specific API, feed, export, permission, and terms must be verified before live collection is enabled.
- If an additional adapter is useful for demonstrating extensibility, use a small saved fixture and label it clearly as sample/demo data. Never present fixture records as live vacancies.

### Future expansion

After the portfolio MVP, the architecture should allow independent adapters for CV.lv, CVMarket.lv, and further providers. Future iterations may add broader source coverage, scheduled collection, more robust deduplication, monitoring, retry policies, richer parsing, and production deployment. These are not blockers for the first demonstrable release.

### MVP acceptance priority

A complete and presentable workflow from CV/profile input to ranked vacancies with explanations is more important than maximizing the number of live vacancy portals. The code structure must make future source additions straightforward without requiring changes to the canonical Vacancy model or matching engine.
