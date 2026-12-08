---
tags: [claims, format]
settled: 2026-12-08
---

# A claim is one self-contained file named after its claim

## Rationale

The filename is the claim, shortened into a short kebab-case sentence, for example `all-writes-go-through-one-transaction.md`. The title is the same claim in full prose. A claim that does not fit in one short line is probably two claims, and is split.

One file holds one claim, and reads on its own: its rationale explains itself without the session that wrote it, since no reader was in that session. So the listing is the index. `ls facts decisions autodecisions` shows everything a node holds true, chose, or settled on its own, and a session opens only the files a question touches. No separate index exists to maintain.

The folder carries the kind, so there is no kind field: the three kind folders share one file format and differ only in who settles what ([accepted-knowledge-splits-into-facts-decisions-and-autodecisions](accepted-knowledge-splits-into-facts-decisions-and-autodecisions.md)).

After the title, the sections are:

- **`## Rationale`** — why it is true, or why it was chosen. Required on every claim.
- **`## Rejected alternatives`** — what else was considered and why not. Required on decisions and autodecisions.
- **`## Evidence`** — the finding itself: the numbers, the command output, the URL with its date. Required on facts.

Frontmatter sits above the title and carries only what [frontmatter-carries-the-tags-of-a-claim-and-the-date-it-was-settled](frontmatter-carries-the-tags-of-a-claim-and-the-date-it-was-settled.md) admits.

## Rejected alternatives

- **Numeric ids, as filename prefixes or as a field.** An id lets a reference survive a rename, but it makes the listing useless as an index; a name collision is a manual rename, cheaper than an id scheme to maintain.
- **A title free to drift from its filename.** The listing is the index, and a title and a filename that disagree make two entries of one claim.
- **A kind field instead of kind folders.** A field gates nothing, while a folder can be listed, read in order and gated by tool permissions.
- **A second section restating the commitment under the title.** It states the claim twice; the title is what binds.
- **A line freezing what the claim assumes.** It turns a rationale into a field and invites routing by field instead of by reading.
- **The grilling dialogue stored beside the claim.** The claim is the distilled argument; the dialogue adds volume without information.
- **Several claims in one document.** A claim can then no longer be linked, corrected or retracted on its own.
