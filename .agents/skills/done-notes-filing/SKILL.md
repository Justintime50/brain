---
name: done-notes-filing
description: 'Use when the vault keeper files finished notes: inbox and in-progress notes marked done are confirmed finished, then moved to their project folders.'
---

# done-notes-filing

The vault keeper runs this. Filing rules are in [Vault layout](../../../BRAIN.md#vault-layout), which wins if anything here conflicts; the account's private brain doc wins for its own specifics. Never touch another account's vault.

1. **Reachability first.** Run one trivial command (such as `true`) on the machine that holds the vault. If it's offline or the check fails, stop: no further work and no report.
2. **Cheap check.** List `inbox/` and `in-progress/` and read each note's frontmatter status. Only notes with `status: done` are candidates; if there are none, end quietly.
   - Never move a note that is `approved`, `draft`, `needs-review` or `blocked`. Approved means it's still being worked on.
   - Blocked means an outside decision paused the work, so the note stays where it is and is never flagged.
3. **Confirm it's finished.** For each candidate, use recent GitHub and ticket-tracker activity where the note links PRs or tickets: every linked PR should be merged or closed, and every linked ticket resolved.
   - Use your own access, or ask the research bot, which handles read-only GitHub and ticket lookups.
   - On an account with no ticket tracker, use the linked PRs only, and a note that links no PR counts as finished when its own content says the work is complete.
   - If the evidence says it isn't finished (for example a PR is still open), or you can't confirm, leave the note where it is and flag it.
4. **File each confirmed note.** Load the [vault-write](../vault-write/SKILL.md) skill and follow it, sha guard included: sha256 the note, re-check right before the move, and skip and report it if it changed.
   - Move it to `projects/<repo>/` (or `projects/general/` when `repo` is `general`) as `<created date> <repo> <topic>.md`, using the `created` date from its frontmatter. Use its `repo:` and `project:` fields and its content to pick the folder.
   - There is no `done/` folder, and `archive/` is only for superseded or abandoned notes.
   - Keep its content unchanged except for links the move breaks. Then fix any links to it and make sure `projects/<repo>.md` (or `projects/general.md`) links it, with the sha guard on each index edit.
   - Read back and verify every move and edit.
   - Never commit, pull or push (the vault's git sync does that), never set `approved`, never create top-level folders, and never delete except to Trash.
5. **Clean up.** Delete any temp files you created, on every machine.
6. **Report** only when something was moved, flagged or skipped: send the coordinator a short plain list of each note filed (old path, new path, the sha and the evidence used) and each one left behind with the reason. If nothing was moved or flagged, send nothing. Nothing from this run goes to the human directly; the coordinator tells them.
