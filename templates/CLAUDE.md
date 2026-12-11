<!--
TEMPLATE: CLAUDE.md for a new project (MIT licence).

How it is used:
- Put this file at the root of your project, as CLAUDE.md. Claude Code reads it
  at the start of every session, so these rules hold in every task.
- Rules that belong to your way of working, not to one project (for example
  "a report for each task"), can also go in Claude Code's global CLAUDE.md in
  your home folder, so every project gets them.
- Write here only what the repository cannot show; Claude Code reads the code,
  the README and package files itself.
- Replace every <...>, and delete these comment lines.
-->

# CLAUDE.md: working rules for Claude Code in this repository

This project is built with TRIAD: the developer decides, Claude.ai plans and reviews, and Claude Code builds. Tasks come from the developer, written by Claude.ai. The developer is the only one who can say "merge".

## Where things are

- Project folder: `<path to the project folder>`
- Repository: `<owner/name>`; the main branch is `main`
- Reports folder: `<path>`, the working copy of the reports repository `<owner/name>` (or a local git repository)

## Git and GitHub: Claude Code does all of it

- Claude Code does all git work: branches, commits, pushes, pull requests, and merges when a task says so. The developer does not type git commands.
- Before any git command, check that `git rev-parse --show-toplevel` prints the project folder.
- Every change goes on a branch and through a pull request. Never push to `main` directly.
- **Never merge in a build task.** A merge happens only in a merge task, which names the approved head commit; merge with `--match-head-commit <sha>`.
- <How to push, for example over SSH, and which GitHub account.>

## Hosted databases and secrets

- **Claude Code never holds a hosted database key**: not in a file, not in the shell, not in a commit.
- **Claude Code never runs SQL on a hosted project**, and never applies a migration to it. A local database (for example in Docker) for tests is fine. A change to a hosted database is a script that the developer runs, with a check script that only reads.
- No secrets in the repository or on this computer for this project. `.env*` files are ignored, except an `.env.example` with no values.
- Never print a key, token or password, not even in part.

## Every task

- Run `date` first, and take every time stamp from the clock.
- Do only what the task says. If a step cannot be done, or the task seems wrong, stop and say so in the report; do not guess.
- **Write a report for each task**: `summary-task-<CODE>.md` in the reports folder, with results first, then "Steps for the developer", then "Decisions for the developer", each decision with a recommendation. Commit and push it, and end the reply with its commit hash.
- Report what happened: a failed check, a skipped step or a changed plan is said plainly.
- Every wait (for checks, a deployment, a site) has a time limit.

## Project rules

<Rules specific to this project: the required checks on main, how migrations are written, which tests must pass, where the architecture is described, what must never change.>
