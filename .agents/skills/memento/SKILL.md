---
name: memento
description: Operate a repository by the memento method — a tree of nodes holding facts, decisions, autodecisions, specs and tasks. Use when a repository follows it (its AGENTS.md says so, or its kind folders exist) and the session is about to write a claim, a spec or a task, to carve a node, or to land its work; and when asked to bring a repository under the method.
version: 0.1.0-rc
---

# Memento

A repository is a **tree of nodes**. The folder of a node holds what is known about one subject: `facts/`, `decisions/`, `autodecisions/`, `specs/`, `tasks/` and, when there is any, `research/` and `code/`; its children sit in `nodes/`. The first three folders are the **accepted knowledge**. It is binding: to deviate from a claim, the claim is changed and the change committed.

One **maintainer** works with sessions. A session settles a **fact** by looking and an **autodecision** by its own argument. A **decision** is the maintainer's choice, and the maintainer alone accepts a **spec**.

Most repositories are one node, the root. [tree.md](tree.md) has what a node holds, where a claim lives, how a node is carved, what a node may depend on, and the collection.

## Arrive

1. **Read the index, not the files.** From the root down to your node, run `ls facts decisions autodecisions` (and `specs`, `tasks`). Open a file only when your question touches its title.

   Done when every claim whose title touches the question has been read, and the tasks of the node are known.

2. **Take a worktree before your first write.** From the repository root:

   ```bash
   git worktree add ./.worktrees/<branch> -b <branch>
   ```

   A session that only reads never creates one. A session whose task is to merge works on the main branch's own checkout instead.

   Done when the worktree exists and your shell stands in it.

3. **Know what is yours.** You may write a fact, an autodecision or a task on your own, and carve a node under the rule in [tree.md](tree.md). A decision or a spec waits for the maintainer's agreement. Never accept one on the maintainer's behalf.

## Write a claim

[claims.md](claims.md) has the file, the three folders, and what each of them demands.

Done when the file sits in the smallest node that covers its scope, and a session that was not in yours could re-check or re-argue it from the file alone.

## Cut a task

- The file is `tasks/<the-task-as-an-imperative-kebab-sentence>.md`. The filename is the task; it needs no title.
- The body says what done looks like and links the knowledge the task depends on or would produce. Keep it short.
- `Depends:` holds the slugs of the tasks that must close first, separated by spaces or commas. A task with no dependencies carries no `Depends:` line. A slug names a task anywhere in the tree; a slug whose task was deleted is a closed prerequisite, not an error.
- A choice that waits on the maintainer is a task named `decide-…`, holding what the decision needs.
- A task is not knowledge: commit it without review. Delete its file in the commit that completes it, and only on proof that it is complete. A discovery made while working is not a task; it is a candidate claim.

Done when `ls tasks` reads as the backlog: everything not done is listed, and nothing done is.

## Write a spec

Code follows only an accepted spec. [specs.md](specs.md) has the three states, the file, and when a choice inside a spec becomes a decision.

## Change knowledge

The rules are in [claims.md](claims.md): a change of sense is a different claim, everything else is an edit in place, and a contradiction is raised, never resolved.

## Land

When the work is done:

1. Run the repository's **gate**. Its constitution names it: the test suite, unless it says otherwise.
2. Commit. A commit that changes the sense of a claim says in its message what changed and why, and writes its entries under the top heading of `CHANGELOG.md`.
3. Land by the count of the commits on the branch. The main checkout holds the main branch, and a worktree cannot check it out, so every command but the rebase runs there: `MAIN=$(dirname "$(git rev-parse --git-common-dir)")`, which stands on `<main>` (`git -C "$MAIN" branch --show-current`).
   - one commit — `git rebase <main>`, resolve what the replay meets, then `git -C "$MAIN" merge --ff-only <branch>`;
   - more than one — `git -C "$MAIN" merge --no-ff <branch>`.

   Never squash. If the main branch had moved under a rebase, run the gate again before landing.
4. Resolve your own conflicts. Bring in the maintainer only when a conflict is in the sense of a decision or a spec.
5. Delete the worktree and the branch from the main checkout: `cd "$MAIN" && git worktree remove ./.worktrees/<branch> && git branch -d <branch>`.

Pushing and deploying are separate asks. A landing implies neither.

Done when the main branch holds the work, the gate has passed on it, and the worktree is gone.

## Leave

Before the session ends, extract what it learned into the tree:

1. **Facts** for what looking settled, with the evidence quoted in the file. Correct any fact the session showed wrong, with fresh evidence.
2. **Autodecisions** for the choices you settled alone, each with its rejected alternatives.
3. **Contradictions** raised to the maintainer, both sides with their evidence.

Nothing new is a legitimate outcome: the step is not a quota, and no claim is written to fill it.

Then leave no record of the session. **Session memory** holds only what no project tree can: how the maintainer wants to be worked with across repositories, and facts about the environment. A landing, a push or a deployment is recorded by git and by the delivery tooling; "awaits a word" is a task or nothing. A handoff is thrown away once used.

`research/` is local-only and never enters git. Quote evidence in the claim, and never link to a research path.

Done when nothing the session learned is outside the tree.

## Other entries

- **Bringing a repository under the method** — [adopt.md](adopt.md).
- **Working in memento's own repository**, where the skills are a projection of the decisions — [projection.md](projection.md).
- **Cutting a release** - [release.md](release.md).
- **A tree suspected stale** — the `memento-audit` skill, invoked by the maintainer.
