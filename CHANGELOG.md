# v0.1.0-rc

## Breaking

- The root adoption decision is retired: point the constitution (`AGENTS.md`, or `CLAUDE.md`) at the method, keep the local choices there, and delete `decisions/this-repository-follows-the-memento-method.md`.
- The container of nodes is `nodes/`; rename `modules/` in your repository.

## Non-breaking

- The method is versioned semver, and releases are cut from this changelog by CI and announced as GitHub releases.
- Each skill carries its version in the frontmatter of its `SKILL.md`.
