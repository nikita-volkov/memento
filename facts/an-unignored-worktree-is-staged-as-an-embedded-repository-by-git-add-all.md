---
tags: [process, worktrees]
settled: 2026-12-25
---

# An unignored worktree is staged as an embedded repository by `git add -A`

## Rationale

A session's worktree lives under `./.worktrees/`, inside the main checkout. To the main checkout a linked worktree is a directory holding a `.git` file, and nothing more: git does not read its files as the outer repository's. So `git add -A` run on the main checkout while the folder is not ignored stages the worktree as a gitlink — a commit of the outer repository that names a commit of the inner one and holds none of its files. A repository that follows the method avoids it by ignoring the folder: this repository and the two adopting repositories do, each through a `.gitignore` that ignores the root and unignores its subtrees.

## Evidence

2026-12-25, git 2.44.0, a fresh repository with one empty commit on `main` and no `.gitignore`: `git worktree add ./.worktrees/two -b two`, one commit made in the worktree, then on the main checkout `echo m > m.txt && git add -A && git commit -m "moved on main"`.

`git add` printed `warning: adding embedded git repository: .worktrees/two`, and `git ls-files -s` held:

    160000 8e3a5e122ce4f1effee3518afe1b1e3748a9f989 0	.worktrees/two
    100644 28ce6a8b26aa170e1de65536fe8abe1832bd3242 0	m.txt

Then `.worktrees/` written into `.gitignore`, the gitlink removed from the index and the same staging repeated: `git ls-files -s` held `.gitignore` and `m.txt` alone.

The same day, `git check-ignore -v .worktrees/x` in this repository and in the two adopting repositories named the rule `/*` of `.gitignore` in each.
