# Claims

A **claim** is one self-contained file named after its claim. Three folders, three kinds, settled differently:

| folder | kind | settled by | a session may |
|---|---|---|---|
| `facts/` | fact | looking: a command run, a link checked | add or correct it on its own, with evidence |
| `decisions/` | decision | arguing; the maintainer's agreement is the only acceptance | draft it, never accept it |
| `autodecisions/` | autodecision | a session's own argument | add it, change it on a new argument, retract it |

A decision outranks an autodecision and never rests on one. What only the maintainer can observe — their own resources and constraints — is a decision, not a fact.

## The file

    ---
    tags: [archive, rotation]
    settled: 2026-12-08
    ---

    # <The claim, the filename in full prose>

    ## Rationale

    Why it is true, or why it was chosen. Write it for a reader who was not in the session.

    ## Rejected alternatives

    What else was considered and why not. Required on a decision and on an autodecision.

    ## Evidence

    The finding itself: the numbers, the command output, the URL with its date. Required on a fact.

- **Filename.** The claim as a short kebab-case sentence. A claim that does not fit in one short line is probably two claims.
- **`tags`.** A few kebab-case words naming what the claim binds beyond its placement: a sub-area inside the node, or a module it reaches beyond its own node. A tag that wants a bracketed qualification is a sign that the claim lives in the wrong node.
- **`settled`.** The day the claim was settled in its present kind. For a fact, the day its quoted evidence was taken; for a decision, the day the maintainer agreed; for an autodecision, the day the session settled it. It is written once. A fact alone takes the day of the newest evidence it quotes, so its date moves when it is corrected or re-checked.
- **Where.** The smallest node whose subject covers the claim's scope ([tree.md](tree.md)). A claim about several subjects is one fact per subject, linked by whoever needs the comparison.
- **Evidence** is quoted in the file. A path into `research/` is dead on every clone; the raw material may be named in plain text and is never linked.

A decision is settled by arguing: a grilling session puts the choice and its alternatives to the maintainer. Run it with the `grilling` skill.

## Change a claim

- **A change of sense makes a different claim.** Delete the old file and write the new one in one commit, whose message says what changed and why. The replaced position stands among the rejected alternatives of its successor. A decision or a spec changes sense only on the maintainer's word.
- **Everything else is an edit in place.** A correction or a clarification that keeps the claim: date the amendment in the text and leave `settled` alone. A fact correction: put the fresh evidence in the body and set `settled` to the day that evidence was taken. A mechanical move or a rename.
- **An autodecision changes only on a new argument** that answers the alternatives the old version rejected. Without one, two sessions would flip a choice back and forth.
- **Promotion.** When the maintainer accepts an autodecision, move its file to `decisions/` and set `settled` to the day of acceptance. It is the maintainer's act alone.
- **An autodecision that contradicts a decision is a defect of the autodecision.** Change or retract it to conform, and say so.

## Contradictions

A contradiction — two claims against each other, or a claim against the code — is **raised** to the maintainer as a neutral issue: both sides, each with its evidence, the settled dates beside them. A session may suspect; only the maintainer resolves.

`settled` breaks a tie and nothing more. When two versions of one claim meet, in a merge or beside a stale copy:

- **Same kind.** The newer `settled` is the later state of the same claim. Take it for a fact or an autodecision, and name the dropped side in the commit message. For a decision or a spec, recommend the newer and wait.
- **Different kinds.** Rank decides first. A decision outranks an autodecision however recent; a fact is settled by looking again.
- **Different claims contradicting in substance.** Raise it. The date is evidence and not a verdict.
