---
tags: [skills, install]
settled: 2026-12-08
---

# Each skill is installed by a symlink, so adopting repositories follow the landed method live

## Rationale

A skill lives in this repository, in its own folder under `.agents/skills/`. It is installed by a symlink from the skills directory of the harness to that folder — one symlink per skill. Nothing is copied.

So the sessions of this repository load a skill as their project skill, and every other session loads the same files. A repository that adopts the method follows whatever this repository has landed: a change to the method takes effect in every adopting repository as soon as it lands here, and never before, because the unlanded work of a session stays in its worktree.

The files of a skill are reached through the folder it is installed in, the folder the harness loaded it from, and never through the `.agents/skills/` of the repository being worked in: only the repository of the method holds them there. (Added on 2026-12-25: the audit skill named its script by a path inside the audited repository, which is found in the repository of the method alone. Elsewhere the script is not found, it prints nothing, and with its error output silenced the empty run reads as a clean tree.)

That is the intended behaviour. There is no version pinning, no layering model and no deviation process: none has been needed before any value of pinning is proven. A repository that must differ records the difference as a local decision, which governs there.

## Rejected alternatives

- **Copying a skill into the skills directory.** The copy drifts from the repository the moment either changes, and nothing shows which is newer.
- **An alias instead of a symlink.** An alias stores its target as a bookmark that a move can orphan, silently; a symlink shows its target and fails visibly.
- **Versioned releases of the method.** Version pinning, a layering model and a deviation process would have to exist first, and no adopting repository has asked for them.
