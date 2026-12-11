<!--
TEMPLATE: a task message (MIT licence).

How it is used:
- Claude.ai writes the task, usually in the tracker, where it can be copied whole.
- The developer reads it, may change it, and pastes it into Claude Code. Then
  the developer tells Claude.ai "submitted <task code>", for example "submitted F3",
  and the time goes into the Event log. A bare "submitted" is not recorded until
  Claude.ai has asked which task.
- A task is self-contained: Claude Code needs nothing else to do it. It quotes
  the developer's decisions, so the reason for each step is on record.
- Replace every <...>, and delete these comment lines.
-->

Task <CODE> (<YYYY-MM-DD h:mm AM/PM>): <what is to be done, in one line>.
Repository <owner/name>, local folder <path to the project folder> on <the machine>.
Run `date` first; take every time stamp from the clock. Never print secret values. No <hosted setting> change, no manual deploy, no SQL on a hosted database, no release. Do not merge.

The developer's decisions: <CODE-D1> <answer> (<time>); <CODE-D2> <answer> (<time>). Background: <why this task exists, in two or three lines, quoting the developer where it helps>.

1. <From main (<commit>), make a branch <branch-name>. Find ...>
2. <What to build or change, with the rules it must keep:>
   - <a rule>;
   - <what must not change>.
3. <Tests: which unit tests, which end-to-end tests, and what each shows.>
4. <Push the branch, open a pull request, and wait for all required checks. Check <what> on the preview.>
5. <Run the readiness check and report the result.>
6. Write the report summary-task-<CODE>.md in <the reports folder>: what changed (files and line counts), the tests, the pull request number and head commit, the checks, and any decisions for the developer, each with your recommendation. Commit and push it, and give the commit hash at the end of your reply.
