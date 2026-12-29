---
tags: [research, repository]
settled: 2026-12-08
---

# Research stays local and out of git

## Rationale

Raw research material — capture data, scripts, scratch output — weighs far more than its history is worth, because the durable findings move into facts, decisions and specs. `research/`, at any depth, is kept out of git: the folder lives on disk inside its node as local working material. Nothing in the knowledge base links to a research path as evidence; the evidence is quoted in the claim itself ([fact-evidence-is-quoted-in-the-file-not-pointed-at-research](fact-evidence-is-quoted-in-the-file-not-pointed-at-research.md)).

The rule covers raw material: the heavy, reproducible-from-the-world side of research. It does not exile test assets. A fixture a test reads is part of the suite, and a suite that runs on one laptop is a suite no other machine can guard. Where the line falls in a repository — which captures are raw material and which slices are fixtures — is that repository's to record in its constitution when it adopts the method ([adopting-the-method-is-a-symlinked-install-a-constitution-pointer-and-a-standing-authorisation](adopting-the-method-is-a-symlinked-install-a-constitution-pointer-and-a-standing-authorisation.md)).

## Rejected alternatives

- **Committing research and stripping it from history periodically.** Repeated history rewrites are worse than a one-line ignore rule; every clone on every machine breaks each time.
- **Large-file storage for the data.** Another moving part for material whose survival does not matter: losing a research capture is acceptable, losing a fact is not.
- **Research moved out of the node tree.** It breaks the rule that the folder of a node holds all of that node's knowledge and material.
