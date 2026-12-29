---
tags: [release, changelog, ci]
settled: 2026-12-29
---

# The method is versioned semver and released by its changelog

## Rationale

The method carries one version, semver with three components. A **breaking** change is one an adopting repository must conform to: a change of the record format, a rename of a folder a repository holds, a new required file, a change of what a skill tells a session to do. A **minor** change adds rules that ask nothing of an adopter. A **patch** changes wording and fixes.

`CHANGELOG.md` at the root is the release record and the migration guide. Its top `#` heading is `# Upcoming` or `# v<version>`, newest first. Under each, `## Breaking`, `## Non-breaking` and `## Fixes` group the entries - only the non-empty groups, in that order. An entry is one `-` bullet of one sentence. A breaking entry is written for the repository of an adopter: it says what to do there. A change of sense writes its entries in the same commit as the change: the changelog is the commit message rewritten for the users of the method.

A produced skill carries the version in its frontmatter, `version: <version>` bare, and both skills stamp the same number. The stamp is written in the commit that names the release.

A release is cut on the maintainer's word. Its commit renames `# Upcoming` to `# v<next version>`, stamps the skills and moves the version in the readme's install command, lands by the usual rules, and the push is part of the task. Continuous integration on a push to the main branch runs the gate, checks the stamps against the changelog's top heading (or, under `# Upcoming`, against the newest `v` tag), and cuts the release: it tags `v<version>`, carrying the `-rc` suffix when the heading has one - `-rc` alone, never `-rc1`, marks a release candidate - and publishes the GitHub release whose notes are the section's body. A repeated push while the heading still says `-rc` re-publishes the candidate.

An adopting repository records the version it follows: the lock file of the installer holds the version it asked for and the commit it resolved to, and the skills in the repository are those of that version ([the-skills-are-installed-into-a-repository-by-one-command-at-a-pinned-version](the-skills-are-installed-into-a-repository-by-one-command-at-a-pinned-version.md)). It learns a release from its announcement, moves to it by the command of the install with the new version, and migrates by the breaking entries. The audit is not extended: the version is enforced where it is read, in CI. (Changed on 2026-12-29, on the maintainer's word: until then an adopting repository recorded no version and followed what had landed.)

## Rejected alternatives

- **A version per skill.** The skills are projections of the same decisions; a per-skill number would need a rule mapping every decision change to the skills it moves, for a distinction nobody consumes.
- **Calendar versioning.** It orders sections and never warns, and the changelog's job is migration conformance: semver's breaking flag is that signal.
- **Pinning.** An adopting repository that recorded the version it follows would upgrade deliberately; none has asked, and the changelog this decision introduces is what a later move to pinning would need anyway.
- **Entries written at release time from git history.** The commit message already says what changed and why; excavating history re-derives what the session knew when it was fresh.
- **The version checks in the audit.** The audit runs where the maintainer invokes it and reads only tracked files; the stamps are checked on every push, where a forgotten one fails before it ships.
- **First release 1.0.0.** The record format moved the week of the first release and the alignment with spec-driven development is unresolved; `0.1.0` says so, and declaring 1.0.0 later costs nothing.
