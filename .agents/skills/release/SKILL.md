---
name: release
description: 'Use when a library, package or project needs a version bump, changelog entry and release, for one repo or several, including thanking external contributors once it ships.'
---

# release

1. Find the last release's precedent in each repo: version files, changelog format, and whether the bump went in the feature PR or its own PR.
2. Pick the semver bump: patch for fixes, minor for new features, major for breaking changes. If it isn't obvious, ask.
3. Update every version location and add the changelog section in the existing format.
4. Run build, lint and tests, and check that CI is green.
5. Send it through the review loop when the change is large, nuanced or uncertain, and get the human's words before marking it ready. Merge only as [Merge only ready PRs when asked, and never push to a default branch](../../../BRAIN.md#always-on) allows.
6. Tag, create the GitHub release and publish only when the human explicitly instructs you to release ([Releases need an explicit go-ahead](../git-pr/SKILL.md)). Report release links and registry versions afterward. Report odd registry dist-tags rather than changing them.
7. Before releasing: on the default branch, CI green, the tag doesn't exist yet, and every version location is correct. Create the GitHub release under your account, with a `v` tag, the changelog entry as the body, marked latest, and never as a draft or prerelease. Let CI publish. You handle registry auth and dist-tags. Releases for several libraries, packages or projects can run in parallel once these checks pass.
8. After the release publishes, draft one short thank-you in the owner's voice for each external contributor's issue or PR (anyone outside the owner and the bot team) that the changelog entry, the release's PRs or recent related issues link, saying it shipped in [vX.Y.Z](<release link>) and updating picks it up. Send the drafts for the owner's OK before posting.
