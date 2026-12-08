---
tags: [modules]
settled: 2026-12-08
---

# A node is carved when the claims of one subject crowd the listing

## Rationale

A repository starts as one node, its root, with the knowledge folders beside whatever else lives there. That is already the whole tree: the root is a node like any other, and nothing more is required.

A child node is carved when the claims of one subject stop reading at a glance in their parent's listing — when `ls decisions` needs skimming to find a subject, or one tag dominates the folder. The subject then gets a folder of its own under `modules/`, and its claims move into it. Crowding is judged by the session at hand, not by a number: the audit can report a tag that dominates a listing, which is the same signal without a threshold to argue about.

A thing two modules both build on is not lifted to their common ancestor. It becomes a module of its own, and both depend on it.

Carving follows the placement rule, so it is a move of files: a session may carve a node on its own and records why as an autodecision. The maintainer carves by decision when the shape of the tree is itself a design choice, such as a vocabulary the modules are named by.

## Rejected alternatives

- **A fixed number of claims as the trigger.** Checkable, but the number would be argued more than the crowding it stands in for.
- **Nodes that mirror the packages of the code.** It binds the knowledge tree to a layout chosen for builds, and leaves a repository without packages with no way to carve at all.
- **Carving only by the maintainer.** A carve under the rule is a move of files; waiting for a word would park a crowded listing until one comes.
- **A hierarchy by default.** A repository with one subject pays for a tree it does not need.
