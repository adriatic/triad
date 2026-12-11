<!--
TEMPLATE: the tracker (MIT licence).

How it is used:
- The tracker is the one page that remembers everything: what is being done now,
  what comes next, every task, every report read, and a time-stamped log.
- Claude.ai is the tracker's only editor: it keeps it up to date after every
  exchange. The developer reads it and asks Claude.ai for any change. A new
  chat, or a new day, starts by reading it.
- Copy this file into the tool you like: a Markdown file in your notes, a shared
  document, a wiki page. The Feedbox project kept it as a Claude Docs page that
  Claude.ai could edit directly. What matters is that Claude.ai can read and
  update it, and that you can see it.
- Replace every <...> with your own text, and delete these comment lines.
-->

# <Project name> tracker

Updated <YYYY-MM-DD h:mm AM/PM> by Claude.ai: <what changed, in one line>.

## Now

What is being worked on at this moment. Usually one item; never more than a few.

- **W1. <Short name>** (<task code, for example F3>): <where it stands, for example "task sent 2:05 PM; waiting for Claude Code's report">.
- **W2. <Short name>** (<task code>): <where it stands>.

## Coming next

In order: the first item is the next one started. Claude.ai reorders it on the developer's word.

1. **U1. <Short name>:** <what it is and why, in one or two lines>.
2. **U2. <Short name>:** <...>.
3. **U3. <Short name>:** <...>.

## Last report read

- **Task:** <task code and name>
- **Report:** <file name>, commit <hash>, read by Claude.ai at <time>
- **Result:** <one line: done as asked, or what is missing>
- **Open decisions:** <codes, for example F3-D1, F3-D2; or "none">

## Current task

The task waiting to be submitted, in a block the developer can copy whole (see task.md). Empty when no task waits. When the developer writes "submitted <task code>", Claude.ai moves it to History and logs the time.

### <F3> (<YYYY-MM-DD h:mm AM/PM>)

```text
<the whole task message>
```

## Task register

One row per task, newest first. A task's code is used everywhere: in the task, the branch, the pull request, the report and the log.

| Task | Name | Sent | Report (commit) | Pull request | State |
|---|---|---|---|---|---|
| <F3> | <Database> | <YYYY-MM-DD h:mm> | <hash> | <#2> | <merged / in review / waiting for the developer's tests> |

## How we work

The rules both Claudes follow. Change them whenever a cycle teaches you something; each change gets a line in the Event log.

1. **The developer decides.** Neither Claude merges, releases, or changes a live database or a hosted setting without the developer's word, given in the task.
2. **The two Claudes never talk to each other.** Every task and every report passes through the developer, who may hold back any of them. Claude.ai reads a report only after the developer passes it on; it never looks for one on its own.
3. **Every task is written down before it is sent.** It says where to start, what to do, what must not change, the tests, and the report to write (see task.md).
4. **Every task ends with a report**, committed by Claude Code; its last line is the report's commit hash (see report.md).
5. **Claude.ai reads the report itself, from the hash**, and checks it against the task before writing test steps or a review.
6. **Questions come before code.** A choice only the developer can make is asked first, with a recommendation.
7. **Every decision has a code and a recommendation**, and the developer's answer is recorded here with its time.
8. **Time stamps come from the clock**, never from memory.
9. **Nothing is merged without merge evidence** (see merge-evidence.md).
10. **Secrets stay out:** no keys, tokens or passwords in tasks, reports, the tracker or the repository.
11. **One task at a time.** Only one task waits to be submitted at a time. When the developer asks for a new task while another is waiting, Claude.ai asks which goes first.

---

# History

Kept apart from the parts above so the top of the tracker stays short. Move older rows to a monthly archive when this table grows long.

## Event log

Newest first. One row per exchange: every task sent, report read, decision taken and rule changed.

| When | Who | What |
|---|---|---|
| <YYYY-MM-DD h:mm AM/PM> | <Developer> | <Decided F3-D1 (a): ...> |
| <YYYY-MM-DD h:mm AM/PM> | <Claude.ai> | <Read the F3 report (commit abc1234): all six checks green, two decisions for the developer> |
| <YYYY-MM-DD h:mm AM/PM> | <Claude Code> | <F3 report pushed, commit abc1234; pull request #2> |
| <YYYY-MM-DD h:mm AM/PM> | <Developer> | <Submitted task F3 to Claude Code> |
