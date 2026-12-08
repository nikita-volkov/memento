---
name: memento
description: Operate a repository by the memento method — a tree of nodes holding facts, decisions, autodecisions, specs and tasks. Use when a repository follows it (its AGENTS.md says so, or its kind folders exist) and the session is about to write a claim, a spec or a task, to carve a node, or to land its work; and when asked to bring a repository under the method.
---

# Memento

A repository is a **tree of nodes**. The folder of a node holds what is known about one subject: `facts/`, `decisions/`, `autodecisions/`, `specs/`, `tasks/` and, when there is any, `research/` and `code/`; its children sit in `modules/`. The first three folders are the **accepted knowledge**. It is binding: to deviate from a claim, the claim is changed and the change committed.

One **maintainer** works with sessions. A session settles a **fact** by looking and an **autodecision** by its own argument. A **decision** is the maintainer's choice, and the maintainer alone accepts a **spec**.

Most repositories are one node, the root. [tree.md](tree.md) has what a node holds, where a claim lives, how a node is carved, what a module may depend on, and the collection.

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

1. Run the repository's **gate**. Its adoption decision, or its constitution, names it: the test suite, unless it says otherwise.
2. Commit. A commit that changes the sense of a claim says in its message what changed and why.
3. Land by the count of the commits on the branch:
   - one commit — `git rebase <main>`, resolve what the replay meets, then fast-forward the main branch to it;
   - more than one — `git merge --no-ff`.

   Never squash. If the main branch had moved under a rebase, run the gate again before landing.
4. Resolve your own conflicts. Bring in the maintainer only when a conflict is in the sense of a decision or a spec.
5. Delete the worktree and the branch.

Pushing and deploying are separate asks. A landing implies neither.

Done when the main branch holds the work, the gate has passed on it, and the worktree is gone.

## Leave

Before the session ends, extract what it learned into the tree:

1. **Facts** for what looking settled, with the evidence quoted in the file. Correct any fact the session showed wrong, with fresh evidence.
2. **Autodecisions** for the choices you settled alone, each with its rejected alternatives.
3. **Contradictions** raised to the maintainer, both sides with their evidence.

Then leave no record of the session. **Session memory** holds only what no project tree can: how the maintainer wants to be worked with across repositories, and facts about the environment. A landing, a push or a deployment is recorded by git and by the delivery tooling; "awaits a word" is a task or nothing. A handoff is thrown away once used.

`research/` is local-only and never enters git. Quote evidence in the claim, and never link to a research path.

Done when nothing the session learned is outside the tree.

## Other entries

- **Bringing a repository under the method** — [adopt.md](adopt.md).
- **Working in memento's own repository**, where the skills are a projection of the decisions — [projection.md](projection.md).
- **A tree suspected stale** — the `memento-audit` skill, invoked by the maintainer.

## Decisions projected

- `a-change-of-sense-is-one-commit-whose-message-says-what-changed-and-why`
- `a-change-of-sense-retracts-the-old-claim-and-writes-the-new-one-in-one-commit`
- `a-claim-is-one-self-contained-file-named-after-its-claim`
- `a-claim-lives-in-the-smallest-node-that-covers-its-scope`
- `a-collection-is-a-node-whose-children-form-one-family-and-its-members-stay-public`
- `a-kind-folder-appears-when-it-has-content`
- `a-module-depends-freely-along-its-lineage-and-across-branches-only-sideways-up-or-on-an-offered-unit`
- `a-module-is-a-node-holding-facts-decisions-autodecisions-specs-tasks-research-code-and-child-modules`
- `a-multi-subject-claim-decomposes-into-per-subject-facts`
- `a-node-is-carved-when-the-claims-of-one-subject-crowd-the-listing`
- `a-spec-is-named-for-its-subject-and-an-accepted-spec-keeps-its-open-questions`
- `a-task-is-one-imperative-file-deleted-in-the-commit-that-completes-it`
- `accepted-knowledge-splits-into-facts-decisions-and-autodecisions`
- `adopting-the-method-is-one-root-decision-and-a-standing-authorisation`
- `an-atomic-choice-becomes-a-decision-only-when-it-binds-beyond-one-spec`
- `contradictions-are-raised-as-neutral-issues-and-never-silently-resolved-by-a-session`
- `each-skill-is-installed-by-a-symlink-so-adopting-repositories-follow-the-landed-method-live`
- `every-produced-skill-ends-with-the-decisions-it-projects`
- `every-writing-session-runs-in-its-own-worktree-and-lands-after-the-gate-passes-except-merge-tasks`
- `fact-evidence-is-quoted-in-the-file-not-pointed-at-research`
- `frontmatter-carries-the-tags-of-a-claim-and-the-date-it-was-settled`
- `git-history-is-the-decision-record-so-there-are-no-adrs-and-no-context-md`
- `memento-is-unrelated-to-projectile-and-the-overlap-is-tolerated`
- `research-stays-local-and-out-of-git`
- `session-memory-holds-only-what-no-project-tree-can`
- `specs-are-holistic-designs-that-code-and-tests-project`
- `tags-are-written-as-a-flow-list-in-the-frontmatter`
- `the-adoption-decision-is-named-this-repository-follows-the-memento-method`
- `the-audit-deletes-a-task-only-on-proof-of-completion-and-lists-what-is-old`
- `the-decisions-projected-section-lists-one-slug-per-line-in-backticks`
- `the-first-commit-of-a-repository-is-made-on-the-main-branch-before-any-gate-exists`
- `the-method-covers-claims-specs-tasks-the-process-and-the-audit-and-leaves-code-shape-to-each-project`
- `the-method-is-described-by-its-own-decisions-and-projected-onto-skills`
- `the-method-projects-onto-an-operating-skill-and-an-audit-skill`
- `the-operating-skill-holds-steps-and-discloses-the-rules-in-reference-files`
- `the-settled-date-breaks-ties-and-does-not-settle-contradictions`
- `the-skills-are-model-invoked-on-a-following-repository-and-on-their-own-words`
