---
name: update-brain-readme
description: Use when adding, splitting or retiring a bot, or adding to, correcting or restructuring this repo's BRAIN.md (the bot team's guide and backup) and the files it links (TEAM.md, ROUTINES.md and .agents/skills), or README.md (the intro, results and story).
---

# Update the brain

[BRAIN.md](../../../BRAIN.md) is the bot team's guide; bots read only it and the files it links: [TEAM.md](../../../TEAM.md) (bots), [ROUTINES.md](../../../ROUTINES.md) (routines) and [.agents/skills](..) (skills). [README.md](../../../README.md) holds the intro, results, story and build-your-own guide for people. Justin and any AI agent, including bots on his work and personal Grok Bot accounts and other agents, can add findings as they discover them. When you do:

- Follow the [manifesto](../../../BRAIN.md#manifesto): delete before adding. Rules and process stay few and short; merge into an existing rule instead of adding one. Bots, skills and routines stay fully documented.
- **Prune-or-extract gate.** Every brain PR reports the `+/-` lines per file (`git diff --numstat`). Whenever BRAIN.md, TEAM.md or ROUTINES.md grows, the PR states what was merged, deleted or extracted, or why nothing could be. Any new procedure of 3+ steps goes in `.agents/skills/` by default, and the routine or description links to it.
- Rules go in BRAIN.md, bots in TEAM.md, routines in ROUTINES.md and multi-step procedures in .agents/skills, split as in [Rules, skills, descriptions and routines each do one job](../../../BRAIN.md#shared-skills-worth-copying); the story and results go in README.md.
- Keep the body generic, so it works for any account.
- Put account-specific setup only in [Account-specific setup](../../../BRAIN.md#account-specific-setup) and the Work and Personal columns of the bot, routine and skill tables.
- Never add secrets, dollar amounts, internal hostnames, company or product internals, people, tickets, ids, tokens or credential locations. Account specifics go in that account's private brain doc (see [Private brain docs](../../../BRAIN.md#private-brain-docs)).
- Update existing text in place instead of appending duplicates.
- Bots sync memory from `git diff <last-synced-sha>..origin/main -- BRAIN.md TEAM.md ROUTINES.md .agents/skills` ([Rolling README PRs](../../../BRAIN.md#rolling-readme-prs)), so make each change read correctly as a hunk: edit rules in place and delete superseded text.
- Define each rule exactly once, in the section or skill where it fits best, and link to it from elsewhere instead of repeating it. The Core rules index only names and links rules, under how each reaches bots ([How rules reach bots](../../../BRAIN.md#how-rules-reach-bots)): Always-on for a principle every turn needs, a skill for a rule needed at one moment (the skill names the rule), or a routine that carries it. Prefer a skill: a rule belongs where the action happens. A rule is a bold name ending in a period or colon, and every one needs its own index line.
- Keep each part doing its job: the story stays narrative, names no specific projects and has no "How it was measured" paragraph, the how-to stays generic, and the team reference matches the team as it runs today.
- Refresh [Results](../../../README.md#results) only with newly measured figures, and name their sources and windows.
- Write the current state with brief historical context, in official, certain wording. No Q&A or open-questions sections, and no back-and-forth narration.
- Keep [Always-on](../../../BRAIN.md#always-on) to about 12 shared principles a bot needs on every turn, one principle and one short example each; a rule for one bot goes in that bot's description. The weekly sync re-pastes Always-on into descriptions when it changes.
- Team changes follow [When to add a bot or split a lane](../../../BRAIN.md#team) and [Retiring a bot](../../../BRAIN.md#team); routine changes follow [Routine cadence](../../../BRAIN.md#routines-worth-copying).
- Keep word-for-word copies, such as routine prompts and bot descriptions, identical to the live text; any change to a bot's description, the sync's re-paste or a one-off, re-copies its TEAM.md entry in the same brain commit. Mark any part generalized for the public repo as noted. Bot description copies in TEAM.md are wrapped one sentence per line, as its profile note says.
- Keep code style out of this repo. It belongs in the styles repo (see [git-pr](../git-pr/SKILL.md)).
- Keep the README's [contents](../../../README.md#contents) list and BRAIN.md's [contents](../../../BRAIN.md#contents) list in sync with their H2 sections.
- Commit with Conventional Commits, with Justin as author and committer, and no trailers.
- Add changes to the week's one rolling brain PR, from any Grok Bot account: pull its latest head first, commit on top, and never open a second ([One rolling PR per repo](../../../BRAIN.md#rolling-readme-prs)). Whichever account has notes first opens the draft if none is open. Force-push only with `--force-with-lease` to rebase a behind PR ([Rolling README PRs](../../../BRAIN.md#rolling-readme-prs)).
