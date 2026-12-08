---
tags: [facts, research]
settled: 2026-12-08
---

# Fact evidence is quoted in the file, not pointed at research

## Rationale

`research/` is local-only material, kept out of git at every depth ([research-stays-local-and-out-of-git](research-stays-local-and-out-of-git.md)). A fact that points at a path inside it carries a link that is dead for the repository. And a fact must read on its own anyway: its evidence is what lets the next session re-check or challenge the claim without hunting for a local directory.

So the evidence section quotes the finding directly — the numbers, the command output, the URL with its fetch date — and may name the research material in plain text, with no link and no relative path, only as a secondary pointer to raw material. The settled date in the frontmatter is the day that evidence was taken ([frontmatter-carries-the-tags-of-a-claim-and-the-date-it-was-settled](frontmatter-carries-the-tags-of-a-claim-and-the-date-it-was-settled.md)).

## Rejected alternatives

- **Path links into `research/`.** They are dead on every clone and rot silently, which is the failure the fact format exists to prevent.
- **Copying raw material into the fact.** The rule is to quote the finding, not to duplicate datasets or scripts; raw material stays in `research/`.
- **A date only on evidence from outside.** A fact about our own measurements decays too.
