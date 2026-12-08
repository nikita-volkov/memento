---
tags: [process, commits]
settled: 2026-12-08
---

# A change of sense is one commit whose message says what changed and why

## Rationale

A commit that retracts a claim and writes its successor says in its message what changed and why. The message is the only record of the old position and of the reasons it fell, so it is written for a reader who was not in the session. A fact correction carries its fresh evidence in the body of the fact. A mechanical move or a rename changes no sense and needs no such message.

## Rejected alternatives

- **Commit trailers recording who believed and who accepted a claim.** Acceptance lives in the decision process itself, not in commit metadata, and the kind folders already carry the difference between the maintainer's choices and a session's.
- **A dialog asking before a decision changes.** Tried and dropped: the dialogs interrupted other sessions, and a change to a decision is proposed before it is made.
- **The reasoning kept out of the message and put in the successor file.** It leaves the message without the one thing git is kept for.
