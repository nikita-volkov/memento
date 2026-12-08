---
tags: [claims, modules]
settled: 2026-12-08
---

# A claim lives in the smallest node that covers its scope

## Rationale

Placement walks down the tree. The claim lives in the smallest node whose subject covers its scope; when no child covers it, one level up. The root is the top such node, not a special case, so the repository is a tree all the way down.

Applicability inherits downwards: a claim binds its whole subtree and never its siblings. Reading stays lazy: the ancestors are read by index — `ls facts decisions autodecisions` — and a file is opened only when a question touches it.

## Rejected alternatives

- **Distribution by consumer.** The same fact about one subject, filed under each of its consumers, duplicates the world; a fact has one subject and one home.
- **A subfolder for every distinction a scope could express.** A subfolder pays off only where claims correlate by subject; tags remain the fine grid inside one folder ([frontmatter-carries-the-tags-of-a-claim-and-the-date-it-was-settled](frontmatter-carries-the-tags-of-a-claim-and-the-date-it-was-settled.md)).
