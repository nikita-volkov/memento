---
tags: [claims, format]
settled: 2026-12-08
---

# Tags are written as a flow list in the frontmatter

## Rationale

The `tags` key holds a bracketed, comma-separated list on one line: `tags: [working-system, sessions]`. One line is valid YAML, reads at a glance, and a script written for bash 3.2 can split it without a YAML parser. An empty list is written `[]`.

## Rejected alternatives

- **One tag per line.** Four lines for what is usually one or two tags, and a block list is harder to delimit in a script than a pair of brackets.
- **A bare space-separated string.** It reads the same and is not a list in YAML, so a tool that parses the frontmatter sees one tag.
