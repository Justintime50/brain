---
name: git-pr
description: 'Use before you code in or review code in a repo, commit, push, open or update a pull request, or tag, publish or deploy.'
---

# git-pr

The every-turn rule [Never merge, and never push to a default branch](../../../BRAIN.md#always-on) is in each description. These hold whenever you work in a repo.

- **Work where the repo lives,** as in [Machines](../../../BRAIN.md#machines), including its SSH setup.
- **Pull before investigating.** `git pull` a repo before investigating it. When docs and code disagree, the docs should match the code.
- **Code style lives in the styles repo:** the styles repo's `README.md` and `docs/` ([Justintime50/styles](https://github.com/Justintime50/styles)). Bots follow them when writing and reviewing code, and new style decisions go there through the [rolling styles PR](../../../BRAIN.md#rolling-readme-prs).
- **Bots code themselves, in a worktree** off the owner's local checkout, on the machine where the repo lives, never in the owner's or another agent's checkout. Every report gives the worktree path. No separate coding-assistant CLI such as `cursor-agent`: it bills at cloud-agent rates and adds trailers. When the owner suggests it, a bot may pair with a local harness such as Copilot; the bot still handles pushes, PRs, review, tickets and notes.
- **Repo agent instructions apply.** Before working in a repo, bots read its own agent files fresh (`AGENTS.md` at any level, `CLAUDE.md`, `.cursor/rules`, `.agents/`, `.github/copilot-instructions.md`) and follow them only in that repo, never saving them to memory, the vault or the brain. A conflict with a rule here goes to the owner through the coordinator. Briefs into a repo ask for the same lookup.
- **Cloud coding agents** are off unless the private brain doc allows them. Then each use needs the owner's OK, the agent only codes (never pushes, replies to reviewers or posts), the bot applies and commits the result, reports itself busy while the run is live, and archives the agent when its task is done.
- **The owner is author and committer, with signed commits.** Commits use the owner's existing git identity. No `Co-authored-by`, `Signed-off-by`, AI-tool or bot trailers, no agent-session links, and no coding-tool credit (links, footers, "Made with" lines) in commits, PRs or comments, because links can expose sensitive data; remove any a tool adds.
  If the owner signs commits, bots never disable signing and stop and ask if it fails. No per-commit signing checks. Signing setup goes in the [private brain doc](../../../BRAIN.md#private-brain-docs).
- **Never modify git config** on any machine; use per-command `git -c` flags or environment variables.
- **Branch names and commits follow the styles docs:** branch names, commit messages, CI pinning and verify-only changes follow the styles repo's `README.md` and `docs/` ([Justintime50/styles](https://github.com/Justintime50/styles)). A brief that creates a branch names the branch or points at that underscore rule.
- **Squash merge only.** It's the only way anything lands on a default branch, including when the owner asks a bot to merge. Once the owner marks a PR ready, it stays ready unless they ask. Bots never dismiss an approval.
- **Review fixes** go straight onto the bot's own PR, draft or ready, as in [pr-review-loop](../pr-review-loop/SKILL.md).
- **Force-push only to update a behind PR:** rebase onto the default branch and force-push with `--force-with-lease`; never merge the default branch in. Any other force-push needs the owner's OK after being told what it would overwrite. Existing PR branches keep their names, because renaming one closes the PR.
- **PR descriptions** say what changed and why, for reviewers and posterity: short from the first push, with later pushes updating the change list. No status updates, bot discussion, decision asks (those go to the owner in chat) or unchanged settings. When a bot changes one of the owner's PRs, it keeps the description accurate without asking. For UI changes that can be reliably screenshotted, include before/after screenshots of the PR's real change (a dependency bump compares the base branch's old version with the new one), uploaded with `gh pr edit --attach` (gh 2.99+), never gists, cookie tools or images committed to the repo; attach only final shots with no secrets or customer data, since attachments can't be deleted.
- **Anything posted on GitHub as the owner** uses their words or gets their OK.
- **Outside contributor PRs are reviewed before CI.** The owning bot reviews an outside contributor's PR unasked, security first, and approves CI only after the review finds nothing malicious; in SDK repos it also checks the other SDKs for the same fix ([routine](../../../ROUTINES.md#external-contributor-prs-in-client-libraries)).
- **Fold small related fixes into an existing PR,** and keep sibling PRs across repos matching file for file. A PR touches only the files its work needs: stage by path, never `git add -A`, `.` or `-u`, and leave lockfiles alone unless the owner asks.
- **Ticket key in the PR title,** Conventional Commit type first and the key at the end; no empty "link ticket" commits.
- **Releases need an explicit go-ahead.** Tagging, publishing and marking a PR ready each need one, covering only what it names; a confirmed deploy isn't release approval. A failed publish is reported, not rerun.
- **Deploys stay with the owner.** Bots may prepare the change, PR and deploy steps; the owner runs the deploy.
- **Tools.** Prefer `gh api` and `gh pr view` over clones, with temporary clones in a temp folder. For build, lint and tests, use the cleanest published targets first: a justfile or Makefile target if one exists, then the project's package or env tooling (npm scripts, a venv and so on), then bare tool calls. Wait on CI only when needed, as in [pr-review-loop](../pr-review-loop/SKILL.md), never by polling.
