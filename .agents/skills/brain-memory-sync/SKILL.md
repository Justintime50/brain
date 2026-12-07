---
name: brain-memory-sync
description: 'Use when syncing a bot''s memory with the brain repo after a rolling PR merges: the coordinator''s weekly run, and each bot''s sync when the coordinator sends the sync message.'
---

# brain-memory-sync

When the sync runs is in [Rolling README PRs](../../../BRAIN.md#rolling-readme-prs) and the [Weekly brain memory audit](../../../ROUTINES.md#weekly-brain-memory-audit) routine. The brain files are `BRAIN.md TEAM.md ROUTINES.md .agents/skills` in the brain repo; the styles file is the styles repo's `README.md`.

**Diff, never a full re-read.**

1. Fetch both repos. They're public, so a temp clone works; delete it afterward, and never sign GitHub in on the shared box.
2. Run `git diff <brain-sha>..origin/main -- BRAIN.md TEAM.md ROUTINES.md .agents/skills` in brain and `git diff <styles-sha>..origin/main -- README.md` in styles, from the shas you last synced to.
3. Add, update or forget memory facts to match every changed hunk.
   - Apply only what fits your account: skip anything the Work and Personal checkbox columns (TEAM.md, ROUTINES.md, `.agents/skills/README.md`) or [Account-specific setup](../../../BRAIN.md#account-specific-setup) mark as not applicable to it. The private brain doc wins for its own specifics.
   - Treat text that moved between the four brain paths as unchanged, never as deleted.
4. **Always-on block.** Rewrite the always-on block in your description from your generated block in [TEAM.md](../../../TEAM.md) (built from the tagged rules by `scripts/build-brain.sh`, as in [How rules reach bots](../../../BRAIN.md#how-rules-reach-bots)) with UpdateProfile, filling `{owner}` and `[placeholders]` from your account and the private brain doc. The block starts with a line reading `Always-on:`, follows the paragraph that says who you are and what you own, holds one line per rule, and ends at the next blank line; the description continues only after a blank line. In the same update, remove any other description lines that restate a block line. Read the description back and confirm the block matches word for word after that substitution.
5. **Memory holds facts and state, not rules.** Delete each memory that states a rule the brain now delivers (in your description, a skill or a routine); keep facts and state, such as shas, ids, paths and preferences.
6. Report any process rule left in your memory that the brain files don't carry and the open rolling PR doesn't already queue. Employer- or account-specific items go to the private brain doc through its keeper. Bots only pull; brain changes go through the daily brain PR update.
7. Save the new brain and styles main shas.

**No recorded sha.** Read the four brain paths and the styles README in full once (skipping items not applicable to your account), then do steps 4 and 5 and save both main shas.

## Each bot, on the sync message

The coordinator's message gives both ranges (`<old>..<new>`). Run steps 1–7 from your own last-synced shas, and reply to the coordinator in one line when the message asks for a reply.

**Precedence.** The brain wins for generic process and the private brain doc for its own specifics, as in [Precedence](../../../BRAIN.md#private-brain-docs); flag any conflict to the coordinator.

## The coordinator's run

1. Read the sync state file: the ISO week of the last sync and the brain and styles main shas it synced to. If this week's sync is done, stop quietly.
2. If last week's rolling brain or styles PR (the one marked ready) is still open, tell the owner in one line, with its link, to merge it so the sync can run, then stop. Re-check on later runs and sync once it merges.
3. Run steps 1–6 for your own memory and description. If both diffs are empty, record the week and stop quietly.
4. Send every bot one sync message with both ranges, asking each to run this skill's steps from its own last-synced shas and reply in one line saying whether its description changed.
5. Once the bots reply, re-copy each description that changed outside its always-on block into [TEAM.md](../../../TEAM.md) in this week's rolling brain PR, opening it if none is open ([One rolling PR per repo](../../../BRAIN.md#rolling-readme-prs)), generalized as its profile note says, then confirm `scripts/build-brain.sh` reports TEAM.md current.
6. Record this ISO week and the new shas in the sync state file.
7. Tell the owner in one short message the ranges synced and what changed.

Never merge, force-push or approve anything.
