---
tags: [skills, format]
settled: 2026-12-08
---

# The decisions-projected file lists one slug per line, in backticks

## Rationale

The decisions a produced skill projects are listed in a file of its own beside its `SKILL.md`, named `decisions-projected.md` ([a-produced-skill-lists-the-decisions-it-projects-in-a-file-beside-its-skill](../decisions/a-produced-skill-lists-the-decisions-it-projects-in-a-file-beside-its-skill.md)). The file is a bare list: one slug per line, each in backticks, each line a decision or an autodecision that the files of the skill project. A script reads the kebab tokens of the file, a reader scans it, and a diff shows which citation a commit added or removed.

Amended on 2026-12-25 to conform to that decision: the file is named, and the list is bare because the script reads every kebab token as a citation. This autodecision first read of a section closing `SKILL.md` and was named after it.

## Rejected alternatives

- **One line of comma-separated slugs.** A long line that wraps in every editor, where one added citation shows as a changed line of thirty.
- **A citation beside each instruction.** The same slug repeated down the file, and an instruction that rests on several decisions has no single place to say so.
- **A heading or a note in the file.** Its words are read as slugs, and the check reports citations that name nothing.
