---
tags: [specs]
settled: 2026-12-26
---

# A spec is an artifact of a maintainer-initiated session and of the accumulated claims

## Rationale

A spec is not a source. It is an artifact: the whole that comes out of a session the maintainer initiated, made from the claims accumulated before it and settled while it is designed — the decisions and facts that constrain it, and the choices that matter only inside it ([an-atomic-choice-becomes-a-decision-only-when-it-binds-beyond-one-spec](an-atomic-choice-becomes-a-decision-only-when-it-binds-beyond-one-spec.md)). The claims are the material and the spec the shape given to them, so a spec that contradicts a claim is a bug in the spec ([specs-are-holistic-designs-that-code-and-tests-project](specs-are-holistic-designs-that-code-and-tests-project.md)).

The session is the maintainer's because that is where a spec is grilled and accepted. This describes a spec and forbids nothing: the maintainer settled so on 2026-12-26, the day of the decision. A session may open a spec unasked, and a design task is written as an open spec by whichever session takes it. A draft opened elsewhere is an open spec like any other, and waits for the maintainer's agreement; the artifact is the accepted spec.

## Rejected alternatives

- **A permission: only a session the maintainer initiated opens a spec, and a design needed elsewhere is cut as a task.** Put to the maintainer on 2026-12-26 as the reading that would make the claim bind. Declined: the claim describes the spec and is no rule for sessions.
- **A design task waits for a session the maintainer opened, as a `decide-…` task does.** Declined the same day: whichever session takes the task writes the open spec.
