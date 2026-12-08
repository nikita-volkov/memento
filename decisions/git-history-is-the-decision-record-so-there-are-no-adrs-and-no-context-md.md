---
tags: [claims, repository]
settled: 2026-12-08
---

# Git history is the decision record, so there are no ADRs and no CONTEXT.md

## Rationale

Decisions are claim files, and the record of how they changed is git: the commit that introduced a claim, the commit that retracted it and wrote its successor, each with a message saying what changed and why. Nothing else is kept.

Architecture-decision records maintained beside the claims would be a second place for the same decision: the record would be split across two systems and need a rule about which is which. A context document maintained by hand beside them would be a second copy of the knowledge base with nothing forcing the two together, so they would drift. If views of either are wanted later, they can be generated from the claims and their history.

The constitution of a repository is neither: it is a pointer of a few lines ([the-method-is-described-by-its-own-decisions-and-projected-onto-skills](the-method-is-described-by-its-own-decisions-and-projected-onto-skills.md)), and whatever is projected from the claims is regenerated rather than patched.

## Rejected alternatives

- **Hand-written ADRs beside the claims.** It duplicates the record.
- **ADRs for decisions and claims for state.** It leaves a reader unsure where a fact goes.
- **Keeping ADRs for architecture and claims only for process.** Two decision formats mean two places to look, and the ADR half keeps the supersession problem: an ADR is a dated event, so a later reader cannot tell a superseded one from a live one without reading the series in order.
- **Generated ADR views from the start.** Premature: no reader has asked for them.
- **A context document kept in step with the claims by hand.** Nothing forces the two together, so they drift.
