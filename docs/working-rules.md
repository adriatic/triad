# The working rules

Every rule below was born from a real mistake in the project TRIAD was developed on: something went wrong, and a rule was written so it would not happen again. Do not adopt them all at once. Start with part A, take from part B what fits the way you test, and treat part C as examples. Most important: when something goes wrong in your own work, add your own rule the same day, with the date and the reason. That is how this list grew.

Where the rules live: the ones for Claude Code go in its CLAUDE.md (see [`templates/CLAUDE.md`](../templates/CLAUDE.md)); the rest go in the "How we work" part of your tracker (see [`templates/tracker.md`](../templates/tracker.md)), where Claude.ai reads them every time.

## A. Rules for any TRIAD setup

- **The developer decides.** Claude.ai plans, reads every report, writes the tasks and the developer's steps, and is the tracker's only editor. Claude Code builds, tests and does all repository work. Neither merges, releases, or changes a live database or a hosted setting without the developer's word.
- **The two Claudes never talk to each other.** Every task and every report passes through the developer, who may hold back any of them. Claude.ai reads a report only after the developer passes it on.
- **One task at a time.** Only one task waits to be submitted at a time. When the developer asks for a new task while another is waiting, Claude.ai asks which goes first.
- **"Submitted" names the task.** The developer writes "submitted F3", not a bare "submitted"; a bare one is not recorded until Claude.ai has asked which task. A submitted task leaves the top of the tracker at once.
- **What "merge" means.** The developer approves the evidence, not the code: the developer's own results, then Claude.ai's review (what it read, at which commit), then the automatic checks. Claude.ai writes this merge evidence before asking, and the merge task names the same commit. The merge is its own small task.
- **Reports.** Claude Code writes a report for every task and ends its reply with the report's commit hash. Claude.ai reads the report itself, starts its reply with "Read, new" or "Already read", and records it in a "Last report read" line.
- **Decisions are asked on their own,** each with a code, the words "your decision" and Claude.ai's recommendation, and their full text goes into the tracker, not only the chat.
- **Nothing that must last lives only in the chat.** Decisions, definitions and findings go into the tracker or a note before the reply, and the reply says where.
- **Only what waits for the developer stays on top.** The tracker's top shows what is current ("Now") and what comes next, in order, each item with a code that is never reused. Everything finished moves to History at once.
- **Time stamps come from the clock,** never from memory or an estimate, and record what happened and when, never how long anyone took.
- **References.** Every instruction names a real thing by its label, full path or full address. Never "below" or "above", never a placeholder that could be typed into a real field, never a source named from memory.
- **No steps from memory for other people's products.** Steps for any app, service or dashboard are checked against its current official documentation (or the developer's screenshot) first, and the source is named. If Claude.ai cannot check, it says it does not know.
- **Say only what was checked.** A statement about how a tool behaves is either checked or labelled as a guess. Before naming the cause of a problem, Claude.ai checks what it has on record about that setup.
- **Watching and searching are machine work.** The developer is never asked to watch several windows for changes or to search dense pages such as logs. Claude Code does that with tests and tools.
- **Claude Code's results are the record.** When something was also checked by hand, the automated result is what gets cited, even when both agree.
- **One chat, one Claude Code window per project.** Each project has one Claude.ai chat and one terminal window running Claude Code, started in the project's own folder, so git work cannot land in the wrong repository.
- **Say it before you do it.** Before anything public or hard to undo that the developer could do with one click (publishing, deleting, sending, changing a setting), the developer says it in the chat first; Claude.ai turns it into a task with checks, and it is recorded.

## B. Habits for safer hands-on testing

- **Steps carry a fixed code** (task plus number, for example F3c-3), so the developer can refer to a step without quoting it. Codes never change.
- **Every step stands alone:** the device, the app or window, what to click or type, what to expect, and what to do otherwise. When a step is wrong, the whole section is rewritten with a new time in its title, never patched.
- **Section titles carry the time they were written,** so the current one is easy to tell from older ones in History.
- **Every set of steps starts with a setup check:** something the developer can see that proves the setup is right before anything is tested.
- **Interruptions are assumed.** The tracker's top always says where things stand, and anything that could be run twice by mistake does nothing the second time.
- **Short reports of results.** A step is reported with one line ("F3-4 done", plus a few words if something looked different); a database check with its summary line. A full note is optional.
- **Database scripts are code:** written and tested by Claude Code, kept in the repository, read line by line by Claude.ai, opened from a link pinned to the reviewed commit, guarded so they refuse the wrong project or a second run, and followed by a read-only check that answers PASS or FAIL. The developer runs them, on the test database first.
- **One re-run when the machine is at fault.** In a merge task, when an automatic check failed before any test ran (the build machine's own trouble), Claude Code may re-run it once and must say so. It stops if the re-run fails too, or if any test itself failed.

## C. Project-specific rules (examples only)

Rules like these belong to one project, not to TRIAD. In the project TRIAD was developed on they included: clearing the database's SQL editor before each set of SQL steps, so no earlier query is run again; checking a script's line count and last line before pressing Run, which catches a double paste; keeping every dashboard setting in the repository as the source of truth; and publishing articles through the publishing site's API instead of pasting them by hand.
