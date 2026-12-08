---
tags: [claims]
settled: 2026-12-08
---

# A change of sense retracts the old claim and writes the new one in one commit

## Rationale

Changing the sense of a claim makes it a different claim. The old file is retracted and the new one written in the same commit, whose message says what changed and why ([a-change-of-sense-is-one-commit-whose-message-says-what-changed-and-why](a-change-of-sense-is-one-commit-whose-message-says-what-changed-and-why.md)). Git history is the record of the old position and of the reasons it fell. The replaced position stands among the successor's rejected alternatives.

Everything else is an edit in place: a correction or a clarification that keeps the claim, with the amendment dated in the text; a fact correction, with its fresh evidence in the body; a mechanical move or a rename. None of these changes the sense, so none of them is a new claim.

A retraction is the maintainer's alone when the claim is a decision or a spec. Facts carrying fresh evidence and autodecisions carrying a new argument are any session's to change. The maintainer changes anything freely.

## Rejected alternatives

- **Edit in place with no supersession.** Sound while a title was free to drift from its file, and unsound under files named after their claim: an in-place change of sense makes the listing lie.
- **A status field or a superseded-by pointer on the old file.** A flag that silently becomes a lie; the old file is deleted instead.
- **A successor that doubles as an obituary.** Prose explaining why the old position fell duplicates git by hand.
- **A retraction line on the successor, naming the file it replaces.** It repeats the commit message in a place only git can verify, and ties a live claim to the name of a deleted file.
- **Grilling for every change.** Ceremony for observations and mechanical edits trains sessions to route around the rule.
