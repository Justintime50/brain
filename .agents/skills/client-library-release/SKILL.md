---
name: client-library-release
description: 'Use when a library needs a version bump, changelog entry and release, for one library or several, including thanking external contributors once it ships.'
---

# client-library-release

1. Find the last release's precedent in each repo: version files, changelog format, and whether the bump went in the feature PR or its own PR.
2. Pick the semver bump: patch for fixes, minor for new params or features, major for breaking changes. If it isn't obvious, ask.
3. Update every version location and add the changelog section in the existing format.
4. Run build, lint and tests, and check that CI is green.
5. Send it through the review loop, and get the human's words before it's marked ready or merged.
6. Tagging, the GitHub release and publishing need the human's explicit go-ahead. Report release links and registry versions afterward. Report odd registry dist-tags rather than changing them.
7. Before releasing: on the default branch, CI green, the tag doesn't exist yet, and every version location is correct. Create the GitHub release under your account, with a `v` tag, the changelog entry as the body, marked latest, and never as a draft or prerelease. Let CI publish. You handle registry auth and dist-tags. Releases for several libraries can run in parallel once these checks pass.
8. After the release publishes, find its external contributors: anyone other than the owner or the bot team who filed an issue or PR in it. Check the issues and PRs the changelog entry or the release's PRs link, plus recent related issues. Draft one short, thankful comment in the owner's first person for each issue or PR, saying their work shipped in vX.Y.Z with a link to the release and that they can update to use it, e.g. "Thanks for reporting this! The fix shipped in [vX.Y.Z](<release link>), so updating will pick it up." Until the owner says otherwise, send the drafts for the owner's OK before posting any of them.
