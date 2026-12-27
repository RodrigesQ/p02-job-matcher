# Project Working Agreements

This document records the working agreements for the Job Matcher project.
It serves as a shared reference for both the project owner and the AI assistant.

## 1. Git Commit Strategy

We create a Git commit whenever one logical, tested piece of functionality is completed.

Commits must be regular as well as logically scoped. The minimum cadence is one commit per active development day. Aim to merge at least one completed, reviewed, green change into `main` each week when work is ready. For the current short MVP timebox, integrate each completed vertical slice as soon as it has passed review and all required checks; do not wait unnecessarily until the end.

Cadence never overrides quality: do not merge incomplete or failing work into `main` merely to meet a calendar target.

The purpose is to:
- Keep Git history clean and understandable.
- Preserve working versions of the application.
- Make it easy to identify and revert individual changes.
- Avoid large commits containing unrelated changes.

### Agreed workflow

Follow the required RED → GREEN → REFACTOR cycle in Section 2:
1. Write and run the tests first; verify the expected RED result and commit the tests separately.
2. Implement the minimum required code; verify GREEN and commit the implementation separately.
3. Refactor on the same branch before merge, or document the deferred work for a separate future refactoring branch.
4. Run the applicable quality checks and review the diff before proposing each implementation or refactoring commit.
5. The AI assistant proposes a clear, descriptive commit message.
6. The project owner reviews and executes the commit.

The RED test commit is intentional and is not subject to the GREEN implementation commit's passing-test requirement.

### Permission and ownership

- The AI assistant may recommend commits and provide commands.
- The AI assistant must never commit or push changes without the project owner's explicit permission.
- The project owner remains in control of all Git operations.

## 2. Test-Driven Development (TDD): RED → GREEN → REFACTOR

TDD is the required development workflow for application changes. It takes place on a working branch, never directly on `main`.

### RED — tests first
1. Start from the appropriate working branch.
2. Write the tests for the agreed requirement before implementing the production code.
3. Run the tests and verify that they fail for the expected reason. This is the intentional RED stage.
4. Review and commit the tests separately, even though they are currently failing.

A failing test at this stage is expected and is not, by itself, evidence of a broken implementation or a reason to hide or bypass the test result.

### GREEN — minimal implementation
1. Implement only what is needed to satisfy the tests.
2. Run the relevant tests and verify that they pass.
3. Run the applicable lint and formatting checks.
4. Review the diff and commit the implementation separately.

Do not weaken, delete, or skip a valid test merely to make the pipeline green.

### REFACTOR — before or after merge
After GREEN, assess whether refactoring is useful.

- **Refactor before merge:** refactor on the same working branch, run the tests again, verify that they remain green, and commit the refactoring separately. The branch is then ready for PR review and merge.
- **Defer refactoring:** if it is not necessary for the current change, record a specific follow-up note in the appropriate backlog or technical-debt documentation. Do not expand the current task unnecessarily.
- **Refactor after merge:** create a separate refactoring branch from the updated `main`. Make the refactoring as an independent change, verify behavior with the existing and any necessary additional tests, run the quality checks, and submit a separate PR for review and merge. If the refactor requires new or changed tests, write and run those tests first, following RED → GREEN → REFACTOR.

### Branch lifecycle
- Feature and refactoring branches may temporarily contain intentional RED-stage commits and may therefore have failing test checks during the RED stage.
- A RED-stage branch must never be merged into `main`. Complete GREEN, perform any required refactoring, and verify all required tests and quality checks before requesting merge approval.
- `main` is the integration branch for reviewed, completed, verified, green changes only. It must not accept code with failing required tests or quality checks.
- After the PR has been reviewed and the project owner has explicitly approved the merge, merge it into `main` only when the required checks are green.
- After merge, update the local repository from `origin/main` (fetch and pull/fast-forward as appropriate) and verify that the local `main` is synchronized with the merged commit.
- Once the merge and local synchronization are verified, normally delete the completed feature branch, both remotely and locally, unless it must be retained for a specific reason.
- Start the next feature branch from the updated `main`. Do not base new feature work on a stale branch or leave completed feature branches around by default.
- If refactoring is deferred until after merge, track it as follow-up work and create a dedicated refactoring branch from the updated `main` when it is scheduled.

### Definition of a completed implementation commit

A GREEN implementation commit is ready when:
- Its intended functionality is implemented.
- Relevant tests pass.
- Ruff lint checks pass.
- Ruff formatting checks pass.
- The changed files have been reviewed.
- No unrelated or accidental changes are included.

A RED test commit is the deliberate exception: its tests are expected to fail until the corresponding GREEN implementation commit.

## 3. Working Principle

Prefer small, complete, verifiable steps over large batches of unfinished work.

Keep this document updated whenever a new working agreement is explicitly accepted by both parties.
## 4. Pull Request and Main Branch Strategy

Each logically complete and independently verifiable development unit must have its own commit and pull request.

### Sequential development workflow

1. Select one clearly defined backlog item or logical development unit.
2. Confirm that work is being done on a dedicated feature branch created from the latest `main`; never develop directly on `main`.
3. Follow RED → GREEN → REFACTOR on that branch. Commit the RED tests first, then the GREEN implementation, and any refactoring separately.
4. Commit regularly: at least once on each active development day. Keep commits small, descriptive, and limited to one logical change.
5. Once the feature is GREEN and ready, run all required tests, Ruff lint and formatting checks; review the complete diff and the exact files included.
6. Push the feature branch and create/update its pull request targeting `main`.
7. Review the PR, its test results, quality checks, scope, and diff. RED-stage failures are acceptable only while developing on the side branch; they are not acceptable merge conditions.
8. The project owner explicitly approves the merge after review. The assistant must not merge without that approval.
9. Merge only when all required tests and quality checks pass. Never merge RED or otherwise failing code into `main`.
10. Fetch and synchronize the local repository with the newly updated `origin/main`; verify the merged commit is present locally.
11. Delete the completed feature branch locally and remotely once the merge and synchronization are verified, unless there is a specific reason to retain it.
12. Create the next feature branch from the updated local `main` and repeat the same workflow.

Aim for at least one completed, reviewed, green merge into `main` per week when a change is ready. For the current two-day MVP push, merge each finished and verified vertical slice promptly after review and explicit approval. Never force a merge just to satisfy the cadence.

### Pull request requirements

- Do not combine unrelated development units into one pull request.
- Keep pull requests small enough to review and understand.
- Explain the purpose, implementation and testing in every pull request description.
- Preserve a sequential and understandable Git history.
- Do not start the next feature unit before the previous pull request has been merged, the local `main` has been synchronized, and the previous working branch has been retired (unless intentionally retained).

### Team synchronization

The repository history and documentation must allow another developer to understand:
- What was implemented.
- Why the change was necessary.
- Which requirements or backlog item it addresses.
- How the change was tested.
- What work can follow next.


## 5. External job-source integrations and crawlers

- Every job portal is treated as an independent source adapter. Source-specific collection and parsing must remain separate from the canonical domain model and matching engine.
- Prefer documented APIs, feeds, or explicitly permitted exports. Automated HTML collection is allowed only after the source's terms and access conditions have been reviewed and the intended use is permitted.
- Do not assume that a publicly viewable vacancy page grants permission for automated collection, reuse, or republication. A robots.txt file is guidance, not a substitute for legal permission.
- Never bypass authentication, paywalls, CAPTCHAs, rate limits, or other access controls; do not rely on undocumented/private endpoints without authorization.
- Use conservative request rates, bounded retries, timeouts, source attribution, original vacancy URLs, and collection timestamps.
- Collect only the fields needed by the product. Keep source provenance and deduplicate using source identifiers/URLs where possible.
- Parser tests must use saved, non-sensitive fixtures; the test suite must not require live portal access or network availability.
- NVA CVVP is the first source to evaluate for the Latvian MVP. CV.lv is a candidate subject to access/API verification. Any other portal, including CVMarket.lv, requires a separate terms/permission review before automated collection.
- If a source cannot be used within the permitted conditions and project timebox, document the limitation and use clearly labelled fixture data for demonstrations rather than implying that live collection works.


## 6. MVP scope and planned source roadmap

- The MVP is a working, presentable end-to-end demonstration, not a fully comprehensive production-grade vacancy aggregation platform.
- NVA CVVP is the first live-source priority, subject to verification of permitted access.
- CV.lv and CVMarket.lv are accepted as planned future source integrations and must be represented in the source roadmap/adapter architecture.
- Approval to plan a source does not grant permission to crawl, copy, republish, or reuse its content. Verify each provider's terms and obtain any required permission before enabling automated collection.
- The MVP does not require all planned portals to be live. Prioritize one permitted live source and a reusable adapter contract; clearly labelled fixtures may demonstrate additional adapters.
- Keep source-specific code isolated so additional providers can be implemented later without changing the canonical Vacancy model or matching engine.

## 7. Documentation map and source of truth

This file is the authoritative reference for **how the project owner and AI assistant work together**. It records collaboration rules and explicitly agreed development practices. It is not intended to replace the project handover, product requirements, architecture decisions, or backlog.

Keep the following project documents aligned with these working agreements:

- **`docs/PROJECT_HANDOVER.md` — project handover and AI-agent context.** This is the main transfer document for another AI agent or developer. It summarizes the product goal, current implementation and GitHub state, architecture, decisions, constraints, open questions, priorities, and next steps. Update it when project status or important decisions change.
- **`docs/requirements/MVP_CV_JOB_MATCHING_AND_SOURCES.md` — product requirements and MVP scope.** This records the agreed user journey, acceptance criteria, source priorities, constraints, and what is in or out of MVP scope. Update it when product requirements or scope decisions change.
- **Backlog and planning documents under `docs/backlog/` and the GitHub Project — work tracking.** These record planned tasks, priorities, follow-ups, technical debt, and delivery status. When work is deferred, create or update a specific backlog item rather than leaving an informal note only in chat.
- **Other focused documents under `docs/` — specialist detail.** Keep detailed architecture, source research, testing, operational, and decision records in their relevant focused documents when such documents exist. Link them from the handover document where they are important for understanding or continuing the project.

### Documentation maintenance rules

1. When a new collaboration or development-process agreement is explicitly accepted, record it in this file, `docs/WORKING_AGREEMENTS.md`.
2. When a product requirement, MVP boundary, acceptance criterion, or source priority changes, update the relevant requirements document.
3. When implementation status, branch/PR state, architecture decisions, blockers, or next steps change materially, update `docs/PROJECT_HANDOVER.md` so another AI agent can resume work without relying on chat history.
4. When a decision affects more than one document, update the relevant documents together and keep their statements consistent. Add cross-references instead of duplicating long explanations.
5. Treat chat as the place where decisions may be discussed, but treat the updated repository documentation as the durable project record. Do not claim an agreement or status is documented until the corresponding file change has been committed.
6. If documents appear to conflict, do not silently choose one: identify the conflict, check the latest owner-approved decision, and update the affected documents.

**Authority and purpose:** `WORKING_AGREEMENTS.md` governs the collaboration and development process; the requirements documents govern agreed product scope; `PROJECT_HANDOVER.md` provides the consolidated project context and current handover state. These documents complement one another and must remain consistent.
