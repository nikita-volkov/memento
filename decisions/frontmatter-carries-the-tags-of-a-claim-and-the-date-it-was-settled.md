---
tags: [claims, format]
settled: 2026-12-08
---

# Frontmatter carries the tags of a claim and the date it was settled

## Rationale

A claim file opens with YAML frontmatter holding two keys, and the title follows it:

    ---
    tags: [working-system, sessions]
    settled: 2026-12-08
    ---

**Tags** name what the claim binds, in a few kebab-case words. The node is already given by placement, so a tag adds only what placement cannot say: a sub-area inside the node, or a module the claim reaches beyond its own node. A tag that wants a bracketed qualification is a sign the claim lives in the wrong node.

**The settled date** says when the claim was settled in its present kind. For a fact it is the day its quoted evidence was taken; for a decision or a spec, the day the maintainer agreed; for an autodecision, the day a session settled it. It is written once per claim. A clarification that keeps the claim is dated in the text and leaves the field alone. A change of sense is a new file with a new date. On promotion from autodecision to decision the field becomes the day of the maintainer's acceptance. So the field cannot go stale.

A fact is the one exception. Its date is the day of the newest evidence it quotes, so it moves when the fact is corrected or re-checked: a re-check by the audit quotes what it found under `## Evidence`, whether or not the finding changed, and sets the field to that day. Without this, a confirmed fact would sit on the stale list of every run after it. (Added on 2026-12-08, the day of the decision: the re-check of old facts left this case open, and the maintainer settled it at the review of the skills.)

The date earns its place twice. It makes a claim self-contained in time once it leaves its repository — cited in a skill, pasted into a prompt, compared with a copy elsewhere — where the reach of git stops. And it lets a script see age: which facts are old enough to re-check, which specs have sat open too long.

Frontmatter is a syntax, not a licence. Each key is admitted on its own, by the test every field of the format passes: it must carry something that neither placement nor git already carries, and it must not assert a state that can rot. Two keys pass.

## Rejected alternatives

- **No frontmatter.** Tags sit in the body and a fact's date sits in its prose. Both are metadata already, and a script cannot see the age of a fact it must first parse.
- **A description field feeding a generated index.** It adds a generated artifact and loses the property that the listing is the index.
- **A kind field.** The folder already carries the kind.
- **A status field.** It asserts nowness, carries no age, and silently becomes a lie.
- **An acceptance stamp or a session id.** Acceptance lives in the decision process, git records who changed what and when, and a session leaves no record of itself.
- **A title field.** The filename is the claim; a second copy drifts.
- **A pointer to the file a claim supersedes.** The old file is deleted when its sense changes ([a-change-of-sense-retracts-the-old-claim-and-writes-the-new-one-in-one-commit](a-change-of-sense-retracts-the-old-claim-and-writes-the-new-one-in-one-commit.md)).
- **Frontmatter as the home of all metadata, a task's dependencies included.** A task is not a claim; its `Depends:` line is settled where tasks are.
- **Three date keys, one for each kind.** The folder already says which kind a claim is, so one key reads the same everywhere and a comparison of dates has one thing to compare.
- **A date that never moves, a confirmed re-check included.** The fact stays on the stale list of every run and the same ten are re-checked each time, or the script needs a second date to see a re-check.
