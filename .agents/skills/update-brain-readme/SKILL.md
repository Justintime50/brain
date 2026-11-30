---
name: update-brain-readme
description: Use when adding to, correcting or restructuring this repo's BRAIN.md (the bot team's guide and backup) or README.md (the intro, results and story).
---

# Update the brain

[BRAIN.md](../../../BRAIN.md) is the bot team's guide and the only file bots read. [README.md](../../../README.md) holds the intro, results, story and build-your-own guide for people. Justin and any AI agent, including bots on his work and personal Grok Bot accounts and other agents, can add findings as they discover them. When you do:

- Follow the [manifesto](../../../BRAIN.md#manifesto): delete before adding. Rules and process stay few and short; merge into an existing rule instead of adding one. Bots, skills and routines stay fully documented.
- Bot-facing process goes in BRAIN.md; the story and results go in README.md.
- Keep the body generic, so it works for any account.
- Put account-specific setup only in [Account-specific setup](../../../BRAIN.md#account-specific-setup).
- Never add secrets, dollar amounts, internal hostnames, company or product internals, people, tickets, ids, tokens or credential locations. Employer specifics go in a private brain doc (see [Private brain docs](../../../BRAIN.md#private-brain-docs)).
- Update existing text in place instead of appending duplicates.
- Bots sync memory from `git diff <last-synced-sha>..origin/main -- BRAIN.md .agents/skills` ([Rolling README PRs](../../../BRAIN.md#rolling-readme-prs)), so make each change read correctly as a hunk: edit rules in place and delete superseded text.
- Define each rule exactly once, in the section where it fits best, and link to it from elsewhere instead of repeating it. The Core rules index only names and links rules.
- Keep each part doing its job: the story stays narrative, the how-to stays generic, and the team reference matches the team as it runs today.
- Refresh [Results](../../../README.md#results) only with newly measured figures, and name their sources and windows.
- Write the current state with brief historical context, in official, certain wording. No Q&A or open-questions sections, and no back-and-forth narration.
- Keep word-for-word copies, such as routine prompts and bot descriptions, identical to the live text. Mark any part generalized for the public repo as noted.
- Keep code style out of this repo. It belongs in the styles repo (see [Code style](../../../BRAIN.md#code-style)).
- Keep the README's [contents](../../../README.md#contents) list in sync with its H2 sections.
- Commit with Conventional Commits, with Justin as author and committer, and no trailers.
- Add changes to the week's one rolling brain PR, from any Grok Bot account: pull its latest head first, commit on top, and never open a second. Whichever account has notes first opens the draft if none is open. Force-push only with `--force-with-lease` to rebase a behind PR ([Rolling README PRs](../../../BRAIN.md#rolling-readme-prs)).
