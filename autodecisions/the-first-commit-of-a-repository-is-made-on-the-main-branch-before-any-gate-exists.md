---
tags: [process, repository]
settled: 2026-12-08
---

# The first commit of a repository is made on the main branch before any gate exists

## Rationale

The worktree rule presupposes a main branch to branch from, and the gate presupposes a repository to test. The first commit of a repository has neither, so the session that starts a repository writes on the checkout of the main branch and commits without a gate. Every session after it follows the rule.

## Rejected alternatives

- **An empty first commit, then a worktree.** It satisfies the letter of the rule with a commit that holds nothing, and still lands the real first content without a gate.
- **Writing nothing until a gate exists.** The gate is itself content that the repository has to hold first.
