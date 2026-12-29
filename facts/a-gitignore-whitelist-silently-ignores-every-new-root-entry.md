---
tags: [git, audit]
settled: 2026-12-29
---

# A gitignore whitelist silently ignores every new root entry

## Rationale

This repository's `.gitignore` is a whitelist: `/*` ignores the root, and every entry is unignored by name. A new root file or subtree is therefore untracked until the whitelist grows, `git add -A` says nothing about it, and the audit cannot report it either: the script reads only what git tracks, so an ignored file is invisible to a quiet gate.

The first landing of the changelog met exactly this. `CHANGELOG.md` and `.github/workflows/release.yml` were written on 2026-12-29, committed onto a branch by `git add -A`, gated by a quiet `check.sh`, merged and pushed: neither file was in the commit, and CI never ran. The check-ignore output at the time:

    $ git check-ignore -v CHANGELOG.md .github/workflows/release.yml
    .gitignore:5:/*	CHANGELOG.md
    .gitignore:5:/*	.github/workflows/release.yml

## Evidence

`git check-ignore -v` quoted above, taken on 2026-12-29 in this repository; the merge `041dcdb` (13 files) lacks both files, and `gh api repos/nikita-volkov/memento/actions/runs` reports zero workflow runs for the push that carried it. The fix is the whitelist gaining `!/CHANGELOG.md` and `!/.github/` in the same landing.
