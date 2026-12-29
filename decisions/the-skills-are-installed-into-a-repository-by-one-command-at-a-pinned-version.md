---
tags: [skills, install]
settled: 2026-12-29
---

# The skills are installed into a repository by one command, at a pinned version

## Rationale

A skill lives in this repository, in its own folder under `.agents/skills/`, in the shape the Agent Skills specification names: a folder called as its `name`, holding a `SKILL.md`. A repository takes both skills with one command, the one the popular skills are installed by, run in the repository:

```bash
npx skills add -y nikita-volkov/memento@v<version>
```

It is the `skills` installer. It copies both folders into `.agents/skills/` of that repository and writes `skills-lock.json` there, which records the version asked for and the commit it resolved to. Both are committed with the repository. Nobody clones the repository of the method: the installer takes the folders from GitHub through a clone of its own, which it removes. The `-y` answers its questions: without it, and with no terminal to answer on, it installs nothing. (Measured on 2026-12-29 with the installer at 1.13.1: `npx skills add nikita-volkov/memento -l` answered `Found 2 skills`; the two folders staged as 11 files beside the lock file; a fresh clone of the repository resolved everything that was committed.)

So every clone of a repository holds the same skills: a second workstation and a teammate differ in nothing, and the repository itself says which version it holds. The skills are read from the folder the harness loaded them from: the installed copy in an adopting repository, and `.agents/skills/` here, where they are written. The repository of the method installs nothing.

A repository moves to another version on purpose: the command again, with the new version, and the diff committed. The installer leaves a pinned install alone, and its `update` moves only an install that names no version. The breaking entries of the changelog say what a version asks of the repository ([the-method-is-versioned-semver-and-released-by-its-changelog](the-method-is-versioned-semver-and-released-by-its-changelog.md)). A repository that must differ from a release records the difference as a local decision, which governs there.

## Rejected alternatives

- **A symlink from the skills directory of a harness into a clone of this repository.** This decision's position until 2026-12-29. It needs the clone on every machine that runs the method, and the skills a session loads are then whatever that clone holds: the repository says nothing about the version it was run by, and two machines with the same clone can differ.
- **An install into the home directory of a user.** The skills then belong to the machine and not to the repository: a teammate who clones the repository does not get them, and two machines differ as their installs do.
- **An install that names no version.** The installer's `update` moves it to whatever has landed, released or not, and no entry of the changelog then says what changed for that repository.
- **A plugin marketplace per harness.** Each harness has its own, so the skills would be published and installed once per harness.
