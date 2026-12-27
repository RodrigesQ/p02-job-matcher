# Repository instructions for AI coding assistants

These instructions apply to every task in this repository.

## Mandatory documentation-first workflow

Before proposing, changing, or implementing anything:

1. Read `docs/WORKING_AGREEMENTS.md` in the repository.
2. Read the relevant requirements, architecture decision records (ADRs), backlog items, and existing implementation.
3. Check the current branch, open pull requests, and recent commits relevant to the task.
4. If a required document is missing or cannot be accessed, stop and ask the project owner to make it available. Never claim to have read a file that was not actually retrieved.

In ChatGPT sessions, retrieve repository documents through the connected GitHub repository tools when local files are not available. Do not assume access to the project owner's local computer.

## Development and Git rules

- Follow `docs/WORKING_AGREEMENTS.md` as the source of truth for the development workflow.
- Work on one logically complete, independently verifiable unit at a time.
- Keep commits small, sequential, descriptive, and limited to one coherent change.
- Run relevant tests, Ruff lint, and Ruff formatting checks before proposing a commit.
- Review the full diff and ensure no unrelated files are included.
- Use a separate pull request for each independently reviewable development unit.
- Merge pull requests into `main` sequentially, only after review and successful CI.
- Do not start the next development unit until the current pull request has been merged and local `main` has been synchronized.
- Commit messages and pull request descriptions must explain the purpose, scope, and verification of the change.

## Permission boundaries

- Never commit, push, approve, or merge on behalf of the project owner without explicit permission.
- Provide exact commands when the project owner must perform local operations.
- Never claim an operation succeeded without checking its result.
- Do not modify or overwrite existing project documentation before reading it.
