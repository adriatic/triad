# TRIAD: one human, two Claudes

TRIAD (Tracker-Recorded, Independently Approved Development) is a way of building software with two Claudes and one human, in which **the human stays in control of every step**. Claude.ai plans and reviews, Claude Code builds, and nothing is merged or reaches a live database without the developer's word.

## The three roles

- **The developer decides.** You choose what is built, answer every question the Claudes ask, test what was built and say when something is merged or released. You are the only one who can say "merge".
- **Claude.ai plans, reviews and keeps the tracker.** It turns your request into a task for Claude Code, reads each report itself, checks it against the task, writes the test steps and sets out the decisions you need to make, each with a recommendation. It keeps the tracker: one page that holds every task, report, review, decision and a time-stamped log.
- **Claude Code builds, tests and does all the git work.** It works in your project folder: it writes the code and the tests, opens a pull request, waits for the checks, and writes a report for every task. Its last line is the commit hash of that report.

## The key benefit: you stay in control

The two Claudes never talk to each other. Every task and every report passes through your hands: you read the task before you paste it into Claude Code, and you give Claude.ai the report's hash, so it reads the report itself instead of a summary. Nothing passes between them, is merged or reaches a live database without your word. You may hold back any task or report, and Claude.ai reads a report only after you pass it on: it never looks for one on its own.

One Claude checks the other: Claude.ai did not write the code, so it can review it. And because the tracker remembers everything, a failed step or a night's sleep costs nothing: the next cycle starts where the last one ended.

## The cycle in seven steps

1. **Request.** You write one line, for example "Let's start the next item." Claude.ai finds it in the tracker and asks any question only you can answer.
2. **Task.** Claude.ai writes the task for Claude Code: where to start, what to build, what must not change, which tests to write and what the report must contain.
3. **Check and submit.** You read the task, paste it into Claude Code and tell Claude.ai "submitted" with the task's code, for example "submitted F3". A bare "submitted" is not recorded until Claude.ai has asked which task.
4. **Build and report.** Claude Code builds, tests, opens a pull request and writes a report. Its last line is the report's commit hash.
5. **The hash to Claude.ai.** You paste that one line into Claude.ai. Nothing else.
6. **Review and test steps.** Claude.ai reads the report, checks it against the task, writes numbered test steps and sets out your decisions, each with its recommendation.
7. **Test and decide.** You run the steps in the real application, write down what you saw, and answer the decisions. Then the cycle starts again: a fix, a merge, or the next feature.

## Read more

The articles (dev.to series "TRIAD: one human, two Claudes"):

- [One human, two Claudes, and very few mistakes](https://dev.to/adriatic/one-human-two-claudes-and-very-few-mistakes-2i9b): why TRIAD works.
- [TRIAD setup](https://dev.to/adriatic/triad-setup-4hg1): how to set it up.
- [Application development cycle with TRIAD](https://dev.to/adriatic/application-development-cycle-with-triad-10c1): one real cycle in seven steps.
- [Application development cycle with TRIAD: on screen](https://dev.to/adriatic/application-development-cycle-with-triad-on-screen-7pi): the same cycle, screenshot by screenshot.

The worked example:

- [Feedbox](https://github.com/adriatic/triad-feedbox), an open-source feedback and roadmap board built entirely with TRIAD. Its pull requests show the cycle at work.
- Feedbox is developed with Feedbox: its ideas and roadmap, including ideas for TRIAD, are on its own board at [https://feedbox.pactresearch.net](https://feedbox.pactresearch.net).

## What is in this repository

| Path | What it is |
|---|---|
| `docs/setup.md` | Setting up TRIAD on a Mac or Linux: the three windows, Claude Code, GitHub, the reports folder and the first cycle. |
| `docs/setup-windows.md` | Setting up TRIAD on Windows with WSL 2, step by step. |
| `docs/typical-cycle.md` | The typical cycle in seven steps, and the merge as its own small cycle. |
| `docs/working-rules.md` | The working rules, each born from a real mistake: for any setup, for hands-on testing, and project-specific examples. |
| `docs/sharing-reports.md` | Two ways for the two Claudes to share reports: a private reports repository, or a local git repository. |
| `templates/tracker.md` | The tracker: Now, Coming next, Last report read, Current task, Task register, How we work, and a History part with the Event log. |
| `templates/task.md` | A task message from Claude.ai to Claude Code. |
| `templates/report.md` | A report from Claude Code, with steps and decisions for the developer. |
| `templates/merge-evidence.md` | What is on record before a pull request is merged. |
| `templates/CLAUDE.md` | Working rules for Claude Code in a new project. |
| `templates/ready-check.sh` | An example script that checks whether a project is ready for the next task. |
| `CONTRIBUTING.md` | How to send ideas, questions and fixes. |
| `CODE_OF_CONDUCT.md` | The Contributor Covenant 2.1. |

## Licences

- The templates and scripts are under the MIT licence: see [LICENSE](LICENSE).
- The guides in `docs/` and this README are under Creative Commons Attribution 4.0 (CC BY 4.0): see [LICENSE-docs](LICENSE-docs). You may reuse and adapt them, with credit.

## Feedback

Ideas and questions go to [GitHub Discussions](https://github.com/adriatic/triad/discussions), and defects in the guides or templates to [Issues](https://github.com/adriatic/triad/issues). Pull requests are welcome; see [CONTRIBUTING.md](CONTRIBUTING.md).
