---
name: vault-write
description: 'Use when any bot needs to create or change a note in the human''s notes vault: owning bots write their own notes directly with a sha guard, while shared index pages and the vault''s rules file go through the keeper bot.'
---

# vault-write

The layout rules are in [Vault layout](../../../BRAIN.md#vault-layout), including Vault writes use a sha guard, Frontmatter, Folders and names, Statuses, Session-summary notes, Other vault rules and Access inventory; read it before writing.

1. **Your own notes.** The bot that owns the work writes its notes directly (new notes and edits to notes it created or owns). Follow the vault's note rules. Don't add new top-level folders without the human's OK.
2. **Sha guard.** Read the target file (if it exists) and record its sha256. Right before writing, re-read and compare the sha. If it changed (the human or another bot edited it), merge their changes into yours instead of overwriting. Write to the exact vault path, then read it back and confirm the content and sha. If the copy landed somewhere else, move it into place and re-verify.
3. **Shared files go through the keeper.** Index and project pages that many notes link from, the vault's rules or pointer file (`AGENTS.md`), and anything another bot owns. Ask the keeper for the change: target path, what should change and why, with full content in a handoff file (byte count and sha256) for new or verbatim content. Tell the keeper when a new note of yours should be linked from an index.
4. **Never commit by hand,** rewrite history or force-push: the vault's git sync (for example the Obsidian Git plugin) commits, pushes and pulls on its own. If the file shows as uncommitted, leave it; it will sync.
5. **Log the write** (path, sha before and after, conflict yes or no) where your role keeps its log, and report the final vault path to whoever asked. Never put secrets (tokens, keys, passwords) in a vault note.

**The keeper's audit.** The keeper bot audits recent vault changes on a schedule: it checks frontmatter, names and folders, fixes small slips, links new notes into indexes, and flags anything that needs the human's decision. A direct write isn't finished business until it passes that audit; fix anything the keeper flags on your notes.
