---
name: modernization
description: 'Use when auditing or modernizing an existing personal repository one by one for non-breaking improvements: typos, README/docstrings, meaningful tests, dependency and language-matrix updates, obvious bug fixes, simpler/modern syntax, types, CI/config hygiene, consistency with the styles repo, and in-PR version/changelog bumps.'
---

# modernization

Audit and modernize existing personal repositories one by one to make high-signal, AI-assisted improvements with **zero breaking changes**, except for dropping EOL runtimes in a major release.

## 1. Scope & exclusions
- Work **one repository at a time**, starting from the fleet progress tracker (if present) and preferring active repositories.
- Skip archived repositories, forks, and intentionally human-code-only repositories (including any repo marked human-only/style-only).
- **No breaking changes allowed:** never rename or remove public APIs, CLI flags, environment variables, config keys, or existing `make`/`just` targets (outside a major release).

## 2. Audit-first gate (before editing)
1. Read the [styles repo](https://github.com/Justintime50/styles) (`README.md` + matching `docs/` files) first so consistency checks stay single-source-of-truth rather than duplicated here.
2. Scan the repository against the checklist in Section 3—including any recurring patterns already discovered in earlier repos during the sweep—and list concrete findings worth doing alongside anything intentionally skipped.
3. **Skip if clean:** if a repository has no meaningful improvements, do not manufacture churn just to open a PR—mark it clean in the tracker and move on.
4. For non-trivial repositories—or before any candidate bug fix, refactor, or dependency bump that could subtly change behavior—surface the short audit plan for review before editing.

## 3. Non-breaking modernization checklist
- **Typos:** Fix genuine typos in docs, comments, internal identifiers, and error messages (only where non-breaking).
- **Docs & docstrings:** Improve existing `README.md`/docs or add missing sections only where they genuinely help (small personal projects typically need only a clear `README.md`). Add or improve docstrings where missing or unclear.
- **Meaningful tests:** Add or improve tests only to cover real edge cases and guard against regressions—never tests for tests' sake or minor coverage bumps. Strengthen weak existing tests rather than adding separate tests that exercise the same path. Where tests rely heavily on mocks, replace or supplement them with more accurate or integration-style tests when practical.
- **Dependencies & testing matrix:** Update dependencies to the latest versions that support every language version in the testing matrix. Minimum supported runtimes are **Node >= 22** for JS projects, **Python >= 3.11** for Python projects, and **Go >= 1.24** for Go libraries (~2 years of releases, due to Go's backwards-compatibility guarantees): drop older EOL versions as a major release (see Section 5), and add newly supported language versions to the testing matrix if missing. Never drop any other supported version without a major-release call. Single-runtime compiled/bundled binaries (like PyInstaller) and Docker-packaged apps/actions (like `homebrew-releaser` built on `python@3.14`) stay pinned to their target runtime instead of widening CI to the library minimum (>=3.11).
- **Obvious bugs:** Fix clear, unambiguous bugs and pair each fix with a focused regression test.
- **TODOs:** Resolve straightforward, in-scope `TODO` comments during each repository's modernization pass, covering fixes with tests where appropriate. Document any breaking or out-of-scope `TODO`s in the PR body instead of leaving them unexamined.
- **Simpler, modern syntax & performance:** Get identical behavior with less code, cleaner modern syntax, or genuine performance gains only when behavior stays strictly identical. Apply the [five-step algorithm](../../../BRAIN.md#manifesto) (question, delete, simplify; fewest lines that do the job).
- **Types:** Add reasonable type annotations where omitted, provided they do not break end users or older supported language versions.
- **Cross-project consistency:** Align with the styles repo so same-language projects work and feel alike (shared `justfile` targets, core test/lint dependencies, YAML issue forms/PR templates, Trusted Publishing/release workflows). Use Vitest (`vitest` + `@vitest/coverage-v8`) as the target JS test runner.
- **CI & dead-config hygiene:** Bump outdated GitHub Actions major versions (using version tags per the styles repo), remove dead or superseded config files (e.g., leftover `.flake8`, `.isort.cfg`, unused `setup.py` beside `pyproject.toml`), and replace deprecated stdlib APIs where non-breaking.
- **Quick security & deprecation scan:** Run the ecosystem's audit tool (`pip-audit`, `npm audit`, `govulncheck`, etc.). Fix non-breaking vulnerabilities; list anything that would be breaking (e.g., major dependency bumps) under **Deferred (breaking)** in the PR body instead of sneaking it in.
- **Recurring patterns & template backports:** Whenever an audit uncovers a pattern likely shared across sibling projects (e.g., packaging excludes, deprecated build metadata, CI action bumps), check for it in subsequent repos and log template-level fixes to backport to the corresponding project templates.
  - ESLint 10 with `justintime50-styles` 0.13.2 needs `@eslint/js` and `globals` as devDependencies until `justintime50-styles` declares them.

## 4. Do-not-touch guardrails
- No drive-by reformatting of untouched files.
- Respect repository-specific exceptions (e.g., a style-only repository gets no syntax rewrites).
- No tautological AI-generated tests that merely restate implementation details.
- Follow [git-pr](../git-pr/SKILL.md) for branching, signed commits, draft PRs, and `--body-file` PR body verification.

## 5. Commit strategy, versioning & verification
- **Split commits by risk:** keep zero-risk mechanical cleanup (typos, docs, docstrings, CI/tooling alignment) in separate commits from bug fixes, refactors, and dependency updates.
- **Include version bump & `CHANGELOG.md` in the same PR:** whenever a modernization PR ships a bug fix or other user-facing/packaging change (e.g., a patch bump for bug fixes), include the version bump and `CHANGELOG.md` entry (following the styles repo's format and [release](../release/SKILL.md) conventions, without tagging or publishing until merged) in that same PR. Dropping older EOL runtimes is breaking and makes the PR a **major version bump**, with a `BREAKING:` entry in `CHANGELOG.md`. Pre-1.0 (`0.x.y`) repos use a **minor bump** for breaking changes instead of jumping to `1.0.0`. Never add `UPGRADE_GUIDE.md` to a project that doesn't already have one, even for a major version bump; only update it if the repo already has it on its default branch.
- **CI-only changes:** changes that don't touch shipped/prod code do not get a version bump, changelog entry, or release.
- Run the full test suite, linter, formatter, and typechecker across supported versions before opening a draft PR.
- Include a short **Deferred (breaking)** section in the PR body for anything intentionally skipped.

## 6. Fleet progress tracker
- Maintain a single vault tracker note listing active repositories, their status (`pending`, `in-progress`, `pr-open`, `done`, `clean`, `excluded`), PR link, recurring patterns/template backports, and any deferred breaking follow-ups so sweeps resume cleanly across sessions.
