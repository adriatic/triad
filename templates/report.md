<!--
TEMPLATE: a report from Claude Code (MIT licence).

How it is used:
- Claude Code writes one report for every task, named summary-task-<CODE>.md,
  in the reports folder (a private reports repository, or a local git
  repository both Claudes can reach). It commits and pushes it, and the last
  line of its reply is the report's commit hash.
- The developer gives Claude.ai only that hash. Claude.ai reads the report
  itself and checks it against the task.
- Results come first, in plain words. A step that was skipped, or a check that
  failed, is said plainly, with what was seen.
- Replace every <...>, and delete these comment lines.
-->

# Task <CODE>: <short name>

Task given <YYYY-MM-DD h:mm AM/PM>. Work ran from <h:mm> to <h:mm>, by the clock.

## Results

- **<The main result>:** <for example "pull request #12, head commit abc1234, not merged; all required checks pass">.
- **What changed:** <in a few lines, or a table: file, lines, what>.
- **Tests:** <which tests were added, what each shows, and the local and CI results>.
- **Checks:** <each required check and its result; the preview; the readiness check>.
- **Not done, or not as asked:** <anything skipped or changed from the task, and why; or "nothing">.
- **What was not changed:** <for example "no setting change, no SQL on a hosted database, no deploy">.

## Steps for the developer

Numbered, each one complete on its own: where to click or what to type, and what should be seen.

1. <Review pull request #12: <address>.>
2. <...>

Or: "None."

## Decisions for the developer

One per question only the developer can answer. Each has a code, the choices, and a recommendation with its reason.

**<CODE>-D1: <the question in a few words>.** <What was found, and why it needs a decision.>

Your decision: <(a) ... or (b) ...>?

Recommendation: <(a)>, because <reason>.

Or: "None."
