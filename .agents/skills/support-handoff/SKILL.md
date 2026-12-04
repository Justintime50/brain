---
name: support-handoff
description: >-
  Use this when the human asks a bot to hand a user-feedback ticket (bug or
  simple ask) off to the support team through the helpdesk.
---
# Support handoff

Hands one user-feedback item to support through the helpdesk, then closes it on the bot side. Run it only when the human asks for that item.

## Rules
- **Internal notes only.** Every helpdesk comment, including the first, is a private internal note. Never post a public reply, because support owns all customer-facing email. That's for you to know, not text for the ticket, so the note never says it.
- **Verbatim input.** The note copies the user's original message word for word. It must make sense on its own, since support can't open the error tracker or the ticket board.
- **PII.** Use the requester's name and email only to set the helpdesk requester. Never keep them, or the verbatim text, in memory, notes, tasks or files.
- **Assignee.** Never assign the helpdesk ticket to the human. Leave it unassigned so support triages it.

## Steps
1. **Requester.** Get the requester's name and email from the human. If you don't have them, ask through the coordinator and don't guess.
2. **Duplicates.** Search the helpdesk for the item's tag (its ticket key) so you don't create a second ticket.
3. **Create the ticket** with a short subject and one private internal note. The note holds:
   - the user's original message, verbatim, in a Markdown quote (`>` on each line) or a code block. Never put it between `---` separators: the helpdesk renders notes as Markdown, and `---` turns the text above it into a heading;
   - the context support needs: the page or URL it came from, the time, the user or account ID and any object IDs the report gives;
   - a link to the source ticket.
4. **Tag** the ticket with the item's key and a handoff tag. Read it back to confirm that every comment is private, the ticket is unassigned and the note text matches the original.
5. **Close the source.** Close the ticket and its error-tracker issue with the comment "Handed off to support: <helpdesk link>", and assign both to the human. Follow the [ticket-implement](../ticket-implement/SKILL.md) skill for the ticket.
6. **Clean up.** Remove the item from the feedback note and update the note's counts, using the vault-write skill.
7. **Report** the helpdesk link and anything odd, such as the requester showing as the submitter, to the coordinator. Then delete the requester details from your working context.
