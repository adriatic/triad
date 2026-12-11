# The typical cycle

One cycle turns a request from the developer into a tested change. The developer is the only link between Claude.ai and Claude Code: nothing moves to the next step without the developer, and the developer may stop the cycle at any point.

## The seven steps

1. **Request.** The developer tells Claude.ai what to build. Claude.ai asks the questions only the developer can answer, each with a code and a recommendation; the developer answers.
2. **Task.** Claude.ai writes the task for Claude Code in the tracker, titled with the time it was written, in a block the developer can copy whole (see [`templates/task.md`](../templates/task.md)).
3. **Check and submit.** The developer reads the task, pastes it into Claude Code and tells Claude.ai "submitted" with the task's code, for example "submitted F3". Claude.ai moves the task out of the top of the tracker and logs the time.
4. **Build and report.** Claude Code builds, tests and opens a pull request; it never merges in a build task. It writes its report to the reports folder, commits it, and ends its reply with the report's commit hash (see [`templates/report.md`](../templates/report.md)).
5. **The hash to Claude.ai.** The developer passes that one line to Claude.ai. The developer may also hold a report back: Claude.ai reads a report only after the developer passes it on, and never looks for one on its own.
6. **Review and steps.** Claude.ai reads the report itself, checks it against the task and the repository, reads any code, SQL or settings change line by line, and writes into the tracker the steps the developer must run (each with a code) and the decisions the developer must make (each with a code and a recommendation).
7. **Test and decide.** The developer runs the steps and answers the decisions. Then the cycle starts again: a fix, the next feature, or the merge.

## The merge is its own small cycle

When the change is right, Claude.ai writes the merge evidence in the tracker (see [`templates/merge-evidence.md`](../templates/merge-evidence.md)): the developer's own results, what Claude.ai read and at which commit, and the automatic checks, all at the same head commit. The developer's word "merge" approves that one pull request at that one commit. Claude.ai then writes a merge task naming the same commit; Claude Code checks it, merges, tags and checks the result, and reports as in step 4.

## Reporting results

A step the developer ran is reported with one short line in the chat: the step's code and "done", plus a few words if something looked different. A database check is reported with its one summary line (for example "PASS all 8"), and more only when it refused or failed. When the developer would rather keep a full record, the steps can be copied into a note with each result written under its step, and the note sent to Claude.ai. Claude Code's own automated checks are always the record; what the developer saw by hand counts as a lead.

## What the developer never has to do

- carry the code itself, or read it;
- type git commands or click through GitHub to change anything;
- watch several windows for changes, or search long logs by eye;
- remember where things stand: the top of the tracker says it.
