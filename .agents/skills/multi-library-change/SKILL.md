---
name: multi-library-change
description: 'Use when one API or feature change has to land in several libraries (SDKs) at once.'
---

# multi-library-change

1. Write one spec first in a handoff file: the ticket, exact API fields and types (checked against the API source or docs, not guessed), which libraries need code changes, and open questions. Loose-dict libraries usually need none.
2. Find precedent in each repo and copy its shape.
3. Write each change to the [code style](../../../BRAIN.md#code-style) and the repo's own precedent.
4. Do one repo end to end first, then work the rest against the spec, in parallel when it helps: one short-lived worker per repo, each in its own worktree with the spec, and one branch and one draft PR per repo.
5. Run each repo's lint, format check and tests locally, then push and wait for CI.
6. Send all the PRs to the reviewer at once for a parity check, then follow pr-review-loop.
7. Report a table of repo, PR, status, CI and open questions. Nothing public-facing goes out without the human's words.
