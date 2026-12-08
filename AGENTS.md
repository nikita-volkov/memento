# Memento

This repository is run by the method it describes. Its rules are the claims in `decisions/` and `autodecisions/`; its skills under `.agents/skills/` are their projection. `memento` operates the method and `memento-audit` audits a tree by it.

Load `memento` before writing a claim, a spec or a task, before carving a node, and before landing.

Local choices:

- The records, the skills and the commit messages are in English.
- The repository has no test suite. Its gate is a quiet run of `.agents/skills/memento-audit/check.sh`.
