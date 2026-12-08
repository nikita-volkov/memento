---
tags: [skills]
settled: 2026-12-08
---

# The method projects onto an operating skill and an audit skill

## Rationale

The projection is cut by invocation, into two skills, each a folder of its own under `.agents/skills/` in this repository:

- **`memento`** operates the method. A session loads it to place or write a claim, to open, accept or revise a spec, to cut or close a task, to carve a node, to run its worktree and land, and to bring a repository under the method. Adoption is a file inside it, reached by its own trigger.
- **`memento-audit`** runs the audit. It holds the playbook and the script, and is reached by its own word ([the-skills-are-model-invoked-on-a-following-repository-and-on-their-own-words](the-skills-are-model-invoked-on-a-following-repository-and-on-their-own-words.md)).

The audit has a leading word of its own and a self-contained job: a session asked to audit should not have to load the whole operating manual to reach it. The operating skill is not split further, by layer or by operation, because placing a claim, writing a spec, cutting a task and landing share one context, and a cut by layer would multiply what all of them share into several governed files.

What the two share — the claim format and the tree — is written once, in the reference files of the operating skill, and the audit skill points at them. The bright line belongs to the audit skill alone: it says what the audit may fix, and an operating session has its own boundary in the step that tells it what is its own to write. (Amended on 2026-12-08, the day of the decision, when the skills were reviewed: the bright line was first listed among what is shared.)

## Rejected alternatives

- **One skill, with the audit as a section of it.** Every audit loads the operating manual first, and the word "audit" has no description of its own to fire on.
- **Three skills, with adoption separate as well.** Adoption runs once per repository and needs the whole context of the operating skill to say what a repository must choose; a third always-loaded description buys nothing that a file inside `memento` does not.
- **A skill per layer.** The claim kinds, the specs, the tasks and the process read the same context; splitting them multiplies it.
