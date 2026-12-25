---
tags: [audit, tasks]
settled: 2026-12-08
---

# The audit deletes a task only on proof of completion, and lists what is old

## Rationale

A task is deleted when its completion is provable: a closing commit, an accepted spec, merged code, a claim that records it. A task that looks done without such proof stays, and goes to the report as grey zone with a note of the proof that would settle it.

Age is listed and never acted on. The backlog may hold parked work for as long as the maintainer likes, so the audit only makes age visible:

- a task no commit has touched for three months;
- a fact whose settled date is a year old or earlier;
- a spec still open and untouched for three months.

The maintainer sees the list and decides. The audit then re-checks at most ten of the old facts against the world. (The age of a fact was three months until 2026-12-25, when the maintainer set it at a year. Ten facts are re-checked in a run, and at three months the 110 facts of an adopting repository would all have been on the list within ninety days of its adoption: eleven runs to clear once, and a run every eight days to keep it clear, in a method whose audit is never scheduled.)

## Rejected alternatives

- **Deleting a task that looks done.** Looks-done is the judgement of a session; the listing would lose work on a guess.
- **No age rule.** A backlog and a fact base grow old in silence, and a session cannot tell a parked task from a forgotten one.
- **An age field on tasks.** Git already records the last commit that touched a file.
- **Three months for a fact.** The first figure. It asks for a run every eight days to keep a hundred facts clear, and a fact that changes within the year is re-checked where it is signalled: a dead URL, a fact touched by current work ([the-audit-is-invoked-by-the-maintainer-fixes-mechanics-alone-and-reports-the-rest](the-audit-is-invoked-by-the-maintainer-fixes-mechanics-alone-and-reports-the-rest.md)).
