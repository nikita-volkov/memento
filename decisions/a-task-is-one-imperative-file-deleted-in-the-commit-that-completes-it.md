---
tags: [tasks]
settled: 2026-12-08
---

# A task is one imperative file, deleted in the commit that completes it

## Rationale

Current work lives in `tasks/`, one file per task. Tasks are not knowledge: they are not binding and need no review, so they are not blocked on the acceptance of any claim — a session commits them in its own worktree.

- **The filename is the task**, an imperative kebab-case sentence such as `launch-the-minimal-scraper.md`. A task needs no title.
- **The body says what done looks like** and links the knowledge the task depends on or would produce. It is kept short.
- **`Depends:`** names the tasks that must close first. It holds bare slugs, separated by spaces or commas, and together the lines form the directed graph of realization across nodes: a slug names a task anywhere in the tree, and a slug whose task was deleted is a closed prerequisite, not an error.
- **A task with no dependencies carries no `Depends:` line** and roots its own graph.
- **When a task is done, its file is deleted in the same commit that completes it.** Git history is the record; finished tasks are not kept.

A new claim discovered while working is not a task: it is proposed as accepted knowledge. A design task produces a spec; it is not one. A choice that waits on the maintainer is a task named `decide-…`, holding what the decision needs.

## Rejected alternatives

- **A single living plan document.** It reads well to a human already in context, and is exactly the artifact an isolated session cannot use.
- **A `done/` archive, or a status column that reaches done and stays.** Both preserve an artifact whose only remaining function is to be skipped.
- **A dash, or prose, on the `Depends:` line to say there are no dependencies.** It is neither a slug nor an absent line, so a script cannot tell a rooted graph from a broken one.
- **A status field, or a required title, on every task.** The filename is the task, and the presence of the file is its whole state.
- **Tasks gated on the acceptance of claims.** Tasks bind nothing, so there is nothing to wait for; a backlog would stall behind a word.
