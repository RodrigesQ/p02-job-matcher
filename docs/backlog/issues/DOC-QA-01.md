# DOC-QA-01 — Documentation encoding and Markdown cleanup

**Status:** Planned  
**Priority:** P1  
**Timing:** After completing the E02 architecture documentation and before final E02 approval.

## Purpose

Perform a consolidated quality review of project documentation to detect and correct text-encoding and Markdown-rendering defects without changing the technical meaning of the documents.

## Scope

- Inspect relevant Markdown, Gherkin and JSON files for UTF-8 encoding problems.
- Detect mojibake patterns, for example `â€”` where an em dash (`—`) was intended.
- Detect incorrectly escaped Markdown syntax, including headings, table separators, code fences and inline code.
- Correct confirmed defects while preserving intentional escaping in code samples and other literal content.
- Create a backup of every file before modifying it.
- Validate corrected documents and manually review representative content.

## Out of scope

- Rewriting requirements or architecture decisions.
- Changing technical meaning or resolving unrelated content gaps.
- Performing this cleanup before the E02 documentation set is ready for consolidated review.

## Acceptance criteria

- [ ] Relevant documents use the intended UTF-8 encoding.
- [ ] No confirmed mojibake patterns remain in the reviewed files.
- [ ] Markdown headings, tables, lists and code blocks render correctly.
- [ ] Every modified original file has a backup.
- [ ] The technical meaning of the documents is preserved.
- [ ] A validation report is saved under `docs/requirements/`.

## Execution notes

Use a Windows PowerShell 5.1-compatible script. Do not perform blind global replacements of backslashes or suspicious character sequences. Distinguish confirmed encoding damage from intentional literal text and code examples.

## Dependencies

- E02 architecture documentation is complete enough for consolidated review.
- E02-01 through E02-05 have been drafted and reviewed at document level.

## Completion evidence

Record the files inspected, files changed, backups created, checks performed, remaining exceptions and manual-review outcome in the final validation report.
## Additional findings: domain-data-model.md

During the E02-03 content review on 2026-12-22, the following concrete documentation defects were identified in `docs/architecture/domain-data-model.md`. They are recorded here for the planned DOC-QA-01 cleanup; do not make ad hoc global replacements.

### 1. UTF-8 encoding / mojibake

The document displays corrupted characters in headings, metadata, relationship arrows and the conceptual diagram. Observed examples include:

- `E02 â€” Architecture & technology decisions` where an em dash is intended.
- `CandidateProfile â†’ ProfileVersion` where a right arrow is intended.
- `â”œ`, `â”€` and related sequences in the conceptual model diagram where box-drawing characters are intended.

**Required action:** inspect the actual file encoding and byte content, determine the correct intended characters, then repair encoding without damaging valid Latvian or other Unicode text. Validate the rendered/read-back text after repair.

### 2. Malformed Markdown table in section 3

In the `## 3. Domain areas` table, the `Identity and lifecycle` and `Matching` entries are joined into one malformed row:

`... track meaningful state changes || Matching | MatchResult, MatchSignal, MatchPolicyVersion | ...`

**Required action:** split this into two separate Markdown table rows, one for `Identity and lifecycle` and one for `Matching`. Validate the table structure after correction.

### 3. Related-document consistency check

The defects above were observed in `domain-data-model.md`, but the same review must inspect the other E02 requirement documents for encoding and Markdown issues, including `system-architecture.md` and `component-boundaries.md`. Record each affected file and concrete finding in the DOC-QA-01 validation report.

**Scope note:** these are documented follow-up findings, not authorization to edit files now. Before changing any document, create a backup, use targeted repairs, and validate the result. Do not perform blind repository-wide replacements.

## Consolidated document audit scope

<!-- DOC-QA-01-CONSOLIDATED-SCOPE -->

This audit must include the following documents and file groups:

### E02 architecture documents

- `docs/architecture/system-architecture.md` (E02-01)
- `docs/architecture/component-boundaries.md` (E02-02)
- `docs/architecture/domain-data-model.md` (E02-03)
- `docs/architecture/api-integration-contracts.md` (E02-04)
- `docs/architecture/technology-architecture-decisions.md` (E02-05)
- `docs/backlog/issues/E02-01.md` through `E02-05.md`

### E01 requirements documents

- Product vision
- User journeys
- Functional requirements
- Non-functional requirements
- MVP scope
- Requirements traceability
- All eight Gherkin feature files in `docs/features/`

### Other relevant project documentation

- Relevant backlog epic and issue documents
- Relevant architecture decisions
- Other requirements and documentation files within the agreed project scope

### Audit checks

- UTF-8 encoding and malformed text, including mojibake such as `Ã¢â‚¬â€œ`, `Ã¢â‚¬â€` and `Ã¢â€ â€™`
- Markdown heading formatting, including incorrectly bolded headings
- Incorrectly escaped or duplicated bold formatting
- Markdown table separators and malformed table rows
- Unnecessary escaping in lists, including `\-` and `1\.`
- Code fence formatting and balance
- Inline code formatting
- Terminology, statuses, identifiers and cross-document references
- Consistency between requirements, architecture, backlog and Gherkin scenarios

### Audit and correction procedure

1. Perform a read-only audit before editing any file.
2. Record findings by file, issue type and priority.
3. Group proposed corrections into one consolidated correction plan.
4. Create a timestamped backup before modifying each existing file.
5. Apply targeted corrections; do not use blind global replacements.
6. Validate encoding, Markdown structure and document consistency after corrections.
7. Produce a validation report describing checks, findings, changes and remaining issues.

The audit must include both E02-05 files created for the Technology Architecture Decisions task. Their inclusion does not mean they are already encoding- or Markdown-clean.

No Git commit, push or GitHub issue update is included in this task without explicit user permission.
