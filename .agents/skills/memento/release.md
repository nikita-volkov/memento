# Release

A release is cut on the maintainer's word. The rules are the decision `the-method-is-versioned-semver-and-released-by-its-changelog`; these are the steps.

1. **Read the accumulated entries.** The `# Upcoming` section of `CHANGELOG.md` holds everything since the last release heading. Choose the next version by semver: a breaking entry bumps the major, or the minor while the version starts with 0; otherwise the minor, or the patch for fixes alone.

2. **Rename and stamp.** `# Upcoming` becomes `# v<version>`, the `version:` key of both skills' frontmatter becomes the same number, and the install command of the readme names the version. One commit: "Release v<version>".

3. **Land and push.** The gate, the landing by the usual rules, then the push: the push is part of the task. Continuous integration runs the gate, checks the stamps, tags `v<version>` and publishes the GitHub release from the section's body. A `-rc` suffix publishes a release candidate, and a repeated push re-publishes it.

Done when the tag and the GitHub release exist on the repository of the method.
