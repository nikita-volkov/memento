Depends: adopt-the-method-in-plutus

Done when the main branch of planning-dsl holds its adoption decision and its pointer constitution, landed on the maintainer's word.

The adoption is prepared and waits for that word. The branch `adopt-the-memento-method` of planning-dsl stands on master `b415e94` with four commits: the adoption itself (the root decision, the pointer constitution, seven decisions and the skill `project-method` retired, 45 claims and specs brought into the file format); the audit's mechanics; a corrected fact; a clarified autodecision. The audit script is quiet on its tree and `cargo test` passes there. Its worktree is `./.worktrees/adopt-the-memento-method`; the scripts that did the backfill sit untracked in that repository's `research/2026-12-08-adoption/` and are not committed.

Waiting on the maintainer with it:

- the adoption decision, with two points of its own: the two folders tracked under `research/` stay in git, and two settled dates written by the rule differ from the day the file itself names;
- what the audit found and left to them: three autodecisions that read as promotion candidates, the skill `author-plan` saying what a decision and a spec do not, a fact that `description:` has dated, a decision citing a test by a name it never had, and a spec silent on dragging.

On the word: land by `git merge --no-ff`, then delete the worktree, the branch and the target directory it built, and delete this task in the commit that completes it. The landing pushes and deploys nothing.
