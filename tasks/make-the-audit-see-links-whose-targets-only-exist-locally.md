Done when a markdown link whose target exists on disk but is not tracked by git is reported as broken, on the machine that holds the file as well as on a clone.

The script asks the disk whether a target exists. On the maintainer's checkout of plutus it reported 35 dead links; in a clean worktree of the same commit it reported 53, on 2026-12-08. The 18 in between point into `research/`, which is local: alive on one machine, dead on every clone. [The spec](../specs/audit-script.md) already says the script reads only what git tracks; the link check is the one place where it does not.

The change is in `check.sh`: resolve the target to a path from the repository root and look for it among the tracked files, instead of asking the disk. The row `broken-md-link` of the spec says a target that "does not exist"; whether it comes to read "is not tracked" is the maintainer's word, since the spec is accepted.
