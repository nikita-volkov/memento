---
tags: [skills, install, release]
settled: 2026-12-29
---

# The skills installer holds a pinned install and moves an unpinned one

## Rationale

A repository records the version of the method it follows, and that record is worth what the installer makes of it: a pin has to hold under the installer's own `check` and `update`, or a repository would drift from the version it wrote down ([the-skills-are-installed-into-a-repository-by-one-command-at-a-pinned-version](../decisions/the-skills-are-installed-into-a-repository-by-one-command-at-a-pinned-version.md)).

## Evidence

2026-12-29, the `skills` installer at 1.13.1, this repository with `master` at `4977f5cee4b175fa28949dc4fb2e528540519b61`. Each run was made in a fresh git repository under a throwaway home directory, the command run in the repository. `<old>` is `74682a9ef38404a1913dd43c2c96e549a319e0f8`, the commit before the versioning work, and the `memento` skill differs between the two.

- `npx skills add -y nikita-volkov/memento@<old>` wrote `skills-lock.json` with, for each skill, `"ref": "<old>"` and `"commit": "<old>"`.
- On that install, `npx skills check --json` answered `"status": "up_to_date"` for both skills, and `npx skills update -y --json` answered the same and left `git status` empty.
- `npx skills add -y nikita-volkov/memento@4977f5cee4b175fa28949dc4fb2e528540519b61` moved the lock's `commit` and left a diff to commit: `SKILL.md`, `adopt.md` and `decisions-projected.md` of `memento` and the lock modified, `release.md` added.
- With `ref` removed from the lock and its `commit` set to `<old>`, `check` answered for `memento` `"status": "outdated"` with a `compareUrl` from `<old>` to `4977f5c`, and `update` answered `"status": "updated"` and moved the lock's entry to `4977f5c`.
