---
tags: [specs, format]
settled: 2026-12-08
---

# A spec is named for its subject, and an accepted spec keeps its open questions

## Rationale

A spec file is named for its subject: a short kebab-case noun phrase, unique within its node, with the title as the same phrase in prose. The frontmatter carries its tags. `settled` is written on acceptance, the day the maintainer agreed, and is absent while the spec is open.

After the title, a spec has three parts:

- **A preamble** saying what the design is for and linking the decisions that constrain it.
- **Sections for the parts of the design**, as many as the design has.
- **`## Open questions`** — a list while the design is open. On acceptance the section stays and reads "None.", with a line on where each question was settled.

The section is kept after acceptance on purpose: the day a reader wonders whether a choice was made or merely never raised, the answer is in the file.

## Rejected alternatives

- **An accepted spec drops its open questions.** It erases the evidence that the questions were raised and settled, and leaves a later reader unable to tell a settled design from one that never asked.
- **A status field for open or accepted.** A field asserts a state that rots; the presence of `settled` and the text of the section already say it.
- **No written shape for a spec.** Each project settles it, and the audit has nothing to check.
