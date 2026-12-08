---
tags: [claims, contradictions]
settled: 2026-12-08
---

# The settled date breaks ties and does not settle contradictions

## Rationale

The settled date is evidence of which of two claims came later. That makes it a tie-breaker, and only a tie-breaker. Three cases keep it in that place.

**Two versions of one claim, of one kind.** Two sessions edited the same claim on different branches, or one copy of a claim has grown stale beside a fresher one. The newer version is the later state of the same thing, so it is taken. For a fact or an autodecision a session takes it on its own, and the commit message names the side it dropped. For a decision or a spec the session recommends the newer to the maintainer and waits, because acceptance there is the maintainer's ([accepted-knowledge-splits-into-facts-decisions-and-autodecisions](accepted-knowledge-splits-into-facts-decisions-and-autodecisions.md)).

**Two claims of different kinds.** Rank decides before any date. A decision outranks an autodecision however recent. A fact is settled by looking again, not by being newer.

**Two claims that contradict each other in substance.** They are raised to the maintainer, both sides with their evidence and their dates beside them ([contradictions-are-raised-as-neutral-issues-and-never-silently-resolved-by-a-session](contradictions-are-raised-as-neutral-issues-and-never-silently-resolved-by-a-session.md)). The date is shown as evidence and not given as a verdict.

## Rejected alternatives

- **The newer claim wins wherever two disagree.** A fresh autodecision would overwrite a decision the maintainer made months before, and a contradiction would be settled that the method requires to be raised.
- **The date decides nothing.** Parallel sessions are common, and a merge conflict in a claim file would be settled by guesswork where one version is plainly the later state of the same claim.
