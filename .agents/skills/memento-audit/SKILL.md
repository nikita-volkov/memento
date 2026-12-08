---
name: memento-audit
description: Audit a repository's knowledge tree for drift — broken references, finished tasks still alive, malformed claims, stale facts, a skill that stopped saying what its decisions say. Use when asked to audit, check or clean the knowledge base, when the tree is suspected stale, or after a large restructure of the knowledge.
---

# The audit

The tree drifts: links rot, a finished task survives its commit, knowledge contradicts itself and the code, a fact ages past its evidence. This skill sweeps the drift out. The audit is invoked by the maintainer and never scheduled. Mechanics run as a script; state and contradictions are read by judgement. Contradictions are the heart of the pass, and the maintainer alone resolves them.

## Scope

The live tree: what git tracks. The constitution of the repository is in scope, and so are its skills — they are cross-checked against the decisions they project.

The formats the checks rest on are in the operating skill: [claims.md](../memento/claims.md), [tree.md](../memento/tree.md), [specs.md](../memento/specs.md).

## Pass 1 — mechanics

Run `check.sh`, beside this file, from anywhere in the repository. `--no-urls` skips the network.

```bash
bash .agents/skills/memento-audit/check.sh
```

It prints one finding per line: `CODE<TAB>file<TAB>detail`. A quiet script is a clean tree.

Done when every line it printed has been triaged by the table below.

| codes | what the audit does |
|---|---|
| `missing-frontmatter`, `frontmatter-extra-key`, `missing-tags`, `tags-format`, `settled-format`, `legacy-tags-line`, `filename-case`, `depends-legacy` | Fix directly. |
| `missing-title`, `title-mismatch` | Fix directly. A mismatch is the loose guess of the script: confirm by reading before renaming. |
| `missing-section`, `nested-in-kind` | Fix directly: add the section, or move the file up into its kind folder. |
| `missing-settled` | Read. A claim settled before the format had its date: fill it from git, or from the evidence of a fact. Anything else is grey zone for the report. |
| `stray-document` | Report only: its content is the maintainer's. |
| `duplicate-claim-name` | Two live claims sharing a name is a contradiction (pass 3). The audit deletes nothing. |
| `duplicate-task` | Read both. Delete the stale copy when its completion is provable, by the rule of pass 2. |
| `depends-prose` | The `Depends:` line is not a clean list of slugs; the script prints it. Read it: the slugs it names stay on the line and the prose moves into the body, or the line goes. |
| `depends-unknown` | A name on the line that was never a task. Fix it when one target is evident; report otherwise. |
| `spec-settled-but-open` | Report. |
| `spec-stale` | Raise "revise or retire". |
| `task-stale`, `fact-stale` | The lists that pass 2 reads. |
| `broken-md-link` | A reference to a retracted or renamed claim. Fix when the successor is unambiguous; report when the target simply vanished. |
| `dead-url`, `url-unreachable` | Re-check by hand before declaring death; sites rate-limit and flake, a page that refuses curl is often alive to a browser, and an endpoint that takes no plain request is not a dead link. A confirmed-dead URL in the evidence of a fact: re-run the evidence and correct the fact with fresh evidence. |
| `citation-unknown`, `decision-uncited` | Fix: a citation or an instruction is missing. Write it in the same commit as the decision that caused it. |

A `Depends:` slug that resolves only in git history — a deleted task — is a closed prerequisite and stays quiet; the script already knows this. So does a hand-written skill: only a produced skill, one carrying `## Decisions projected`, is read for citations, and `decision-uncited` waits until the repository has one.

## Pass 2 — state

- **Tasks.** A task whose completion is provable — a closing commit, an accepted spec, merged code, a claim that records it — is deleted in the commit of this audit. One that looks done without such proof is grey zone for the report, with a note of the proof that would settle it. On the `task-stale` list, the maintainer decides what is parked and what is forgotten; nothing is deleted for being old.
- **Specs.** The state lives in the file and in git. Code that follows an open spec is a contradiction (pass 3). Acceptance claimed in prose but missing from the record — or the reverse — is drift for the report.
- **Autodecisions.** One the maintainer has de facto accepted is a promotion candidate: propose it, and the maintainer promotes.
- **Facts.** From the `fact-stale` list, re-check at most ten against the world, those touched by current work first. Quote what each re-check found under `## Evidence` and set `settled` to its day, whether or not the finding changed. One that refutes the fact corrects it.
- **The constitution, the skills and the decisions.** Checked for saying different things. The citation check is mechanical; whether an instruction in a skill still means what its decision says is read. Drift here is the most expensive finding: report it. A skill is changed only in the same commit as the decision that authorises the change.
- **Crowding.** A tag that dominates the listing of a kind folder is the signal to carve a node. It goes to the report: moving claims is not mechanics, and the maintainer says whether the shape of the tree is a design choice.

## Pass 3 — contradictions

Every run, systematically — this pass is the reason the audit exists. Group the knowledge by subject: tags first, then the subject of the node. Within each group, read for:

- claim against claim of the same subject;
- claim against code — an accepted spec against its projection, signalled by freshly merged code or a freshly accepted spec;
- fact against the world, and only where signalled: the `fact-stale` list, a dead URL, a fact touched by current work. At most ten deep re-checks in a run.

A contradiction is raised to the maintainer as a neutral issue: both sides stated with their evidence and their settled dates. The audit may suspect; only the maintainer resolves.

The pass reads every claim. Where the tree is too large for one context, its claims are listed by subtree, the lists are checked to cover every claim exactly once, and readers take them in parallel. A reader returns candidates only, both passages quoted with their settled dates; the audit reads both files itself before any candidate is raised or fixed.

## The bright line

The audit fixes alone: pure mechanics, a fact that takes fresh evidence, and the deletion of a task whose completion is provable.

The maintainer's alone: the sense of a decision — a retraction and its successor are proposed, not written — the acceptance or closure of a spec, the promotion of an autodecision, and the resolution of a contradiction.

Grey zone — looks fixable, proof missing — goes to the report with the proof that would settle it.

## The report

Grouped by disposition:

- **fixed**, each with its commit;
- **for the maintainer** — contradictions, decisions, specs, promotions, strays;
- **work** — real future work, for which alone a task is cut.

An audit that fixes is a writing session: it takes a worktree and lands as any session does, with one commit per class of fix. A fact correction carries its evidence in the body.

An empty report — no findings, no commits — is a legitimate outcome. Invent no drift to fill the page, and leave no report file behind.

Done when every finding has one of the three dispositions, and nothing the audit wrote is outside the tree.

## Decisions projected

- `a-large-reading-pass-is-split-by-subtree-across-parallel-readers`
- `the-audit-is-invoked-by-the-maintainer-fixes-mechanics-alone-and-reports-the-rest`
- `the-audit-deletes-a-task-only-on-proof-of-completion-and-lists-what-is-old`
- `every-produced-skill-ends-with-the-decisions-it-projects`
