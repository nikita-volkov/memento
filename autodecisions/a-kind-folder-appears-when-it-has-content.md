---
tags: [modules, format]
settled: 2026-12-08
---

# A kind folder appears when it has content

## Rationale

The kind folders of a node — `facts/`, `decisions/`, `autodecisions/`, `specs/`, `tasks/`, `research/` — are created when the first file arrives in them, not in advance. A folder that does not exist is an empty one: the listing shows nothing, the audit treats it as empty, and nothing has to be kept to hold a place.

## Rejected alternatives

- **Every kind folder created empty and kept by a placeholder file.** Git does not track an empty directory, so each empty folder needs a file that means nothing, and every listing shows six folders for a node that holds one claim.
