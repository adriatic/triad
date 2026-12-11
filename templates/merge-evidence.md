<!--
TEMPLATE: merge evidence (MIT licence).

How it is used:
- Before a pull request is merged, Claude.ai writes this section in the tracker,
  under a title naming the pull request, its head commit and the time, for
  example "Merge evidence: pull request #12 at abc1234 (2026-01-15 3:40 PM)".
- It brings together what shows the change is right: the developer's own
  results, Claude.ai's review, and the automatic checks, all at the same head
  commit. If the head commit changes, the evidence is written again.
- Only then does the developer decide, and the merge task names the same head
  commit (for example with `gh pr merge --match-head-commit <sha>`), so what is
  merged is exactly what was checked.
- Replace every <...>, and delete these comment lines.
-->

## Merge evidence: pull request #<N> at <short sha> (<YYYY-MM-DD h:mm AM/PM>)

**The developer's own results.** <The test steps the developer ran in the real application, for example "<CODE>-1 to <CODE>-12: all as expected; <CODE>-7 failed once because of the test setup and passed when repeated">. Where the full results are: <the note or file, with its date>.

**Claude.ai's review.**
- Read: <the report summary-task-<CODE>.md at commit <hash>; the pull request's diff at head <sha>; the files <list>>.
- Checked against the task: <done as asked, or what differs and why that is acceptable>.
- Found: <problems found and how they were fixed; or "none">.

**The automatic checks** at head <sha>: <each required check and its result, for example "lint, typecheck, unit, db, e2e: pass; preview deployment: success">. Merge state: <clean / blocked, and why>.

**Open decisions:** <codes still unanswered; there must be none before merging>.

**Decision.** <The developer's word, with its time: for example "Merge (2026-01-15 3:45 PM)", or "Not yet: ...">.
