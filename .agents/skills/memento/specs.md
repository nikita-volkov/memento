# Specs

A spec is the shape of a whole thing, held together. It is an artifact of a session the maintainer initiated and of the claims accumulated before it and while it is designed; any session may open the draft. Facts and decisions constrain it, tasks realize it, and code and tests project it. Code that contradicts its spec is a bug in the code. A spec that contradicts a claim is a bug in the spec.

## The three states

There is no status field; the state is read from the file.

1. **Open.** `## Open questions` lists items and `settled` is absent. Code does not follow an open spec. Cut tasks from it as it firms up.
2. **Accepted.** The questions are closed and the maintainer has accepted the design after grilling. `settled` is the day of acceptance. Code and tests may now project it.
3. **Revised.** A change of sense retracts the spec and writes its successor in one commit, as with any claim.

A spec never rots silently. One with no open questions left and no movement gets "revise or retire" raised to the maintainer.

## The file

A spec is named for its subject: a short kebab-case noun phrase, unique within its node, with the title the same phrase in prose.

    ---
    tags: [audit]
    settled: 2026-12-08
    ---

    # The audit script

    A preamble: what the design is for, linking the decisions that constrain it.

    ## <A part of the design>

    …

    ## Open questions

    None. <where each question was settled>

`settled` is written on acceptance and is absent while the spec is open. While open, `## Open questions` holds one item per question. On acceptance the section stays and reads "None.", with a line on where each question was settled: the day a reader wonders whether a choice was made or never raised, the answer is in the file.

## A choice inside a spec

A spec holds many small choices. Those that matter only inside it stay inside it. A choice becomes a decision of its own only when it binds beyond that one spec or outlives it.

## Writing one

1. **Write it open**, in the node of its subject, with every unresolved choice as an open question.

   Done when a reader can see the whole design and what is still undecided.

2. **Grill the maintainer** on the open questions, with the `grilling` skill.

   Done when the questions are closed and the maintainer accepts the design.

3. **Accept it:** write `settled`, turn the open questions to "None." with where each was settled, and cut the tasks.

   Done when code may follow it.
