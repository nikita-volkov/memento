---
tags: [adoption]
settled: 2026-12-29
---

# Adopting the method is an install, a constitution pointer and a standing authorisation

## Rationale

A repository adopts the method with three acts, and keeps no record of adoption beyond them:

- **The install.** The skills are installed into the repository by one command, at a pinned version, and committed with it ([the-skills-are-installed-into-a-repository-by-one-command-at-a-pinned-version](the-skills-are-installed-into-a-repository-by-one-command-at-a-pinned-version.md)).
- **The pointer.** The constitution (`AGENTS.md`, or `CLAUDE.md`) says that the repository follows the method and where its skills are, and it holds the local choices - the things the method leaves to the repository:
  - **the gate** a branch must pass before it lands: its test suite, unless the repository says otherwise;
  - **the delivery** that stays outside the repository: pushing and deploying are separate asks, never implied by a landing;
  - **the boundary of research**, where a repository has both raw material and test assets;
  - **how the maintainer wants to be worked with in this repository**;
  - **any deviation**, each as a decision of its own in `decisions/`.
- **The conversion session.** The records the repository already holds are brought under the method: hand-copied rules retired, existing claims converted into the file format, the audit run, the work landed.

The method states what must hold. The constitution states how it holds here. The harness loads the constitution into every session, so what is local is found without a lookup: this is why the local choices live there and not in a decision of their own.

**The authorisation.** To adopt the method is to authorise its process, standing. A session working in the repository creates its worktree, commits and lands facts, autodecisions and tasks on its own, and carves nodes under the carving rule. Decisions and specs still wait for the agreement of the maintainer. Without the standing authorisation the method is unworkable: a harness asks before every commit by default, and a session that must ask parks what it learned somewhere outside the tree.

**The conversion of records.** A repository that already holds records brings them under the method as part of adopting. A decision or a skill that restates the method is retired; one that records a circumstance of the repository stays, and a reference to a retired claim is repointed to the claim or the constitution that covers its subject now. The claims that stay are brought into the file format by a script, in the same commit: frontmatter with the tags taken from the old tags line, and the settled date taken from the commit that introduced the file - for a fact, from the latest date in its evidence. The script is raw material: it stays in the local `research/` of the repository and is not committed. A claim whose date cannot be derived unambiguously is listed for the maintainer.

## Rejected alternatives

- **A root decision recording the adoption.** This decision's position until 2026-12-29, named `this-repository-follows-the-memento-method.md`. The constitution already holds the local choices, and the harness loads it into every session: a file a session must know to look for is found less reliably than one that is always in context, and it duplicated what the pointer says.
- **A symlinked install.** This decision's position until 2026-12-29: the skills were symlinked from the skills directory of the harness into the repository of the method. They travel with the repository now, so every clone holds the same ones.
- **A fixed name for the adoption record.** The autodecision of 2026-12-08 set `this-repository-follows-the-memento-method.md` so arriving sessions would find what is local. With the local choices in the constitution, the lookup it served is gone.
- **The circumstances of one repository written into the method as defaults.** Which build tool, which host, whether continuous integration runs - these belong to the repository that has them, and written into the method they would have to be undone by every repository that has others.
- **A hand copy of the rules in each repository.** Copies drift: two repositories that hand-copied the same rules came to differ on how a branch lands. The skills are not copied by hand: the installer writes them at a pinned version, and a difference between two repositories is then a version each one chose.
- **A session asks once at its start.** The question repeats in every session, for an answer the repository has already recorded.
- **A session asks before every commit.** Claims would wait outside the tree, in the place the method says must not hold them.
