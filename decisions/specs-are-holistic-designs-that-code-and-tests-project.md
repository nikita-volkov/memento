---
tags: [specs]
settled: 2026-12-08
---

# Specs are holistic designs that code and tests project

## Rationale

A spec is the shape of a whole thing, held together. Its value is exactly the whole, which is why it does not decompose into atomic claims. The layers project one another: facts constrain decisions, decisions and facts constrain specs, tasks realize specs as a graph, and code and tests project the accepted spec. Code that contradicts its spec is a bug in the code; a spec that contradicts a claim is a bug in the spec.

A spec passes through three states and carries no status field:

1. **Open.** The spec is born in the node's `specs/` with open questions. Code does not follow an open spec. Tasks are cut from it as it firms up, their `Depends:` lines forming the graph of realization.
2. **Accepted.** The open questions are closed and the maintainer has accepted the design after grilling. Code and tests may now project it.
3. **Revised.** A change of sense retracts the spec and writes its successor in one commit, as with any claim ([a-change-of-sense-retracts-the-old-claim-and-writes-the-new-one-in-one-commit](a-change-of-sense-retracts-the-old-claim-and-writes-the-new-one-in-one-commit.md)).

A spec never rots silently. A session that finds a spec with no open questions left and no movement raises "revise or retire" to the maintainer.

## Rejected alternatives

- **Mortal specs, distilled into claims and deleted on closure.** It destroys the wholeness that made the spec worth having; the code would stop reading as one design.
- **The spec as an eternal contract beside the claims, a second authority.** The claims are the binding atomic layer and the spec the holistic layer: authority is layered, not parallel.
- **Open designs living in `tasks/`.** A task is an imperative granule, not a design; a design task produces a spec, it is not one.
