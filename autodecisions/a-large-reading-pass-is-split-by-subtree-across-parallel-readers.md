---
tags: [audit, process]
settled: 2026-12-08
---

# A large reading pass is split by subtree across parallel readers

## Rationale

The contradiction pass reads every claim in its scope ([the-audit-is-invoked-by-the-maintainer-fixes-mechanics-alone-and-reports-the-rest](../decisions/the-audit-is-invoked-by-the-maintainer-fixes-mechanics-alone-and-reports-the-rest.md)). In a repository of several hundred claims the whole-tree scope outgrows any one session, and a pass that samples finds what it happens to open. The pass is then split by subtree — a root, a module, a group of sibling feeds — into lists that one reader can hold, and the lists are read in parallel by sessions the audit starts for it.

A reader returns candidates only, each with both passages quoted and their settled dates. The audit reads both files itself before any candidate is raised or fixed: a reader's finding is a suspicion until then.

The lists are written once from the tracked files and checked to cover every claim exactly once. A claim in no list is a claim nobody read; one in two lists is read twice for no gain.

First done on 2026-12-08, at the adoption of plutus: 400 claims in eight lists of 29 to 93 files, and the 42 tasks in a ninth. Every reader finished within twenty minutes and raised between one and five candidates, all of which held against the files.

(Amended on 2026-12-25 to conform to the decision: the pass took a scope, and it is the scope, not always the whole tree, that is read whole.)

## Rejected alternatives

- **One reader, the whole tree.** The pass outgrows one context. It is then cut short or sampled, and the heart of the audit beats over part of the tree.
- **Grouped by tag across the whole tree.** A tag keeps a subject together, but the files still exceed one context, and a claim that carries no tag for the subject is missed.
- **A reader's finding taken as found.** A reader that sums up a passage it read once will quote a rule whose exception sits two lines below it.
