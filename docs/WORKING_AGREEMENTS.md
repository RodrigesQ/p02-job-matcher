# Project Working Agreements

This document records the working agreements for the Job Matcher project.
It serves as a shared reference for both the project owner and the AI assistant.

## 1. Git Commit Strategy

We create a Git commit whenever one logical, tested piece of functionality is completed.

We do not commit merely because a day has passed, and we do not postpone all commits until the end of a sprint.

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
- Feature and refactoring branches may temporarily contain intentional RED-stage commits.
- `main` must contain only completed changes whose required tests and quality checks pass.
- After a PR has been reviewed, approved, merged, and verified, its working branch is normally deleted. Keep follow-up work as a backlog item; create a new branch from the updated `main` when that work begins.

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
2. Implement only the changes belonging to that unit.
3. Run relevant tests, Ruff lint and formatting checks.
4. Review the complete diff and staged files.
5. Create a descriptive commit.
6. Push the feature branch and create a pull request targeting `main`.
7. Review the pull request and verify that CI passes.
8. Merge the pull request only with the project owner's explicit approval.
9. Synchronize the local `main` branch with `origin/main`.
10. Start the next logical development unit from the updated `main`.

### Pull request requirements

- Do not combine unrelated development units into one pull request.
- Keep pull requests small enough to review and understand.
- Explain the purpose, implementation and testing in every pull request description.
- Preserve a sequential and understandable Git history.
- Do not start the next unit before the previous pull request has been merged.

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
