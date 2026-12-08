---
tags: [modules]
settled: 2026-12-08
---

# A module is a node holding facts, decisions, autodecisions, specs, tasks, research, code and child modules

## Rationale

The repository is a tree of modules. A module is a node of the tree, and its folder holds everything about one subject:

| folder | holds |
|---|---|
| `facts/` | what was found to be true: the world, and our own measurements |
| `decisions/` | what the maintainer chose, and why |
| `autodecisions/` | what sessions chose on their own, and why |
| `specs/` | holistic designs; code and tests are their projection |
| `tasks/` | work granules, linked into a graph by `Depends:` |
| `research/` | raw material: scripts, data, dead ends — local only |
| `code/` | the module's package, when there is one |
| `modules/` | the child modules |

Children sit in an explicit `modules/` container, so that `ls modules/` enumerates them without ambiguity and knowledge folders never collide with module names.

Cohesion extends from code to documents: a change to a module's knowledge and the rationale behind it commute in one commit. Facts, decisions, autodecisions and specs are the durable asset; `tasks/` and `code/` are the disposable residents. Tasks are deleted as they complete, and code can be regenerated from closed knowledge.

`code/` is optional and means that the node is a package of its own. A node without one keeps whatever code it has where its toolchain keeps it. The standard folders are a floor, not a ceiling: a node may hold whatever else its subject needs, such as fixtures, assets or build files.

## Rejected alternatives

- **One flat set of knowledge folders, however large.** The index outgrew readability: with well over a hundred claims of mixed scopes in one listing, a session could no longer see what a subject held.
- **Children beside the knowledge folders, under reserved names.** One listing shorter, but every session has to know the convention; an explicit container describes itself.
- **A repository per module.** It breaks the atomicity of a commit that changes a claim together with the code it constrains, and it breaks the single process file. Extraction stays cheap either way, because a node is self-contained by construction.
- **A required `code/` in every node.** Most toolchains expect a package's manifest at the package root; moving sources under `code/` to satisfy a folder table fights them for nothing.
