---
tags: [skills, audit]
settled: 2026-12-25
---

# A produced skill lists the decisions it projects in a file beside its skill

## Rationale

A skill produced from decisions keeps a file named `decisions-projected.md` beside its `SKILL.md`: the slugs of the decisions and autodecisions its files project, one per line ([the-decisions-projected-file-lists-one-slug-per-line-in-backticks](../autodecisions/the-decisions-projected-file-lists-one-slug-per-line-in-backticks.md)). The file is how a skill says that it is a projection. A skill written by hand for the own work of one repository has none and is not examined.

The listing makes both directions of the projection checkable by a script. It reports a listed slug that names no decision, and — once at least one skill in a repository carries the file — a decision or autodecision that no skill lists. A claim that constrains a session and appears in no skill is a rule no session is told. A citation that names nothing is an instruction with nothing behind it.

An installed copy of the method's skills is not a produced skill of the repository that installed it: its list names the decisions of the method, which that repository does not hold. The lock file of the installer names it, and the script of the audit leaves it out, in both directions. (Added on 2026-12-29, when the skills came to be installed into the repository that adopts the method: [the-skills-are-installed-into-a-repository-by-one-command-at-a-pinned-version](the-skills-are-installed-into-a-repository-by-one-command-at-a-pinned-version.md).)

The list is kept out of `SKILL.md`. That file is loaded whole at every use of the skill, in every repository that adopts the method, and the list is read by the script of the audit alone. As a closing section of the operating skill it held 2,782 of the file's 8,481 characters on 2026-12-25: a third of what every writing session loaded, spent in every adopting repository for a check that runs only where a produced skill is in git.

The file carries slugs and not links: a skill is read from wherever it is installed, and a relative link into this repository would be dead there. (Changed on 2026-12-25, on the maintainer's word. This decision first read that every produced skill ends with a section in its `SKILL.md`, headed `## Decisions projected`.)

## Rejected alternatives

- **A closing section in `SKILL.md`.** The position of this decision until 2026-12-25. It is loaded with every use of the skill, and no session reads it: the script of the audit does.
- **A manifest file naming the produced skills.** One more file to keep in step, for what each skill can say about itself. The file beside a skill changes only when that skill does.
- **A command-line flag turning the check on.** It depends on being remembered, and the skill that forgets to declare itself is the one the check is for.
- **Links to the decision files.** They resolve only inside this repository, and a skill is read outside it.
