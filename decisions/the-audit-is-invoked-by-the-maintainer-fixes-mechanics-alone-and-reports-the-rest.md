---
tags: [audit]
settled: 2026-12-08
---

# The audit is invoked by the maintainer, fixes mechanics alone and reports the rest

## Rationale

The tree drifts. Links rot, a finished task survives its commit, claims contradict each other and the code, and a fact ages past its evidence. Every session sees only its own work, so the method has one pass that looks past the work of one session: the audit. It is invoked by the maintainer and never scheduled, and it leaves no report file behind. An empty report is a legitimate outcome; the audit invents no drift to fill the page.

The audit runs in two modes, and the maintainer's word chooses:

- **A check** is the mechanics pass alone. It reads nothing, and costs no tokens beyond its findings: the script, and the fixes of pure mechanics. A tree suspected stale deserves a check first, and an audit when the check or the maintainer gives a reason.
- **An audit** is all three passes:

  1. **Mechanics, by script.** The script beside the audit skill checks what a rule made mechanical: required sections, frontmatter, filenames, links, duplicates, the task graph, citation, age. A quiet script is a clean tree.
  2. **State, by reading and git.** Spec state lives in prose and the git record, with no status field. An autodecision the maintainer has de facto accepted is a promotion candidate: it is proposed, and the maintainer promotes. The constitution, the skills and the decisions are read together for saying different things, and drift there is the most expensive finding. (The last sentence was added on 2026-12-08, the day of the decision, when the audit skill was written.)
  3. **Contradictions, by reading.** The heart of an audit, and its scope is said in the report. By default the scope is what git shows changed since the previous audit — the landing of the last one — with the neighbours of each changed claim: every claim sharing a tag with it, and the claims of its node. At an adoption, after a large restructure, when the maintainer asks, and when no previous audit is found in git, the scope is the whole tree. Claims in scope are grouped by subject and read for claim against claim, claim against code, and fact against the world — the last only where signalled, at most ten deep re-checks in a run. A contradiction is raised to the maintainer as a neutral issue, both sides with its evidence. The audit may suspect; only the maintainer resolves.

(The modes were told apart and the third pass scoped on 2026-12-25, on the maintainer's word. The pass first read "The heart of the pass, on every run", and every claim was read on every run. Every yield recorded until then came from the two adoptions of 2026-12-08, trees read whole for the first time; eight parallel readers had read 400 claims, and the claims that change between two audits are few.)

**The bright line.** The audit fixes alone: pure mechanics; a fact that takes fresh evidence; and the deletion of a task whose completion is provable. Fresh evidence is what the repository or the public world gives an anonymous request — a command, a file, a page. A re-check that would reach further, into a live system or a signed-in service, waits for the maintainer's word: an adoption authorises work in the repository, and a live system is not in it. The maintainer's alone: the sense of a decision, the acceptance or closure of a spec, the promotion of an autodecision, the resolution of a contradiction. What looks fixable but lacks proof is grey zone: it is reported with the proof that would settle it. (The second item was widened on 2026-12-08, the day of the decision, when the maintainer settled that a re-check which confirms also moves the date of a fact: it first read "a fact correction that carries fresh evidence". On 2026-12-25 the maintainer bounded the same item: unbounded, it let the audit take evidence from a live system on its own.)

## Rejected alternatives

- **No audit.** "Raised, never silently resolved" has no one looking, and contradictions are found by accident.
- **Mechanics only, with no reading pass at all.** A script cannot see a contradiction, an autodecision accepted but not promoted, or a skill that stopped saying what its decisions say.
- **The whole tree read on every run.** The position of this decision until 2026-12-25. It cost eight parallel readers for 400 claims, so an audit nobody could afford to run often ran rarely, and the claims that change between two audits are few.
- **The whole tree by default, the changed claims on request.** The expensive scope would have been the one nobody has to ask for.
- **Evidence from anywhere, on the audit's own authority.** A live system is not what an adoption authorises; the maintainer says when it is asked.
- **A scheduled audit.** A run nobody asked for produces reports nobody asked for.
- **An audit that also resolves.** It would decide the sense of decisions, which is the maintainer's alone.
- **A report file left behind.** It is a document no rule governs, and it rots from the moment it is written.
