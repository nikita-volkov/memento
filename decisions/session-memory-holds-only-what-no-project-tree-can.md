---
tags: [sessions, memory]
settled: 2026-12-08
---

# Session memory holds only what no project tree can

## Rationale

A session has a memory of its own — the one its harness keeps between sessions — and it is the wrong place for nearly everything a session learns. What the tree can hold goes to the tree:

- what was found to be true is a **fact**;
- what was chosen is a **decision** or an **autodecision**;
- work that remains is a **task**, and a choice that waits on the maintainer is a `decide-…` task holding what the decision needs.

A session that learned nothing new writes nothing. The step is not a quota, and no claim is written to fill it. (Added on 2026-12-25, on the maintainer's word: the step had no empty outcome, every claim asks for its rationale and its rejected alternatives, and a step that must produce invites claims written to fill it.)

Session memory holds only what no project tree can: how the maintainer wants to be worked with across repositories, and facts about the environment, such as where a tool lives or which route reaches a host. How the maintainer wants to be worked with in one repository belongs to that repository's constitution.

A landing, a push and a deployment are recorded by git and by the delivery tooling. They are never written to memory: "landed, not pushed, awaits a word" is either a task or nothing. A handoff is thrown away once the next session has used it; anything in one worth keeping is a candidate claim. A session leaves no record of itself — no transcript, no summary, no log of what it did.

The reason is that the tree is the one store every tool reads. A harness memory is seen by that harness alone, and its index is loaded at the start of every session, so it fails the sessions that cannot see it and taxes the ones that can. A store with no acceptance and no pruning fills with status: in the repository this rule was lifted from, six of every seven memory entries had a home in the tree, and four of every five status entries were more than two weeks old.

## Rejected alternatives

- **A second memory layer with its own format and lifecycle.** Format, graduation into claims and pruning are machinery for a layer that the method itself says must not carry project state.
- **Persisted handoffs and session records.** They accumulate stale session state with no acceptance gate, and a recording obligation that cannot always be met is a chore standing in front of every session.
- **Status in memory.** It is neither knowledge nor work, and nothing prunes it.
- **No rule at all.** The layer grows by default; the repository this was lifted from reached over two hundred entries without one.
- **A claim at the end of every session.** The position of this decision until 2026-12-25: a step that must produce invites claims written to fill it, and the tree reads worse for each.
