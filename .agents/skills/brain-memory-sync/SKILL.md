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
4. **Always-on block.** First save your current description, word for word, to a handoff file on the shared box (`<handoff>/<bot>-description-<date>.md`) as the backup. Then rewrite the always-on block in your description from your generated block in [TEAM.md](../../../TEAM.md) (built from the tagged rules by `scripts/build-brain.sh`, as in [How rules reach bots](../../../BRAIN.md#how-rules-reach-bots)) with UpdateProfile, filling `{owner}` and `[placeholders]` from your account and the private brain doc. The block starts with a line reading `Always-on:`, follows the paragraph that says who you are and what you own, holds one line per rule, and ends at the next blank line; the description continues only after a blank line. In the same update, remove any other description lines that restate a block line. Read the description back and confirm the block matches word for word after that substitution.
5. **Memory holds facts and state, not rules.** A memory that restates a rule the brain delivers can go, but only through a dry run the owner approves:
   - Run this step only for rules whose delivery is live: an `always` rule now in your description, or a `trigger` rule whose skill the coordinator's message lists as installed live. Skip it entirely when the message lists no live skills.
   - A candidate is a memory that restates a named rule from the [Core rules index](../../../BRAIN.md#core-rules-index). Always keep the owner's dated decisions, workstream state, task constraints (such as a PR not to touch or something not to post) and account specifics, whatever they say, plus facts such as shas, ids, paths and preferences.
   - Write the candidates to a handoff file (`<handoff>/<bot>-memory-candidates-<date>.md`): each memory's text and the index rule it restates, with no secrets or personal data, plus the path of your description backup from step 4. Send the coordinator its path, byte count and sha256, and delete nothing yet.
   - When the coordinator relays the owner's approval, delete exactly the approved memories, nothing else, and reply in one line with the count.
6. Report any process rule left in your memory that the brain files don't carry and the open rolling PR doesn't already queue. Employer- or account-specific items go to the private brain doc through its keeper. Bots only pull; brain changes go through the daily brain PR update.
7. Save the new brain and styles main shas.

**No recorded sha.** Read the four brain paths and the styles README in full once (skipping items not applicable to your account), then do steps 4 and 5 and save both main shas.

## Each bot, on the sync message

The coordinator's message gives both ranges (`<old>..<new>`) and the skills now installed live. Run steps 1–7 from your own last-synced shas, then reply to the coordinator in one line:

- whether any description line outside the always-on block changed, and if so the path, byte count and sha256 of a handoff file holding your new description word for word;
- the path, byte count and sha256 of your memory candidates file, or "no candidates".

## The coordinator's run

1. Read the sync state file: the ISO week of the last sync and the brain and styles main shas it synced to. If this week's sync is done, stop quietly.
2. If last week's rolling brain or styles PR (the one marked ready) is still open, tell the owner in one line, with its link, to merge it so the sync can run, then stop. Re-check on later runs and sync once it merges.
3. **Live skills first.** For every skill named by a `trigger:` tag in the Core rules index, and every skill the diff changed, skipping skills the account's Work or Personal column marks as unused, update the live shared skill from the brain main copy (a temp clone, as in step 1):
   - **Map the name.** Use the account's live name for the skill when it differs from the repo name (the private brain doc lists any renames), and never create a second skill under the repo name.
   - **Back it up.** Save the current live skill, frontmatter and body word for word, to `<handoff>/<skill>-live-<date>.md` before changing it.
   - **Substitute.** Apply the account's substitutions to the repo copy, as README step 9 does: its own repos, tracker, names and the live names of skills it links, keeping account-specific lines the live skill carries. Rewrite every repo-relative `../` link to the linked skill's live name, or to the file and section on brain main (for example `BRAIN.md#always-on` in the brain repo). Then save it.
   - **Read it back,** confirm it matches the substituted text, and confirm no `../` link is left.

   Note which skills are confirmed live; only those count as delivered in step 5.
4. Run steps 1–6 for your own memory and description. If both diffs are empty, record the week and stop quietly.
5. Send every bot one sync message with both ranges and the list of confirmed live skills, asking each to run this skill's steps from its own last-synced shas and reply as in [Each bot, on the sync message](#each-bot-on-the-sync-message).
6. Once the bots reply, check each handoff file's byte count and sha256, then send the owner one decision with every bot's memory candidates (including your own). Relay the owner's approval, item by item, to each bot; nothing is deleted without it.
7. Re-copy each description that changed outside its always-on block, from its handoff file, into [TEAM.md](../../../TEAM.md) through the week's rolling brain PR ([One rolling PR per repo](../../../BRAIN.md#rolling-readme-prs)), generalized as its profile note says, then confirm `scripts/build-brain.sh` reports TEAM.md current.
8. Record this ISO week and the new shas in the sync state file.
9. Tell the owner in one short message the ranges synced and what changed.

Never merge, force-push or approve anything.
