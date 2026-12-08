---
tags: [audit]
settled: 2026-12-08
---

# The audit is invoked by the maintainer, fixes mechanics alone and reports the rest

## Rationale

The tree drifts. Links rot, a finished task survives its commit, claims contradict each other and the code, and a fact ages past its evidence. Every session sees only its own work, so the method has one pass that looks at the whole tree: the audit. It is invoked by the maintainer and never scheduled, and it leaves no report file behind. An empty report is a legitimate outcome; the audit invents no drift to fill the page.

The audit has three passes:

1. **Mechanics, by script.** The script beside the audit skill checks what a rule made mechanical: required sections, frontmatter, filenames, links, duplicates, the task graph, citation, age. A quiet script is a clean tree.
2. **State, by reading and git.** Spec state lives in prose and the git record, with no status field. An autodecision the maintainer has de facto accepted is a promotion candidate: it is proposed, and the maintainer promotes. The constitution, the skills and the decisions are read together for saying different things, and drift there is the most expensive finding. (The last sentence was added on 2026-12-08, the day of the decision, when the audit skill was written.)
3. **Contradictions, by reading.** The heart of the pass, on every run. Claims are grouped by subject and read for claim against claim, claim against code, and fact against the world — the last only where signalled, at most ten deep re-checks in a run. A contradiction is raised to the maintainer as a neutral issue, both sides with their evidence. The audit may suspect; only the maintainer resolves.

**The bright line.** The audit fixes alone: pure mechanics, a fact that takes fresh evidence, and the deletion of a task whose completion is provable. The maintainer's alone: the sense of a decision, the acceptance or closure of a spec, the promotion of an autodecision, the resolution of a contradiction. What looks fixable but lacks proof is grey zone: it is reported with the proof that would settle it. (The second item was widened on 2026-12-08, the day of the decision, when the maintainer settled that a re-check which confirms also moves the date of a fact: it first read "a fact correction that carries fresh evidence".)

The report is grouped by disposition: **fixed**, each with its commit; **for the maintainer**; and **work**, meaning real future work, for which alone a task is cut.

## Rejected alternatives

- **No audit.** "Raised, never silently resolved" has no one looking, and contradictions are found by accident.
- **Mechanics only.** A script cannot see a contradiction, an autodecision accepted but not promoted, or a skill that stopped saying what its decisions say.
- **A scheduled audit.** A run nobody asked for produces reports nobody asked for.
- **An audit that also resolves.** It would decide the sense of decisions, which is the maintainer's alone.
- **A report file left behind.** It is a document no rule governs, and it rots from the moment it is written.
