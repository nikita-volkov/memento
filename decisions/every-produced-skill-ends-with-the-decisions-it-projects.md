---
tags: [skills, audit]
settled: 2026-12-08
---

# Every produced skill ends with the decisions it projects

## Rationale

A skill produced from decisions ends with a section in its `SKILL.md`, headed `## Decisions projected`, listing the slugs of the decisions and autodecisions its files project. The section is how a skill says that it is a projection. A skill written by hand for the own work of one repository has none and is not examined.

The listing makes both directions of the projection checkable by a script. It reports a listed slug that names no decision, and — once at least one skill in a repository carries the section — a decision or autodecision that no skill lists. A claim that constrains a session and appears in no skill is a rule no session is told. A citation that names nothing is an instruction with nothing behind it.

The section carries slugs and not links: a skill is read from wherever it is installed, and a relative link into this repository would be dead there.

## Rejected alternatives

- **A manifest file naming the produced skills.** One more file to keep in step, for what a skill can say about itself.
- **A command-line flag turning the check on.** It depends on being remembered, and the skill that forgets to declare itself is the one the check is for.
- **Links to the decision files.** They resolve only inside this repository, and a skill is read outside it.
