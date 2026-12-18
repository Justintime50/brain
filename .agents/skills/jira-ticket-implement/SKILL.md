---
name: jira-ticket-implement
description: 'Load it before any ticket write by any bot or helper (create, transition, assign, comment, link, close, triage or audit fixes), not only when implementing a ticket.'
---

# jira-ticket-implement

**Tickets are read-only unless the owner asks.** A ticket that is the work the owner authorized, such as a feature ticket whose plan the owner said to execute, is assigned to the owner, placed in the current active sprint (when its board has sprints) and read back to confirm, as below. Touching a ticket for something else, such as adding a Slack message to it as context, doesn't assign it. Feedback Steward's standing ask is in [its description](../../../TEAM.md#feedback-steward). A ticket blocked by unfinished outside work gets a comment linking the blockers, moves to Blocked, leaves the sprint, and its partial changes come out of the PR. Blocked tickets the owner unassigns stay unassigned and out of the sprint, and hygiene checks skip them.

**Every ticket write**, for any ticket a bot touches, including obsolete, inactionable and audit closes and tickets the human created:

1. **Assignee.** Assign the ticket to the human when it's work the owner authorized (above); otherwise skip steps 1–2. Look up their account id; don't guess.
2. **Sprint.** Put the ticket in the board's current active sprint, found from the board's open sprint, and cite its name or id. Closed tickets too.
3. **Write.** Make the change (transition, comment or link). Comments are brief and written as the human.
4. **Read back.** Re-fetch the ticket and confirm the assignee and the current active sprint where steps 1–2 applied. Report the check per ticket, and fix either one before reporting if it's wrong.
5. **Tracking note.** When a ticket's status changes, by a bot, a merge or anyone else, update every vault note that lists that ticket (such as the board's backlog note) in the same turn, following [vault-write](../vault-write/SKILL.md): remove a closed ticket rather than logging that it closed (the note lists only open, actionable work, with no update log, Done section or record of finished items, since Jira keeps that history), take a blocked or on-hold ticket off until it's unblocked, update an open ticket's shown status, drop any group left empty, and fix every count, table of contents entry and group summary it touched. Search the vault for the key, because a ticket can appear in more than one place.
6. **Handoffs.** Any brief that hands ticket work to another bot or helper says "load jira-ticket-implement before any ticket write" and pastes steps 1–5, because helpers don't see the sender's memory.

If the tracker has no "Won't Do" transition, close as Done with a comment saying why.

**Implementing a ticket:**

1. Move the ticket to In Progress (with the checklist above) and implement it as written. Verify the ask against the source of truth first; drop and report it if it doesn't hold.
2. Open a **draft** PR (never merge) with the ticket key in the title, so it shows in the tracker's development panel. Add a web link to the PR on the ticket.
3. When the PR is ready for the human's review, move the ticket to In Review and leave a short comment on what changed: intent and the PR URL.
4. Create a one-shot GitHub routine scoped to that PR, triggered on `pr-merged` and `pr-closed`. On merge, move the ticket to Done (with the checklist, including the tracking note), comment that it merged, and tell the human through Orchestrator. On close without merge, tell the human only. The routine deletes itself after it fires.
5. If the listener missed a merge, move the ticket to Done when you learn of it.

Ownership: the implementing bot opens the draft PR. Orchestrator owns the ticket transitions, the work comment, the web link, and the merge watcher, unless it delegates them explicitly; then the checklist travels with the brief.

Don't:

- Don't touch a ticket without the assignee and sprint checklist and the read-back.
- Don't leave the ticket in To Do while work is underway.
- Don't skip the comment, the web link, the ticket key in the PR title, or the merge watcher.
- Don't mark the ticket Done before the merge.
- Don't call a claim verified live when it was verified by reading code; say which.
