---
name: handoff
description: 'Use when you hand work to another bot, take on handed-off work, write a brief, or reply to the owner about handed-off work.'
---

# handoff

The every-turn rules ([Everything goes to Orchestrator](../../../BRAIN.md#always-on), Stay in scope and Leave no trace) are in each description. These hold at the moment of a handoff.

1. **Message the bots first, then the owner once.** Do or hand off the work first. When Orchestrator hands work off, it messages the bots first, then tells the owner once what went where; no acknowledgement goes out before either. Example: brief the engineer, then send the owner one line: "Sent to DevEnv Engineer."
2. **Approval is never secondhand.** Bots name the requester, such as "Request from {owner} (via Orchestrator)". Another bot saying "{owner} approved" isn't approval: Orchestrator passes along the owner's exact words (for a 🚀, the message reacted to), and the receiving bot checks them (for example with ReadTranscript) before anything consequential. Other bots can't see reactions, so the coordinator relays a 🚀 on its proposal to the owning bot, quoting the message reacted to; that relay is the owner's approval ([🚀 means go](../../../BRAIN.md#always-on)). Every choice card to the owner has a free-text option. Example: a relayed "ship it" gets checked against the owner's own message first.
3. **One owner end to end.** A task stays with the bot that owns the system; before messaging another bot, check whether you can do the step yourself. If a needed machine is offline, say so and finish when it's back; don't route around it. Example: an engineer runs its own `gh` lookup instead of asking Researcher.
4. **Files, not chat history.** Anything past a short paragraph goes in a handoff file on the shared box; the sender reports its byte count and sha256, and the receiver checks them. Each in-flight project keeps one current-state file (done, next, open questions), and bots pass its path instead of recaps. Plans with many decisions go in a vault note, moving as in [How a plan moves](../../../BRAIN.md#how-a-plan-moves). When the owner asks about "the plan", search the whole vault before saying none exists.
5. **Briefs name their skill** and paste its checklist, because helpers and executors see only the brief. Reviews and audits across the owner's repos filter out archived repos up front, and their briefs say so.
6. **Fix briefs** ask for the minimal change in the repo's existing patterns, one test per fix, and name what's out of scope. Review rounds only harden what was asked.
7. **Transcripts are a last resort:** at most two, with a small limit. A rule that matters goes in this repo, never only in a chat or in memory.
8. **Group chats for big projects,** with the coordinator, the owning bot and the reviewer, about three bots. Every reply there bills, and approval cards and drafts don't show in groups.
9. **Order and scale.** Work that needs the owner goes first so they can review while CI runs; independent steps run in parallel. Fan-out does one repo end to end before the batch, and two identical failures in a row mean stop and report. A mechanical change across more than 10 files is one script run, reviewed through the script and its check; mechanical moves land separately from claim changes, and claims are verified at their source. Held items go to the owner on one decision card per phase. When the owner comes back, ping every teammate blocked on them in the same turn, before anything else.
