---
tags: [audit]
settled: 2026-12-08
---

# The audit script

The deterministic layer of the mechanics pass: a script, `check.sh`, beside the audit skill. It prints one finding for every drift that a rule made mechanical, and touches nothing. The playbook beside it decides what each finding deserves; the script only finds. It follows [the-audit-is-invoked-by-the-maintainer-fixes-mechanics-alone-and-reports-the-rest](../decisions/the-audit-is-invoked-by-the-maintainer-fixes-mechanics-alone-and-reports-the-rest.md), [the-audit-deletes-a-task-only-on-proof-of-completion-and-lists-what-is-old](../decisions/the-audit-deletes-a-task-only-on-proof-of-completion-and-lists-what-is-old.md) and the formats of claims, specs and tasks.

## Where it runs

From anywhere inside a git repository: it changes to the root of the repository and reads only what git tracks, so local material that was never committed is never reported. `--no-urls` skips the network. It exits 0 once it has run, with findings or without, and non-zero when it could not run.

It is written for bash 3.2, the shell macOS ships, without `mapfile` and without associative arrays. It needs git, the standard text tools and, for URL liveness, curl. Filenames are assumed free of spaces, as kebab-case names are.

## What it looks at

| term | means |
|---|---|
| kind folder | a directory named `facts`, `decisions`, `autodecisions`, `specs` or `tasks`, at any depth |
| claim | a tracked markdown file directly inside `facts/`, `decisions/` or `autodecisions/` |
| spec | a tracked markdown file directly inside `specs/` |
| task | a tracked markdown file directly inside `tasks/` |
| produced skill | a skill folder under `.agents/skills/` holding a file named `decisions-projected.md`, and not named in the lock file |
| lock file | `skills-lock.json` at the root, written by the installer of skills: the skills it installed into this repository, by name |

A kind folder that does not exist is an empty one.

## How it reads frontmatter

The frontmatter is the block between a `---` on the first line and the next `---`. The script reads two keys, `tags` and `settled`, line by line. It holds no YAML parser, which is why tags are a bracketed list on one line and the date is `YYYY-MM-DD`.

## The checks

Each finding has a code, and the playbook says what the audit does with it:

| code | means | disposition |
|---|---|---|
| `missing-frontmatter` | a claim or a spec does not open with frontmatter | fix |
| `frontmatter-extra-key` | a key other than `tags` or `settled` | read, then fix |
| `missing-tags` | no `tags` key | fix |
| `tags-format` | a tag that is not kebab-case; the detail lists them | fix |
| `missing-settled` | no `settled` key on a claim, or on a spec whose open questions read "None." | read |
| `settled-format` | a date not shaped `YYYY-MM-DD`, or later than today | fix |
| `legacy-tags-line` | a `Tags:` line left in the body | fix |
| `missing-title` | no level-one heading | fix |
| `title-mismatch` | fewer than half the words of the filename appear in the title | a loose guess: confirm by reading, then fix |
| `filename-case` | a filename that is not kebab-case | fix |
| `missing-section` | a required section absent: `## Rationale` on a claim; `## Rejected alternatives` on a decision or autodecision; `## Evidence` on a fact; `## Open questions` on a spec, which is also missing when its body is empty | fix |
| `nested-in-kind` | a claim, a spec or a task inside a subfolder of a kind folder | move it up |
| `stray-document` | a tracked markdown file that is none of these: a claim, a spec, a task, under a dot-directory (`.agents/` among them), under `code/`, a constitution, a readme, a licence or a changelog (`AGENTS.md`, `CLAUDE.md`, `README.md`, `CHANGELOG.md`, `LICENSE.md`) | report: its content is the maintainer's |
| `duplicate-claim-name` | two live claims share a filename | a contradiction: report |
| `duplicate-task` | two live tasks share a filename | read both; delete the stale copy only on proof of completion |
| `depends-legacy` | a `Depends:` line holding a dash | fix: delete the line |
| `depends-prose` | a `Depends:` line that is not a clean list of slugs, reported once with the line | read, then fix |
| `depends-unknown` | a kebab token that names no live task and that git never showed as a task | a typo with one evident target is fixed; anything else is reported |
| `spec-settled-but-open` | `settled` is set and `## Open questions` lists items | report |
| `spec-stale` | `settled` is absent, the open questions list items, and no commit touched the file for ninety days | raise "revise or retire" |
| `task-stale` | no commit touched the task for ninety days | list for the maintainer |
| `fact-stale` | `settled` is a year ago or earlier | list: candidates for the ten re-checks at most |
| `broken-md-link` | a relative link to a `.md` file that does not exist, once per link and file | fix when the successor is unambiguous; report when the target simply vanished |
| `dead-url`, `url-unreachable` | a URL in a claim or a spec, outside code and asked as a browser asks, answers 4xx, or anything else | re-check by hand before declaring death; a confirmed-dead URL in the evidence of a fact means re-run the evidence and correct the fact |
| `citation-unknown` | a slug in `decisions-projected.md` names no decision or autodecision | fix |
| `decision-uncited` | a decision or autodecision listed by no produced skill | write the missing instruction, or the missing citation, in the same commit as the decision that caused it |

`decision-uncited` is reported only once at least one produced skill exists in the repository.

Amended on 2026-12-08, in the commit that writes the script, on two points the first record left open: a dot-directory other than `.agents/` is the project's own as much as `.agents/` is, and an empty open-questions section counts as a missing one, because an accepted spec reads "None." there.

Amended on the same day, after running the script on three repositories that predate the format and on the repository of the method, on five points the first record got wrong: a licence is the project's own wherever it lies, a vendored package's included; a spec is named within its node, so only claims are checked for a shared filename; a `Depends:` line that is not a clean list of slugs is one finding carrying the line, not one finding per word; a link repeated in a file is reported once; and a file no commit has named yet is new, not stale.

Amended on 2026-12-25, on the maintainer's word: the list of the decisions a skill projects left its `SKILL.md` for a file of its own, `decisions-projected.md`, and the script knows a produced skill by that file.

Amended on 2026-12-25, on the maintainer's word: a fact is listed as old at a year, where it was at ninety days.

Amended on 2026-12-25, on the maintainer's word: the URL check asks as a browser asks, and reads no URL inside code, a fenced block or a span between backticks. Quoted evidence is a record of what was seen, not a link the tree leans on; and of 13 addresses the check reported on 2026-12-08, 12 were alive.

Amended on 2026-12-29, on the maintainer's word: the skills of the method are installed into the repository that adopts them, and a skill the lock file of the installer names is left out of the projection check.

## Age

Three months for a task and an open spec, a year for a fact, each read from its own place. The last touch of a task or a spec is the newest commit naming its path, gathered in one pass over the last ninety days of history. A tracked file that no commit has added yet is new, and so counts as touched: the gate runs before the commit that would name it. The age of a fact is its `settled` date. The script lists and nothing more: it deletes nothing and re-checks nothing.

## The projection check

A produced skill declares itself by the file `decisions-projected.md` beside its `SKILL.md`, and nothing else does. A skill written by hand for the own work of a repository has no such section and is not examined. A skill the lock file names is an installed copy of the method and no projection of this repository: its list is not read, and its presence alone does not turn the second direction on. The check runs in two directions. A listed slug must be the stem of a file in `decisions/` or `autodecisions/` at any depth. Once at least one produced skill exists, every file in those folders must be listed by at least one of them.

## Output

One finding per line: `CODE<TAB>file<TAB>detail`, the detail empty where there is nothing to say. No order is promised. No file is written.

## What it does not do

It judges nothing. It cannot see a contradiction, tell a provably finished task from a parked one, or say whether an instruction in a skill still means what its decision says; those belong to the reading passes. It changes nothing: every fix is the audit's, made and committed after triage.

## Open questions

None. The four this spec carried were closed in the design session of 2026-12-08, and their answers are the sections above: what counts as a stray (documents only), how a produced skill is recognised (by its own section), what replaces the idle-spec check (two reports), and which ages the script lists (tasks, facts and open specs).
