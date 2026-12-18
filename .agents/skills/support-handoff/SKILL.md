---
name: support-handoff
description: >-
  Use this when the human asks a bot to hand a user-feedback ticket (bug or
  simple ask) off to the support team through the helpdesk.
---
# Support handoff

Hands each user-feedback item in a batch to support through the helpdesk, then closes it on the bot side. Run it only when the human asks.

## Rules
- **Only support asks go to support.** Feedback that points to a real bug is pulled out of the batch, assigned to the human and investigated for a fix instead of handed off.
- **Internal notes only.** Every helpdesk comment, including the first, is a private internal note. Never post a public reply, because support owns all customer-facing email. That's for you to know, not text for the ticket, so the note never says it.
- **The human writes the note; the customer is only the requester.** The initial internal note is authored by the human's own helpdesk agent user. Set it explicitly when you create the ticket: the first comment's author is the ticket's submitter (for example `submitter_id` and `comment.author_id`), which many helpdesks default to the requester or API token owner. Later notes are also authored by the human's agent user. The customer is set only as the requester, the person support responds to, and never as a comment's author.
- **Take only what the human selected.** When the human picks a requester's name and email from an admin page, use only those two values. Ignore the page's URL and everything else on it, and take every ID from the source ticket's error-tracker issue.
- **Label IDs by what they are.** Use only the IDs the source ticket and its error-tracker issue give. Don't look IDs up in internal admin tools. Label each ID by what it verifiably is, based on where it came from. Don't infer an ID's type from a word in the URL path; an ID's type comes from its public prefix where it has one (for example, an ID starting `user_` is the user ID and one starting `agent_` is the agent ID; keep both when given), and a bare number from an admin URL is never used. If an ID's type isn't certain, leave the ID out or mark it unverified. Never guess.
- **Verbatim input.** The note copies the user's original message word for word. It must make sense on its own, since support can't open the error tracker or the ticket board.
- **PII.** Use the requester's name and email only to set the helpdesk requester. They, and the verbatim text, never appear in any bot chat, report, memory, vault, task or file other than the human's intake file. Reports carry only ticket keys and links.
- **Assignee.** Never assign the helpdesk ticket to the human. Leave it unassigned so support triages it.
- **Existing helpdesk users are read-only.** Never edit an existing helpdesk user record (name, email or anything else). Only create the ticket, plus a requester user if none exists for that email.
- **Comments are permanent.** Never delete or redact a helpdesk comment without the human's go-ahead. To fix a wrong note, add a corrected private note authored by the human.

## Steps
1. **Intake.** The human gives each batch's ticket keys and requester names and emails, either in chat or in a plain file in their home directory, `~/support-handoff.txt`, on their own computer, outside the synced vault. Read it and run every handoff in it.
   - If an item has no requester and the source ticket doesn't name one, ask the human through the coordinator. Never guess a requester.
2. **Duplicates.** Search the helpdesk for the item's tag (its ticket key) so you don't create a second ticket.
3. **Requester.** Search the helpdesk for a user with the requester's email. If one exists, use it as it is, even if its name looks wrong. If none exists, create one with the name and email from intake.
4. **Find the human's agent user** in the helpdesk (the signed-in agent, or a search for the human by name with an agent role) and note its user ID.
5. **Create the ticket** with a short subject, the customer as requester, the human's agent user as submitter and comment author, and one private internal note. The note holds:
   - the user's original message, verbatim, in a Markdown quote (`>` on each line) or a code block. Never put it between `---` separators: the helpdesk renders notes as Markdown, and `---` turns the text above it into a heading;
   - the context support needs: the page or URL it came from, the time, and any IDs the source ticket and its error-tracker issue give, each labeled by what it verifiably is;
   - a link to the source ticket;
   - any images from the source ticket or its error-tracker issue, uploaded via the helpdesk's file-upload API and attached to the initial private internal note via their upload tokens (delete any temporary downloaded image files afterward). Only surface an image for the human to upload by hand if the API upload fails.
6. **Tag** the ticket with the item's key and a handoff tag.
7. **Read back before going on.** Confirm all of these, and fix any miss before closing the source:
   - every comment is private;
   - the first note's author is the human's agent user, not the customer or an automation account;
   - the requester is the customer;
   - the ticket is unassigned;
   - the note text matches the original, every ID's label matches where that ID came from, and any source images are attached.
8. **Close the source.** Close the ticket and its error-tracker issue with the comment "Handed off to support: <helpdesk link>", and assign both to the human. Follow the [jira-ticket-implement](../jira-ticket-implement/SKILL.md) skill for the ticket.
9. **Mark it in chat.** Add a :handshake: reaction to the item's original error-tracker feedback message in the feedback chat channel (match it by the error-tracker feedback link or short ID), so people can see at a glance it was handed off. Skip it if the reaction is already there. The human asked for this standing reaction, so it needs no draft.
10. **Clean up.** Remove the item from the feedback note and update the note's counts, using the vault-write skill.
11. **Clear the intake.** Once every handoff is verified, truncate the intake file to empty, keeping only the lines that failed.
12. **Report** the ticket keys, helpdesk links, the reacted message's permalink, the readback (note author, requester, ID labels, attached images), and anything odd (including any image that couldn't be uploaded) to the coordinator. Then delete the requester details from your working context.
