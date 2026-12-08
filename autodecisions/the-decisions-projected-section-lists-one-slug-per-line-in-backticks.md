---
tags: [skills, format]
settled: 2026-12-08
---

# The decisions-projected section lists one slug per line, in backticks

## Rationale

The closing section of a produced skill is a list: one slug per line, each in backticks, each line a decision or an autodecision that the files of the skill project. A script reads the kebab tokens of the section, a reader scans it, and a diff shows which citation a commit added or removed.

## Rejected alternatives

- **One line of comma-separated slugs.** A long line that wraps in every editor, where one added citation shows as a changed line of thirty.
- **A citation beside each instruction.** The same slug repeated down the file, and an instruction that rests on several decisions has no single place to say so.
