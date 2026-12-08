---
tags: [adoption]
settled: 2026-12-08
---

# Adopting the method is one root decision and a standing authorisation

## Rationale

The method says what must hold. A repository says how it holds there. A repository adopts the method with one root decision, which states that it follows the method and records its local choices — the things the method leaves to the repository:

- **the gate** a branch must pass before it lands: its test suite, unless the repository says otherwise;
- **the delivery** that stays outside the repository: pushing and deploying are separate asks, never implied by a landing;
- **the boundary of research**, where a repository has both raw material and test assets;
- **how the maintainer wants to be worked with in this repository**, when the constitution carries it;
- **any deviation**, each as a decision of its own beside the adoption decision.

The repository keeps no copy of a rule. What the method states is read from the method; the adoption decision lists what is local.

A repository that already holds records brings them under the method as part of adopting. A decision or a skill that restates the method is retired; one that records a circumstance of the repository stays and is listed here, and a reference to a retired claim is repointed to this decision. The claims that stay are brought into the file format by a script, in the same commit: frontmatter with the tags taken from the old tags line, and the settled date taken from the commit that introduced the file — for a fact, from the latest date in its evidence. The script is raw material: it stays in the local `research/` of the repository and is not committed. A claim whose date cannot be derived unambiguously is listed for the maintainer. (Added on 2026-12-08, the day of the decision, when the first adoptions were prepared.)

**The authorisation.** To adopt the method is to authorise its process, standing. A session working in the repository creates its worktree, commits and lands facts, autodecisions and tasks on its own, and carves nodes under the carving rule. Decisions and specs still wait for the agreement of the maintainer. Without the standing authorisation the method is unworkable: a harness asks before every commit by default, and a session that must ask parks what it learned somewhere outside the tree.

## Rejected alternatives

- **The circumstances of one repository written into the method as defaults.** Which build tool, which host, whether continuous integration runs — these belong to the repository that has them, and written into the method they would have to be undone by every repository that has others.
- **A copy of the rules in each repository.** Copies drift: two repositories that hand-copied the same rules came to differ on how a branch lands.
- **A session asks once at its start.** The question repeats in every session, for an answer the repository has already recorded.
- **A session asks before every commit.** Claims would wait outside the tree, in the place the method says must not hold them.
