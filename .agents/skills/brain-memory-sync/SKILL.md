---
name: brain-memory-sync
description: 'Use when you save a standing rule or decision from the owner, and when syncing a bot''s memory with the brain repo after a rolling PR merges: the coordinator''s weekly run, and each bot''s sync when the coordinator sends the sync message.'
---

# brain-memory-sync

When the sync runs is in [Rolling README PRs](../../../BRAIN.md#rolling-readme-prs) and the [Weekly brain memory audit](../../../ROUTINES.md#weekly-brain-memory-audit) routine. The brain files are `BRAIN.md TEAM.md ROUTINES.md .agents/skills` in the brain repo; the styles files are the styles repo's `README.md` and `docs/`.

**Push on save.** When you save a standing rule or decision from the owner, or make a skill or process update, push it in the same turn to the open rolling draft PR in the brain repo, or the styles repo for code style; if none is open, open a new rolling draft PR ([One rolling PR per repo](../../../BRAIN.md#rolling-readme-prs)). Only when the local computer is unavailable, append one line (the date, the owner's quote and your bot name) to `<handoff>/brain-pending.md` or `<handoff>/styles-pending.md` instead; the next update to that repo, or its daily run, adds those lines and clears them once committed. Account-specific decisions go in the same turn to `<handoff>/<private brain doc>-pending.md` for the private brain doc's keeper.

**Diff, never a full re-read.**

1. Fetch both repos. They're public, so a temp clone works; delete it afterward, and never sign GitHub in on the shared box.
2. Run `git diff <brain-sha>..origin/main -- BRAIN.md TEAM.md ROUTINES.md .agents/skills` in brain and `git diff <styles-sha>..origin/main -- README.md docs/` in styles, from the shas you last synced to.
3. Add, update or forget memory facts to match every changed hunk.
   - Apply only what fits your account: skip anything the Work and Personal checkbox columns (TEAM.md, ROUTINES.md, `.agents/skills/README.md`) or [Account-specific setup](../../../BRAIN.md#account-specific-setup) mark as not applicable to it. The private brain doc wins for its own specifics.
   - Treat text that moved between the four brain paths as unchanged, never as deleted.
4. **Always-on.** Only when the diff changed [Always-on](../../../BRAIN.md#always-on) or your own [TEAM.md](../../../TEAM.md) description, or when the private brain doc's Always-on lines or your role lines in it no longer match your description word for word (check this at every sync, because private brain doc changes don't show in the diff): save your current description word for word to `<handoff>/<bot>-description-<date>.md` as the backup, then with UpdateProfile replace the lines after its `Always-on:` line with the shared lines, then the private brain doc's Always-on lines, then your TEAM.md role lines and your role lines from the private brain doc's rules index, filling `{owner}` and `[placeholders]` from your account and the private brain doc, and remove any other line they restate. Read it back and confirm it matches word for word.
5. **Memory holds facts and state, not rules.** Once, at rollout, as a dry run the owner approves: write each memory that restates a named rule from the [Core rules index](../../../BRAIN.md#core-rules-index) to `<handoff>/<bot>-memory-candidates-<date>.md` (its text and the rule, no secrets or personal data) and send the coordinator its path, byte count and sha256. Always keep the owner's dated decisions, workstream state, task constraints and account specifics, plus facts such as shas, ids, paths and preferences. Delete only the memories the coordinator relays as approved.
6. **Backstop.** Follow Push on save for any process rule left in your memory that the brain files, the open rolling PR and the queues don't already carry, and name it in your reply so its delivery gets fixed. Employer- or account-specific items go to the private brain doc through its keeper. Memory syncs only pull; brain changes go to the rolling PR as they come.
7. Save the new brain and styles main shas.

**No recorded sha.** Read the four brain paths and the styles repo's README.md and docs/ in full once (skipping items not applicable to your account), then do step 4 and save both main shas.

## Each bot, on the sync message

The coordinator's message gives both ranges (`<old>..<new>`). Run steps 1–7 from your own last-synced shas (step 5 only when the message says it's the rollout), then reply to the coordinator in one line, naming any description change outside the Always-on lines with the path, byte count and sha256 of a handoff file holding the new description.

## The coordinator's run

1. Read the sync state file: the ISO week of the last sync and the brain and styles main shas it synced to. If this week's sync is done, stop quietly.
2. If last week's rolling brain or styles PR (the one marked ready) is still open, stop quietly: its merge starts the sync, and the coordinator's Monday morning recap carries the merge reminder.
3. **Changed skills first.** For each skill the diff changed, skipping skills the account's Work or Personal column marks as unused, update the live shared skill from the brain main copy (a temp clone, as in step 1):
   - **Map the name.** Use the account's live name for the skill when it differs from the repo name (the private brain doc lists any renames), and never create a second skill under the repo name.
   - **Back it up.** Save the current live skill, frontmatter and body word for word, to `<handoff>/<skill>-live-<date>.md` before changing it.
   - **Substitute.** Apply the account's substitutions to the repo copy, as README step 9 does: its own repos, tracker, names and the live names of skills it links, keeping account-specific lines the live skill carries. Rewrite every repo-relative `../` link to the linked skill's live name, or to the file and section on brain main (for example `BRAIN.md#always-on` in the brain repo). Then save it.
   - **Read it back,** confirm it matches the substituted text, and confirm no `../` link is left.
4. Run steps 1–6 for your own memory and description. If both diffs are empty, still run step 4's private brain doc check, then record the week and stop quietly.
5. Send every bot one sync message with both ranges, asking each to run this skill's steps from its own last-synced shas and reply as in [Each bot, on the sync message](#each-bot-on-the-sync-message).
6. Re-copy any description a bot reports changed, as [update-brain-readme](../update-brain-readme/SKILL.md) says. At rollout only, send the owner one decision with every bot's memory candidates, checking each file's byte count and sha256, and relay the approved items to each bot.
7. Record this ISO week and the new shas in the sync state file.
8. Tell the owner in one short message the ranges synced and what changed.

Never merge, force-push or approve anything.
