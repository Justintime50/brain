---
name: support-handoff
description: >-
  Use this when the human asks a bot to hand a user-feedback ticket (bug or
  simple ask) off to the support team through the helpdesk.
---
# Support handoff

Hands each user-feedback item in a batch to support through the helpdesk, then closes it on the bot side. Run it only when the human asks.

## Rules
- **Internal notes only.** Every helpdesk comment, including the first, is a private internal note. Never post a public reply, because support owns all customer-facing email. That's for you to know, not text for the ticket, so the note never says it.
- **Verbatim input.** The note copies the user's original message word for word. It must make sense on its own, since support can't open the error tracker or the ticket board.
- **PII.** Use the requester's name and email only to set the helpdesk requester. They, and the verbatim text, never appear in any bot chat, report, memory, vault, task or file other than the human's intake file. Reports carry only ticket keys and links.
- **Assignee.** Never assign the helpdesk ticket to the human. Leave it unassigned so support triages it.

## Steps
1. **Intake.** The human leaves each batch's ticket keys and requester names and emails in a plain file in their home directory, `~/support-handoff.txt`, on their own computer, outside the synced vault, and never in chat. Read it yourself and run every handoff in it. If a line has no requester, don't guess; report its ticket key to the coordinator.
2. **Duplicates.** Search the helpdesk for the item's tag (its ticket key) so you don't create a second ticket.
3. **Requester name.** If the helpdesk requester already exists and its name isn't a plausible person or company name, set it to the intake file's name. Never leave a human-readable sentence as a user's name.
   - A name is implausible if it contains `?`, reads like a sentence, matches the ticket text, equals the email local part, is a generic word (hello, admin, info, support), or is a bare first name when the intake gives a full name.
   - Change an obvious all-lowercase or all-caps name to proper case.
   - If the helpdesk's update tool can't change a name, use its create-or-update-by-email with the existing primary email and the name only.
   - Read the name back afterward.
4. **Create the ticket** with a short subject and one private internal note. The note holds:
   - the user's original message, verbatim, in a Markdown quote (`>` on each line) or a code block. Never put it between `---` separators: the helpdesk renders notes as Markdown, and `---` turns the text above it into a heading;
   - the context support needs: the page or URL it came from, the time, the user or account ID and any object IDs the report gives;
   - a link to the source ticket.
5. **Tag** the ticket with the item's key and a handoff tag. Read it back to confirm that every comment is private, the ticket is unassigned and the note text matches the original.
6. **Close the source.** Close the ticket and its error-tracker issue with the comment "Handed off to support: <helpdesk link>", and assign both to the human. Follow the [jira-ticket-implement](../jira-ticket-implement/SKILL.md) skill for the ticket.
7. **Clean up.** Remove the item from the feedback note and update the note's counts, using the vault-write skill.
8. **Clear the intake.** Once every handoff is verified, truncate the file to empty, keeping only the lines that failed.
9. **Report** the ticket keys, helpdesk links and anything odd, such as the requester showing as the submitter, to the coordinator. Then delete the requester details from your working context.
