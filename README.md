# Memento

**Agent memory that lives in the repository and loads lazily.** Memento keeps what a project knows, and what was decided about it, as small, self-contained claims in git. A coding agent lists the index and opens only what the question touches.

Memento is a method and two skills, and the whole installation is one command. It is an alternative to a memory that lives outside the repository, and to one monolithic `CONTEXT.md` (or an ever-growing `AGENTS.md` / `CLAUDE.md`) loaded whole into every session. Knowledge is not one document: it is structured, owned, dated and binding, and it lives beside the code it governs. Because the tree is plain Markdown in git, every agent, harness and human that clones the repository reads the same memory.

**It is designed to align with spec-driven development (SDD).** A spec is produced from claims - what looking settled, what was chosen and why - and tasks are produced from the spec. Memento gives SDD the persistence of those claims: each is settled in the tree, with the evidence or the argument that settled it, and binds every spec and task produced from it afterwards.

## How it works

A claim is one file named after its claim in a short kebab-case sentence. This repository is run by the method it describes: [here is one of its decisions](decisions/a-change-of-sense-is-one-commit-whose-message-says-what-changed-and-why.md). **Reading is lazy.** An agent runs `ls facts decisions autodecisions` (and `specs`, `tasks`) and opens a file only when a question touches its title.

What that costs on this repository, measured on 2026-12-29:

| | bytes | of the 46 files |
|---|---|---|
| The index: `ls` of the five folders | 3,354 | 3.5% |
| One file, the mean | 2,090 | 2.2% |
| The files behind the index | 96,137 | 100% |

The index is not free: it grows by one name per file, 46 so far. A session that lists it and opens one file reads 5.7% of them.

The claims sit in kind folders beside the code:

| folder | holds |
|---|---|
| `facts/` | what looking settled, with the evidence quoted in the file |
| `decisions/` | what the maintainer chose, and why |
| `autodecisions/` | what a session chose on its own, and why |
| `specs/` | holistic designs that code and tests project |
| `tasks/` | work granules linked by `Depends:` |
| `research/` | local raw material, never committed |

The first three are the **accepted knowledge**. It is binding: to deviate from a claim, change the claim and commit the change. Git history is the decision record: there are no ADRs and no `CONTEXT.md`. Most repositories stop here.

### Who settles what

| kind | settled by | a session may |
|---|---|---|
| fact | looking: a command, a checked link | add or correct it, with fresh evidence |
| decision | arguing; the maintainer's agreement alone accepts it | draft it, never accept it |
| autodecision | a session's own argument | add, change or retract it on a new argument |
| spec | the maintainer's acceptance of the design | write it open, never accept it |
| task | nothing: it is work, not knowledge | cut it, and delete it in the commit that completes it |

A decision outranks an autodecision, and a decision never rests on one. Contradictions between claims, or between a claim and the code, are raised to the maintainer as neutral issues with both sides and their evidence; no session resolves them silently. The `settled` date breaks ties between two versions of one claim and is not a verdict on a contradiction.

A change of sense makes a different claim: the old file is retracted and the new one written in one commit whose message says what changed and why. Everything else is an edit in place.

### The session process

- A writing session works in its own worktree under `./.worktrees/<branch>` and lands on the main branch itself once the repository's gate passes.
- A branch with one commit lands linearly by rebase; one with more lands as a `--no-ff` merge. Merges never squash.
- Pushing and deploying are separate asks and are never implied by a landing.
- A session leaves no record of itself. What it learned that belongs to the project goes into the tree; session memory holds only what no project tree can. A session that learned nothing new writes nothing.

### The audit

The knowledge tree drifts: links rot, finished tasks survive, facts age, claims contradict each other. `memento-audit` sweeps that out, in two modes. A **check** is the first pass alone; an **audit** runs all three:

1. **Mechanics**, by script: `check.sh` prints one finding per line, and a quiet script is a clean tree.
2. **State**, by reading files and git.
3. **Contradictions**, by reading the claims changed since the previous audit and their neighbours, which is the heart of an audit. The whole tree is read at adoption, after a large restructure and on request.

The audit fixes only pure mechanics, facts that take fresh evidence within reach, and tasks whose completion is provable. The sense of a decision, the acceptance of a spec, promotions, a re-check that would reach a live system and the resolution of a contradiction stay with the maintainer. No report file is left behind.

## Compared with memory systems

Why not the memory the harness already gives the agent?

| | A memory system | Memento |
|---|---|---|
| **Where it lives** | Beside the harness or in a service, per user. | In the repository, in git: every agent, harness and human that clones it reads the same memory. |
| **What it holds** | What the model took from the conversation. | What looking settled and what the maintainer chose, each with its evidence or argument. |
| **What binds** | A note and a rule are one kind of thing. | Accepted knowledge is binding: to deviate from a claim, change the claim and commit the change. |
| **What keeps it true** | Overwritten as it updates. | Git history is the record, and `memento-audit` checks mechanics, state and contradictions. |

Session memory stays, for what no project tree can hold: how the maintainer wants to be worked with across repositories, and facts about the environment.

## The skills

Both skills are model-invoked and live under `.agents/skills/`. They are the **projection** of the decisions in this repository: a skill holds nothing its decisions do not, and every decision is cited by the skill that projects it. Each skill keeps the list of the decisions it projects in `decisions-projected.md`, beside its `SKILL.md`, and the audit checks both directions. The list is read by the script of the audit alone, so no session loads it.

| skill | use it to |
|---|---|
| [`memento`](.agents/skills/memento/SKILL.md) | operate the method: place and change claims, cut and close tasks, write and accept specs, work in a worktree and land, or bring a repository under the method |
| [`memento-audit`](.agents/skills/memento-audit/SKILL.md) | audit a tree and clean out its drift |

Installation is one command, run in the repository that adopts the method. It needs Node and clones nothing:

```bash
npx skills add -y nikita-volkov/memento@v0.1.0
```

Or one prompt, pasted into the agent:

```
Install memento's skills into this repository by running npx skills add -y nikita-volkov/memento@v0.1.0, then follow .agents/skills/memento/adopt.md to bring this repository under the method.
```

The [`skills` installer](https://github.com/vercel-labs/skills) copies both skills into `.agents/skills/` of the repository and writes `skills-lock.json`, which records the version and the commit. Commit them: every clone of the repository then holds the same skills, on every workstation and for every teammate. To move to a newer version, run the command with the new version and commit the diff. [`CHANGELOG.md`](CHANGELOG.md) says what each version asks of a repository.

## Adopting the method

1. Install the two skills as above, and commit them with the repository.
2. Point your constitution (`AGENTS.md`, or `CLAUDE.md`) at the method. It says that the repository follows the method and where its skills are, and it keeps what is local: the gate a branch must pass (your test suite, unless the repository says otherwise), what delivery stays outside the repository, where research ends and test fixtures begin, and how you want sessions to work with you here.
3. Ask a session to bring the repository under the method. It retires the hand-copied rules that restate the method, brings the records you already hold into the file format, runs the audit and lands. [`adopt.md`](.agents/skills/memento/adopt.md) is its procedure.

Adopting is also a standing authorisation for sessions to create their worktrees and commit and land facts, autodecisions and tasks on their own. Decisions and specs still wait for your word.

## Growing into a tree

When the claims of one subject stop reading at a glance in the listing - when `ls decisions` needs skimming, or one tag dominates the folder - the subject gets a **node** of its own: a folder under `nodes/`, with the same kind folders, and its claims move in. The repository becomes a tree of nodes, and its root is a node like any other. A session may carve a node on its own and records why as an autodecision. The maintainer carves by decision when the shape of the tree is itself a design choice.

A claim then lives in the smallest node whose subject covers its scope, one level up when no child covers it. It binds its whole subtree and never its siblings, so reading stays lazy: the ancestors are read by index, and a file is opened only when a question touches it.

A node may also hold `code/`, its package when it is one. [tree.md](.agents/skills/memento/tree.md) has what a node may depend on, and the collection: a node whose children are nodes of one kind, built the same way.

## Spec-driven development

SDD starts at the spec: a spec is written, tasks are cut from it, and code follows only an accepted one. A spec is not a source, though. It is an artifact, produced from what the code and its users turned out to be, from what the maintainer chose when the design was put to them, and from what was rejected to get there. Left to SDD alone, those decisions and facts live in the conversation that produced the spec, and the session that ends takes them with it.

Memento keeps them, as the layer every later layer is produced from. The claims are the material and the spec the shape given to them: `facts/` with the evidence quoted, `decisions/` and `autodecisions/` with their rationale and rejected alternatives, accumulated before a spec and settled while it is designed. Tasks are cut from the spec, which stays in `specs/`: written open, its open questions grilled until the maintainer accepts the design.

The layer beneath binds the layer above: a spec that contradicts a claim is a bug in the spec. A claim holds for every spec after it; a later spec cannot silently drop what an earlier one was built on, since to deviate from a claim the claim is changed and the change committed. Claims outlive the session that settled them. The tree is where the next spec starts.

## Ontological grounding

Memento has an ontology in the knowledge-representation sense: an explicit account of what kinds of things a project's knowledge consists of, how they differ and how they relate ([Gruber, 1993](https://doi.org/10.1006/knac.1993.1008); Guarino, 1998). It is a small **applied ontology of knowledge artifacts** - nodes, claims, specs, tasks and their relations - rather than of a project's domain, and it is not a formal ontology: its rules live in prose and are enforced by sessions and the audit, not by a logical reasoner.

- **Categories.** Facts are truth-apt claims grounded in evidence. Decisions and autodecisions are commitments, and differ in whose authority accepts them. Specs are holistic designs; tasks are work items, not knowledge; research is raw material outside accepted knowledge. The split echoes speech-act and social ontology (assertions, commitments and directives, with status and authority conferred by roles; Searle, 1995) and the information-artifact strand of applied ontology ([IAO](https://obofoundry.org/ontology/iao.html), built on [BFO](https://basic-formal-ontology.org/)).
- **Relations.** Nodes form a part-whole structure ([mereology](https://plato.stanford.edu/entries/mereology/)); a claim binds its whole subtree and never its siblings, and lives in the smallest node covering its scope. Tags are cross-cutting facets rather than another hierarchy. Supersession, dependency, acceptance and evidence are explicit relations between claims and their grounds.
- **Change and provenance.** A change of sense retracts a claim and writes its successor in one commit; `settled`, quoted evidence and git history record when a claim held and on what ground, a lightweight provenance model akin to [PROV-O](https://www.w3.org/TR/prov-o/). Correcting a fact on fresh evidence, changing an autodecision on a new argument and changing a decision only by the maintainer form a discipline of belief revision ([Alchourrón, Gärdenfors & Makinson, 1985](https://plato.stanford.edu/entries/logic-belief-revision/)); contradictions are raised rather than silently resolved.
- **Lazy loading is an access property.** Because claims are self-contained and indexed by subject, a reader can list an index and open only what a question touches. Laziness is what this shape buys operationally, not an ontological claim of its own.

Its nearest software relatives are architecture decision records (Nygard, 2011) and living documentation, except that here the records are current claims in a tree and git history is the record of their change. The vocabulary is deliberately lightweight; aligning it with an upper ontology such as BFO or IAO is a possible next step, not a current rule.

## Working in this repository

- Start with [`AGENTS.md`](AGENTS.md). The repository has no test suite; its gate is a quiet run of `.agents/skills/memento-audit/check.sh`:

  ```bash
  .agents/skills/memento-audit/check.sh
  # --no-urls skips the network
  ```

- The method is versioned semver, and it is released from [`CHANGELOG.md`](CHANGELOG.md): a release is cut by renaming the `# Upcoming` heading on your word, and CI tags it and publishes the GitHub release. The skills carry the version in their frontmatter. [`release.md`](.agents/skills/memento/release.md) has the steps.
- The rules are the claims in [`decisions/`](decisions) and [`autodecisions/`](autodecisions). The skills under [`.agents/skills/`](.agents/skills) are their projection. Working on the method itself has one more rule: a skill changes only in the same commit as the decision that authorises it, never patched on its own. [`projection.md`](.agents/skills/memento/projection.md) has the detail.
- Other entries: [`claims.md`](.agents/skills/memento/claims.md), [`tree.md`](.agents/skills/memento/tree.md), [`specs.md`](.agents/skills/memento/specs.md), [`adopt.md`](.agents/skills/memento/adopt.md), [`release.md`](.agents/skills/memento/release.md), and the audit script's design in [`specs/audit-script.md`](specs/audit-script.md).
- Facts about how claims and specs are shaped and where they live are in [`facts/`](facts), [`specs/`](specs) and [`tasks/`](tasks).

The method covers claims, specs, tasks, the session process and the audit. Code shape, workspace wiring, rendering of the task graph and incident handling stay out and live in each project's own decisions.

If you want the method on a repository of yours, follow [Adopting the method](#adopting-the-method) and tell me what breaks. If you want to work on the method, start with the list above.
