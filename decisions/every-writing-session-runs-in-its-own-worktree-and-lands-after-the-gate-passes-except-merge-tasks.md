---
tags: [process, sessions]
settled: 2026-12-08
---

# Every writing session runs in its own worktree and lands after the gate passes — except merge tasks

## Rationale

Two reasons, both about what parallel sessions must not do to each other. First, they must not share one checkout: two sessions writing in the same directory stomp on each other's uncommitted state. Second, unfinished work must stay out of the main line: the main branch is only ever advanced by a completed, landed session, so a broken half-state is visible on a branch and never on the main branch.

The rule covers every session that writes — code, facts, decisions, autodecisions, specs, tasks. Worktrees live under `./.worktrees/` at the repository root, one directory per session named after its branch. A worktree is created as soon as a session knows it will write anything, before its first commit. A session that ends up only reading never creates one.

**Exception.** A session whose task is itself to merge — landing another session's branch, resolving divergence, carrying a staged resolution across — does not split off a worktree. Its work is the landing itself, on the main branch's own checkout; a worktree would add a copy of the branch it is merging, and such a session is the only one touching the main branch at that moment.

**Landing.** On completion the session lands its branch itself, once the repository's gate passes. The gate is whatever the repository's adoption decision names: its test suite unless it says otherwise. No separate approval step is added; acceptance of decisions and specs still follows the rules of the knowledge kinds.

The commit count of the branch alone chooses how it lands:

- A branch carrying exactly one commit lands by rebase: the commit is replayed onto the tip of the main branch, the session resolving any conflict the replay meets, and the main branch fast-forwards to it. The landing is linear, with no merge commit.
- A branch carrying more than one commit lands as a true merge with `--no-ff`.

Merges never squash. If the rebase replayed the commit onto a main branch that had moved, the gate runs again before the landing. The session resolves its own conflicts and completes the landing; the maintainer is brought in only when the conflict is in the sense of a decision or a spec, not in mechanics. The worktree and the branch are deleted right after the merge — git history is the record.

(Amended on 2026-12-25: the step of the skill names its commands. The main branch is checked out in the main checkout, which a worktree cannot also check it out in, so the merge that advances it runs there. Sessions had derived this afresh at every landing, and worktrees outlived theirs.)

## Rejected alternatives

- **Knowledge-only sessions commit straight to the main branch.** The rule is every writing session, with no split between code and knowledge: one rule is simpler, and the overhead of a worktree for a one-commit session is small.
- **A uniform `--no-ff` merge for every branch.** A one-commit branch needs no boundary marker, because its single commit is the session's whole footprint.
- **A rebase that meets conflicts lands as a merge instead.** A conflict is a mechanical hiccup in replaying the same change, not a reason to change the shape of history; the session resolves conflicts either way.
- **The maintainer approves each merge.** The main branch would hang with an open branch until the maintainer returned; a session lands on a green gate, and the acceptance rules for decisions and specs are unchanged.
- **No exception for merge tasks.** The subject of a merge task is the main branch itself; a worktree adds an extra landing and zero isolation.
- **The rule living only in the constitution.** Rules about the working system are claims like any other, and a constitution is kept short.
