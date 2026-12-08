---
tags: [claims]
settled: 2026-12-08
---

# Accepted knowledge splits into facts, decisions and autodecisions

## Rationale

Facts, decisions and autodecisions together are the **accepted knowledge** — the knowledge base. It is binding: to deviate from a claim in it, the claim is changed and the change committed. The three kinds have different settling procedures and different permissions, so each has its own folder in every node.

- A **fact** is settled by looking: a command is run, a link is checked. Any session may add or correct one on its own, attaching evidence. A fact is challenged by looking again.
- A **decision** is a choice the maintainer made. It is settled by arguing: a grilling session puts the choice and its alternatives to the maintainer, and the maintainer's agreement is the only acceptance. Rejected alternatives are required. A decision is challenged by retracting it and proposing a new one.
- An **autodecision** is a choice a session made without the maintainer. It is settled by arguing like a decision and requires rejected alternatives, but any session may add, change or retract it, as with a fact. It binds until changed.

Choices are split by who made them because many are derived by sessions with no human taking part. Recorded as decisions, they mislabel themselves: the maintainer's authorship stops meaning anything, a later session cannot tell which choices it may revise, and the choices the maintainer really made are as exposed to silent drift as the rest.

The kinds relate by these rules:

- A decision outranks an autodecision. An autodecision that contradicts a decision is a defect of the autodecision.
- A decision never rests on an autodecision. When a decision would, the autodecision is promoted with it, or the decision is reworded so that it no longer rests on it.
- Changing an autodecision takes a new argument: the change records what is new and answers the alternatives the old version rejected. Without that, two sessions would flip one choice back and forth.
- Promotion: when the maintainer accepts an autodecision, its file moves to `decisions/` — the maintainer's act alone. Demotion of a decision is a retraction, which only the maintainer makes.

Facts stay one kind. A fact is settled by evidence, not by authority: a session's second look is as good as the maintainer's. Things only the maintainer can observe — the maintainer's own resources and constraints — are givens the maintainer sets, so they live in `decisions/`.

The method assumes one maintainer working with sessions. There is no committee and no pull-request flow; a session lands its own work once the gate passes ([every-writing-session-runs-in-its-own-worktree-and-lands-after-the-gate-passes-except-merge-tasks](every-writing-session-runs-in-its-own-worktree-and-lands-after-the-gate-passes-except-merge-tasks.md)).

## Rejected alternatives

- **One folder with an accepted-by field.** A field gates nothing, while a folder can be listed, read in order and gated by tool permissions.
- **Splitting facts by who observed them.** Evidence settles a fact, so the maintainer's approval would only add friction to what a session can check again.
- **Leaving session-made choices under the maintainer's name.** The authorship lies, and the maintainer's own choices lose their protection.
- **Session-made choices as non-binding proposals.** Every session would reopen them; being binding until changed is what makes them useful.
- **Other names for the third folder.** `defaults/` collides with configuration defaults; `conventions/` sounds more settled than a kind meant to move; `assumptions/` reads as claims about the world, which are facts; `drafts/` and `proposals/` read as not yet in force; `presumptions/` is a rare word.
- **Splitting facts further by epistemic type, measurements apart from observations.** No procedure reads the difference.
