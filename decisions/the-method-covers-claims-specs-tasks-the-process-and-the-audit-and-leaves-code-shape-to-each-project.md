---
tags: [repository]
settled: 2026-12-08
---

# The method covers claims, specs, tasks, process and audit, and leaves code shape to each project

## Rationale

The method is one system of five parts. Claims — facts, decisions and autodecisions — constrain specs; tasks realize specs as a graph; code and tests project the accepted spec. The process says who may write, work and land. The audit is what keeps the tree true as it changes. A part cannot be taken without the others: "only the maintainer accepts a decision" holds only because the process says who lands, and a task means nothing without the spec it realizes.

Four things stay out, and each has another home:

- **Code shape.** The doctrines of how a library is built in one language — a domain module as one interface of types and traits, a library reaching the world through traits, implementors hidden behind an aggregator — are language-specific. They are the coding standards of the maintainer and the decisions of each project. The tree keeps only its own rules: what a node holds, where a claim lives, what a module may depend on.
- **Workspace wiring.** That a repository is one build workspace, and that the packages of its nodes are its members, is tooling: a decision of each project.
- **The rendering of the task graph.** A consumer of the graph, served by a tool of its own.
- **Incident handling.** Observing before theorising, and reading a live system through its panel, is operations practice. A repository records it as its own decision.

## Rejected alternatives

- **The tree and code shape together.** Sound doctrine, but language-specific: carried into these records it would end their freedom from the vocabulary of any one project.
- **All of it, workspace wiring included.** The wiring is a decision of each project and not of the method.
- **The rendering of the task graph as a part of the method.** It depends on a tool outside these repositories, and it reads the graph without adding to it.
- **The incident rule as a part of the method.** It is operations practice. Where a fix task is found, its findings live in the task by the task rules already.
