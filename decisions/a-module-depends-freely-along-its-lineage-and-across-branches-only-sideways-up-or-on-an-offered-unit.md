---
tags: [modules]
settled: 2026-12-08
---

# A module depends freely along its lineage, and across branches only sideways or up, or on a unit a branch offers

## Rationale

A module depends on another when its claims, specs or code build on the other's: they link its claims, use its code.

**Along a lineage, dependencies are free in both directions.** A module may link its ancestors and its descendants at any depth. A parent is the natural consumer of what its children found: a claim about several subjects decomposes into per-subject facts in the children, and the parent links them ([a-multi-subject-claim-decomposes-into-per-subject-facts](a-multi-subject-claim-decomposes-into-per-subject-facts.md)). Code that wires several modules into one program lives at their common ancestor and uses them from there. A parent's links into a subtree do not travel with the subtree when it is lifted out, so they cost its self-containment nothing.

**Across branches, a module depends only on a sibling, on a sibling of one of its ancestors, or on a unit a branch has offered.** Anything else inside another branch is that branch's internal structure, free to change without notice. Seen from another branch, a module is its whole subtree, except what it chooses to show.

**A branch offers a unit by a decision of its own.** A node may declare that one or more of the modules nested inside it are units for others to depend on: a family of packages that outside programs use whole, a tool other modules invoke. Until a branch says so, its nested modules are its internals. A dependent relies on an offered unit through the unit's own knowledge base, which is the contract of what the dependent uses; the unit's place inside its branch is not part of that contract.

**Across branches, dependencies run one way.** When A depends on B, B and its subtree do not depend on A and its subtree, directly or through other modules. Two branches depending on each other are one subject split across two folders.

Depending is not binding. A claim still binds its own subtree and never its siblings. A module that depends on another takes that other's claims as the contract of what it uses, not as rules for its own design.

So a claim about a shared thing stays in the node of that thing, even when two siblings build on it: the shared thing becomes a module of its own, and each user depends on it. A reusable library meets a stricter test: its knowledge base reads with nothing beyond the modules it depends on, so it leans neither on domain ancestors nor on its consumers.

## Rejected alternatives

- **Only sideways or up, never down.** A parent could not link the facts its decisions rest on, and wiring code would have no node to live in.
- **Down to direct children only, grandchildren being a child's internals.** The parent would restate a grandchild's facts through the child instead of linking them.
- **No dependencies between siblings, with everything two siblings share lifted to their common ancestor.** A library's own design would leave the library and settle in a node whose subject is something else, often the root.
- **Dependencies on any module, nested ones in other branches included.** A module would hang on another's internal layout, and reshaping the inside of one module would break its neighbours.
- **The rule with no way to offer a nested unit.** The largest consumer of a family of nested packages is forbidden to name them, and the family's branch has no way to say they are for use.
- **An application may depend on anything, the rule binding the rest.** It introduces a kind of module the tree does not record, and still forbids a library a unit an application may use.
- **Cycles across branches allowed.** Neither branch of a cycle can be read, tested or lifted out without the other.
