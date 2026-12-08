---
tags: [modules, collections]
settled: 2026-12-08
---

# A collection is a node whose children form one family, and its members stay public

## Rationale

A **collection** is a node whose children are modules of one kind, built the same way: the feeds of a venue, the codecs of a format, the venues themselves. It is declared a collection by a decision of its own, and that declaration is also the offer of every member ([a-module-depends-freely-along-its-lineage-and-across-branches-only-sideways-up-or-on-an-offered-unit](a-module-depends-freely-along-its-lineage-and-across-branches-only-sideways-up-or-on-an-offered-unit.md)).

The collection holds what the family shares: the claims that bind all of its members, and code when there is any. A claim about the family as a whole lives there; a claim about one member lives in the member.

It is the family's front door for a reader. A session arriving at a collection reads its index to learn what the family has in common, runs `ls modules/` to see its members, and opens a member only when a question touches it. Another module that depends on the collection takes the shared claims as its contract.

The front door binds knowledge only. A member may also be depended on alone, because every member is a public module of its own, with its own knowledge base, free to be carved or lifted alone. Nothing in code is implied: whether the package of a collection fronts the packages of its members is each project's choice.

## Rejected alternatives

- **Members reachable only through the collection.** It undoes the offer for every family, and a member with its own knowledge base could not be used, carved or lifted alone.
- **The front door binding code as well, a member dependable alone only when just it is used.** It reaches into code shape, which is each project's to decide, and would make every collection's package front its members.
- **No name for the role.** The shape already occurs; without a word each session describes it anew, and the dependency rule reads as broken wherever a family is offered.
- **Calling it an aggregator.** An aggregator re-exports members it hides; a collection neither re-exports nor hides, and one word for both would give it two senses.
- **Calling it a facade.** A facade is a simplified interface in front of what it conceals, or a package that re-exports others; both are the code front door this node does not imply.
