<div align="center">

# brAIn

The brAIn for my bot team.

<img src="https://raw.githubusercontent.com/justintime50/assets/main/src/brain/showcase.png" alt="Showcase">

</div>

## How I built a bot team that doubled my productivity

Setting up a team of AI bots in Grok Bot more than doubled the pull requests I merge, and the pace has held for about seven weeks. From Oct 21 to Dec 7, 2026 (6.9 weeks), I merged 155 PRs, 22.6 a week against 9.7 in the 12 weeks before (2.3x), and published 32 releases, 4.7 a week against 0.8. Against the 4 weeks just before, when I was already trying AI on my own, the gain is modest (1.2x merged PRs); the win there is that the same output now goes through bots, with one review gate and less of my time. More delivery without an increase in production errors or rollbacks - the process backs it up: bots never merge on their own, every PR goes through my review, and Adversarial Reviewer gives larger, nuanced or uncertain changes one comprehensive review once the work is done. The numbers are in [Results](#results). [How velocity doubled](#how-velocity-doubled) explains why.

The team is one coordinator bot I talk to, a few engineer bots that each own an area, and a handful of cross-cutting helpers: a reviewer, a researcher, and a historian that keeps the notes vault.

This repo does three jobs at once:

- **The story** of what the team changed, how it evolved and what I learned: [Results](#results), [How velocity doubled](#how-velocity-doubled) and [How the team evolved](#how-the-team-evolved).
- **Technical instructions** anyone can follow to build their own: [Step-by-step setup](#step-by-step-setup), [Connectors to set up](#connectors-to-set-up) and [Machines](#machines).
- **A backup and the current state of my team,** enough to recreate it, in [BRAIN.md](BRAIN.md) and the files it links: the manifesto, the rules and the per-account details in BRAIN.md, every bot's ready-to-paste description in [TEAM.md](TEAM.md), the shared skills in [.agents/skills](.agents/skills), and the routines with their full prompts in [ROUTINES.md](ROUTINES.md).

[BRAIN.md](BRAIN.md) is the single source of truth for the team's process and setup, and its backup and rebuild record. Bots read only it and the files it links, so routine reads and team syncs skip this README. Each rule reaches bots where they act: a short Always-on block every bot description carries, the skill for the moment it's needed, or the routine that runs it. After each brain merge, a sync re-pastes changed descriptions and installs changed skills, so bots don't drop rules. Nothing outside its [Account-specific setup](BRAIN.md#account-specific-setup) is tied to one employer; wherever my setup points at a company system, it uses a placeholder such as "your company's docs repo". Code style lives in my [styles repo](https://github.com/Justintime50/styles). To change either file, see [the update skill](.agents/skills/update-brain-readme/SKILL.md).

## Contents

- **[BRAIN.md](BRAIN.md): how the team works.** Bots read only it and the files it links: the core rules, rules and per-account setup in BRAIN.md, the team structure and bot profiles in [TEAM.md](TEAM.md), the shared skills in [.agents/skills](.agents/skills) and the routines in [ROUTINES.md](ROUTINES.md).
- **The story**
  - [Results](#results)
  - [How velocity doubled](#how-velocity-doubled)
  - [How the team evolved](#how-the-team-evolved)
- **Build your own**
  - [Step-by-step setup](#step-by-step-setup)
  - [Connectors to set up](#connectors-to-set-up)
  - [Machines](#machines)

## Results

These figures (measured from GitHub across every org and personal repo, bot work counted as mine) compare two periods with the bot team against the 12 and 4 weeks before it, as weekly averages: prior 12 weeks Jul 29 to Oct 20, prior 4 weeks Sep 23 to Oct 20, first 20 days Oct 21 to Nov 9, and latest 4 weeks Nov 10 to Dec 7, 2026.

| Metric | Prior 12 weeks | Prior 4 weeks | First 20 days | Latest 4 weeks |
| --- | --- | --- | --- | --- |
| PRs opened per week | 10.0 | 19.5 | 31.5 | 21.2 |
| PRs merged per week | 9.7 | 19.0 | 26.9 | 19.5 |
| Releases per week | 0.8 | 0.8 | 7.3 | 2.8 |
| Reviews on others' PRs per week | 13.3 | 18.5 | 29.4 | 14.0 |
| Distinct repos touched per week | 6.8 | 13.5 | 20.0 | 14.5 |
| Median hours from PR open to merge | 1.8 | 1.7 | 1.2 | 2.5 |

The first weeks included a few large batches of work, so the latest 4 weeks dipped from there, settling at 2.0x the 12-week baseline for merged PRs and level with the 4 weeks before (1.03x), with fewer reviews and slower merges. The work also shifted to bigger PRs: about 1,073 lines changed per merged PR in the latest 4 weeks, against 748 and 658 in the 4 and 12 weeks before.

## How velocity doubled

The increase came from the process this guide describes, not from any single rule.

I talk to one coordinator and leave the rest of the work with specialist bots that each own an area end to end. Several workstreams can run at once: a change that spans several repos finishes in about the time of one, and work that needs my review goes first so I can look at it while CI runs. Review is reserved for large, nuanced or uncertain changes, with one review once the work is done rather than on every push; small, certain work skips it. Routines and one-shot merge watchers finish the follow-up that used to wait on me: tickets move with the code, and the day's recap arrives without anyone chasing it. Questions, results and approvals all come through one place, so I have a single inbox and a single human gate. Nothing ships without my OK.

The same process also cuts waste. Bots hop less, because one owner stays with a task and only hands off what it cannot do. Rules are written down as soon as a decision is made, so the same question is not relitigated. Shared skills keep every worker on the same steps.

Any one of these instructions by itself is small and insignificant, but together they become the sum of a process that unlocks greater velocity. The quality bar stayed in place: bots never merge on their own, I review every PR, and an adversarial reviewer gives larger, nuanced or uncertain changes one comprehensive review once the work is done.

## How the team evolved

The team took about three weeks to settle. The short version:

1. **One bot per tool.** The first bots were named after their tools (Jira, Gmail, Slack, GitHub, a knowledge-base bot, a code bot). That was a quick way to learn what each connector could do.
2. **A coordinator and a quality gate.** The default bot became the **Orchestrator**, the single point of contact. An Obsidian vault became the shared "brain", with a single bot allowed to write to it. An **Adversarial Reviewer** was added to check bot-written code.
3. **The reorg.** Once the tool bots were mostly forwarding requests, they were replaced by a few owners of whole areas. Each owner uses the tools it needs directly. Retired bots were hidden first, then deleted once their useful memory had a new home.
4. **A read-only Researcher** took over long and cross-system lookups, so the owners can keep shipping.
5. **Leaner routines and one rulebook.** Routines were cut back to the cadence people act on, and a public style-guide README became the rulebook every bot codes and reviews against.
6. **Ticket work closes itself.** A shared skill and one-shot merge listeners tie bot PRs to tickets, so status follows the code without anyone chasing it.
7. **One voice, fewer gates.** Bots report everything about handed-off work to the coordinator, which distills it for you. Only engineer bots keep a one-line log in their own chats. The reviewer stopped gating everything: small, certain work skips it, and bigger work gets one review when it's done. Every claim needs a source.
8. **One keeper, direct writes.** The vault-owner role and the accomplishments log merged into one **Historian** bot. Owning bots write their own vault notes directly; the keeper owns shared index pages and the vault's rules file, and audits the vault daily.
9. **Bots code themselves.** An audit of how the engineers wrote code found cloud coding agents cost about twice as much per token as the bots' own work, left most of their commits unverified, and made busy engineers look idle while runs continued in the background. One docs restructure became a day-long serial relay of cloud runs for what one scripted pass could have done. Engineer bots now write, test and commit in their own worktrees, script bulk edits, request one review once the work is done and check in at a budget limit.
10. **Rules where bots act.** Bots see only their description, skill names and recent memories, so rules kept in memory or a long doc got dropped. Rules now ride where bots act: a short Always-on block pasted into every description, skills for the moment a rule is needed, and routine prompts. A sync after each brain merge re-pastes changed descriptions and installs changed skills, and a weekly Misses audit fixes the delivery of each broken rule the first time it happens.

Lessons from that path:

- Watch cost and time while work runs. A coordinator that steps in when a task drifts past its budget saves more than any schedule tweak.
- One bot per tool is fine for learning. When the bots mostly forward requests, regroup them into owners of whole areas.
- More bots doesn't mean more parallelism. One owner can fan out short-lived subagents.
- Short-lived workers beat permanent per-repo bots. Parallel writers drift unless they share full context, and every permanent bot is one more memory to keep in sync. Workers read the same spec and shared skills, then go away.
- Fan-out spends more per task. Each parallel worker reads the spec, so a four-repo change costs more than doing it serially, but it finishes in about the time of one repo. Use it for multi-repo changes, not small edits.
- Most usage comes from interactive work and bot-to-bot hops, not routines. Routines are only a few percent, so cutting hops saves more than trimming schedules. Idle bots are free.
- Measure a team change. Compare usage and hop counts about two weeks after a reorg, and split a lane only if one area is clearly a bottleneck.
- Keep one human approval gate. Nothing ships or posts without the human's OK; only fixes for review findings on a bot's own PR, draft or ready, go straight on.
- A clean-context reviewer bot is worth having. Ask it what would break, not for polish.
- Give the notes vault a keeper for shared pages and a daily audit; owning bots write their own notes directly with a sha guard (see [Vault layout](BRAIN.md#vault-layout)).
- Give the human one inbox and one voice: every bot's questions and reports go through the coordinator.
- Run routines only as often as someone will act on them.
- Write rules down right after whatever prompted them, where bots act on them: the Always-on block, a skill or a routine, not memory. Simplify before automating: my first version of this built a generator and a validator to keep long copies in sync, and the smaller rebuild needed neither.
- Let bots coordinate and code themselves in a worktree you can open; script bulk mechanical edits instead of hand-editing or relaying them to cloud runs.
- A shared read-only researcher keeps owners shipping, as long as quick checks stay with the owner.
- Let a merge trigger finish the ticket side; status that waits on a human to remember drifts.
- Gate review by risk, not habit; review once when the work is done, not every push, and ask for sources on every claim.

### Further reading

The design leaned on these public sources:

- Grok Bot docs: [Create and manage Bots](https://docs.x.ai/grok-bot/bots) (keep the roster small, and add a bot only when a job needs a long-lived owner), [Message and collaborate](https://docs.x.ai/grok-bot/chat-and-collaboration) (one owner per stage; every bot reply, including bot-to-bot, counts toward usage) and the [FAQ](https://docs.x.ai/grok-bot/faq) (bots share one computer, its files and logins, so they aren't a security boundary).
- First-party guides: [Grok Bot for Engineering](https://x.ai/bot/guides/grok-bot-for-engineering) (engineer bots that each own a product area and fan work out) and [How I run multiple teams of Grok Bots](https://x.ai/bot/guides/how-i-run-multiple-teams-of-grok-bots) (a coordinator staffing project group chats from reusable bots).
- Anthropic: [Building effective agents](https://www.anthropic.com/engineering/building-effective-agents) (start simple; add orchestrator-workers or parallelization only where it pays) and [How we built our multi-agent research system](https://www.anthropic.com/research/multi-agent-research-system) (multi-agent runs use far more tokens, and coding has fewer truly parallel tasks than research).
- Cognition: [Don't Build Multi-Agents](https://cognition.com/blog/dont-build-multi-agents) and [Multi-Agents: What's Actually Working](https://cognition.com/blog/multi-agents-working) (share full context, keep writes single-threaded, use a clean-context reviewer).
- OpenAI: [A practical guide to building agents](https://openai.com/business/guides-and-resources/a-practical-guide-to-building-agents/) (the manager pattern versus decentralized handoffs).
- LangChain: [How and when to build multi-agent systems](https://www.langchain.com/blog/how-and-when-to-build-multi-agent-systems) (reads parallelize far better than writes).

## Step-by-step setup

These steps build the team described in [The current team](TEAM.md#team-structure) on a fresh Grok Bot account. Swap in your own repos, systems and names as you go.

1. **Account and computer.** Create the Grok Bot account. Install the desktop app on your computer, register it, set local-tool permission to "always", and keep the app running.
2. **Connectors.** Connect GitHub, Gmail, Slack, Atlassian, Google Drive and Google Docs (see [Connectors to set up](#connectors-to-set-up) for the Gmail scope and GitHub repo grants a rebuild needs).
3. **Lock down tools.** In global settings, turn off the connector tools listed in [Connectors to set up](#connectors-to-set-up), set your time zone so every bot reports times in your zone, and turn on auto-update when idle. If you register a phone, give it "ask", not "always".
4. **Vault.** Create a private git repo for your Obsidian vault and clone it on your computer. Install the Obsidian Git plugin, and set it to auto commit, push and pull every 5 minutes, plus pull on open.
5. **Check your computer.** Confirm `gh auth status` shows your account, your SSH key works, your repos are where you expect, and the vault from step 4 syncs with Obsidian Git.
6. **Orchestrator.** Rename your primary bot to Orchestrator, send its [description](TEAM.md#ready-to-paste-descriptions), with the [Always-on](BRAIN.md#always-on) lines pasted in, as a message and ask it to remember it; rules reach it through Always-on, skills and routines, not memory.
7. **Specialists.** Create the other bots in this order: Historian → the engineer bots → Researcher → Adversarial Reviewer. Historian comes early because it keeps the vault (shared index pages, the rules file, git sync and a daily audit); other bots write their own notes directly (see [Vault layout](BRAIN.md#vault-layout)). The reviewer depends on the others. For each bot, create it with its name and picture (see [Profile pattern](#profile-pattern)), send its description as the bot's first message and ask it to remember it, leave the label empty, and turn on notifications for agent updates; its rules reach it through its description, skills and routines, not memory.
8. **Team-wide rules.** Each rule is defined once, grouped by how it reaches bots ([How rules reach bots](BRAIN.md#how-rules-reach-bots)). Paste the [Always-on](BRAIN.md#always-on) lines into every description word for word, followed by each bot's role lines from [TEAM.md](TEAM.md#ready-to-paste-descriptions); the rest reach bots through the [handoff](.agents/skills/handoff/SKILL.md), [git-pr](.agents/skills/git-pr/SKILL.md) and other shared skills, saved live from this repo, and the routines.
9. **Shared skills.** Ask Orchestrator to save each of the fourteen [shared skills](BRAIN.md#shared-skills-worth-copying) as a shared skill, replacing the examples with your own repos and tracker. [modernization](.agents/skills/modernization/SKILL.md) is **Personal account only (for now)**; see the [skills table](.agents/skills/README.md).
10. **Routines.** Ask the owning bot to create each of the [routines](ROUTINES.md#routine-list) with the schedule or trigger in the table, starting with the morning nudge, which carries the morning recap, and the daily brain README PR.
11. **Smoke test.** Give each bot one harmless, read-only task. For example: Historian lists the vault, an engineer runs `gh pr list` or `git status` in its repo, Orchestrator summarizes your inbox and one Slack thread, and Researcher answers one sourced question.
12. **Grow the rules from real decisions.** When a bot slips, write the rule down right away where every bot sees it. If it's about code style, put it in your style-guide README.

Usage limits depend on your plan. On a plan with tighter caps, start with fewer routines and add them as you need them.

### Profile pattern

Each bot has a name, a picture, an optional label (leave it empty) and a description. Personal bots have no description field, so send the description as the bot's first message and ask it to remember it. A shared bot still has a description field; paste it there. Either way, the description does most of the work, so write it in the first person and cover:

1. **What it owns.** Name the repos, systems or folders.
2. **How work reaches it, and where results go.** Usually "from Orchestrator, back to Orchestrator".
3. **Guardrails.** The shared [Always-on](BRAIN.md#always-on) lines, word for word, plus its own role lines.
4. **Lane boundaries.** Who owns the neighboring areas, so it can flag crossover instead of doing it.

A shape that works for engineer avatars is the same icon in a different color per engineer, with a distinct icon for each cross-cutting bot. That makes the bot list easy to scan.

If your bots start without descriptions, have the coordinator draft each one from that bot's chat history. Comparing the drafts shows overlapping duties; give each duty a single owner.

Keep rules out of the bot's memory: memory holds facts and state, and rules reach the bot through its description, skills and routines.

## Connectors to set up

Connectors are set up once for the account, and every bot sees the same set.

| Connector | Used for | Default policy |
| --- | --- | --- |
| GitHub | PRs, issues, CI, merge-watcher triggers | Bots push PR branches and open drafts. They merge only ready-for-review PRs when you explicitly tell them to. |
| Gmail | Reads, triage, drafts | Drafts only. Trash, never delete. |
| Slack | Reads, summaries, drafts | Posts only when you ask, in your voice. |
| Jira / Confluence (Atlassian) | Ticket lookups, the jira-ticket-implement flow | Read-only unless you ask. |
| Google Drive | Reading docs and files | Read-only. |
| Google Docs | Reading docs, such as a style guide | Read-only. |
| X (optional) | Reading posts | Optional. |

Connector details a rebuild needs:

- Connect Gmail with the modify or trash scope, so cleanup can move threads to trash.
- The GitHub connector only sees repos you grant to its app. Add any private repos your bots or merge watchers need, or those calls fail.

**Turn off risky connector tools in global settings.** This is what actually keeps bots from sending or editing, so do it on day one:

- Gmail: `forward`, `send_draft`, `send_email`
- Google Drive: `add_comment`, `create_file`, `create_folder`, `move_or_rename`, `reply_to_comment`, `share_file`, `trash_file`, `update_file`, `update_file_content`
- Google Docs: `delete_content`, `replace_text`
- Slack: optionally `slack_send_message` and `slack_schedule_message`, if you'd rather bots never post

**The vault isn't a connector.** It's a git-backed Obsidian vault in a private repo on your computer, synced by the Obsidian Git plugin (step 4 of [Step-by-step setup](#step-by-step-setup)). Who writes to it is in [Vault layout](BRAIN.md#vault-layout) and the [vault-write](.agents/skills/vault-write/SKILL.md) skill.

## Machines

Register your computer in the Grok Bot desktop app with local-tool permission "always" and keep the app running; on a Mac, long jobs run under `caffeinate`. Load your SSH key into the keychain once so git never stops at a passphrase. Your account's private brain doc lists your machines, where previews run and whether `localhost` is allowed. The rules bots follow on every machine, including never signing GitHub in on the shared box, are in [BRAIN.md](BRAIN.md#machines).
