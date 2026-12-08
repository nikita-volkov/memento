---
tags: [specs, decisions]
settled: 2026-12-08
---

# An atomic choice becomes a decision only when it binds beyond one spec or outlives it

## Rationale

A spec holds many small choices. Those that matter only inside it stay inside it. A choice is written as a decision of its own only when it binds beyond that one spec or outlives it.

The test keeps the knowledge base about what binds and the spec about what holds together.

## Rejected alternatives

- **Every choice in a spec binding exactly as the spec writes it, none ever promoted.** The spec becomes a second authority beside the claims, and a rule that other work must follow stays buried in a design document, invisible to the listing.
- **Every choice in a spec distilled into claims.** The spec is dissolved, and with it the wholeness that made it worth having.
