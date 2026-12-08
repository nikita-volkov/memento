[The frontmatter decision](../decisions/frontmatter-carries-the-tags-of-a-claim-and-the-date-it-was-settled.md) writes `settled` once per claim; [the audit decision](../decisions/the-audit-is-invoked-by-the-maintainer-fixes-mechanics-alone-and-reports-the-rest.md) has the audit re-check at most ten old facts. A re-check that confirms corrects nothing, so the date stays — and the fact is on the stale list of every run after it.

For the maintainer: does a re-check that confirms count as fresh evidence, quoted under `## Evidence` with `settled` set to its day, so that the list shrinks?

Recommended: yes. For a fact the date is the day of the evidence it quotes, which the decision already says; "written once" then holds for decisions, autodecisions, specs and untouched facts. Declined, the same facts are re-checked on every run, or the script needs a second date to see a re-check.
