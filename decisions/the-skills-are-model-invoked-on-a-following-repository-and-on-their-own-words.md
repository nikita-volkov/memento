---
tags: [skills, invocation]
settled: 2026-12-08
---

# The skills are model-invoked, on a repository that follows the method and on their own words

## Rationale

Both skills are model-invoked: a session must be able to reach them on its own, because a session working alone has only the descriptions to go on, and no other skill could reach a user-invoked one.

**`memento`** fires on two triggers, and only these:

- a repository that follows the method — its constitution says so, or its kind folders exist — when the session is about to write a claim, a spec or a task, to carve a node, or to land its work;
- a request to bring a repository under the method.

**`memento-audit`** fires when the maintainer asks to audit, check or clean the knowledge of a repository, when the tree is suspected stale, or after a large restructure of the knowledge.

Recording a decision in a repository that does not follow the method is not a trigger. Other skills do that work, and firing on it would pull the whole method into a repository that never chose it.

## Rejected alternatives

- **User-invoked skills.** They cost no context, but the maintainer becomes the index that must remember they exist, and no other skill can reach them.
- **Firing on any request to record a decision or a spec.** It invites the method into repositories that have not adopted it, where its folders and rules were never chosen.
