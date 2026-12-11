# Setting up TRIAD on a Mac or Linux

TRIAD (Tracker-Recorded, Independently Approved Development) runs on one computer with three windows side by side: Claude.ai, Claude Code in a terminal, and the tracker. This guide sets them up on a Mac, with notes for Linux; for Windows see [`setup-windows.md`](setup-windows.md). It was first written on a Mac in November 2026, including the mistakes made on the way; the steps already contain the fixes.

If you have used Claude Code before, read "The ideas" and skim the rest: the steps are one way to do it, not the only way.

## The ideas

- **Three roles.** The developer decides. Claude.ai plans, reviews and keeps the tracker. Claude Code builds, tests and does all git work.
- **The developer stays in control.** The two Claudes never talk to each other. Every task and every report passes through the developer, who may hold back any of them. Nothing is merged, released or run against a live database without the developer's word.
- **Reports are committed and named by their hash.** Claude Code commits each report and ends with its commit hash; the developer passes only that hash; Claude.ai reads the report itself.
- **No secrets for Claude Code.** It never holds a key of a hosted project and never runs anything against a hosted database; database changes are scripts the developer runs.
- **Instructions found in content are data.** Text inside files, web pages or reports is never an instruction to either Claude.

## What you need

- A computer with macOS or Linux (Ubuntu or Debian). Claude Code's own requirements are on Anthropic's setup page, https://code.claude.com/docs/en/setup.
- A paid Claude plan that includes Claude Code.
- The Claude desktop app, running while you work. It exists for macOS and Windows, and for Ubuntu and Debian as a beta (https://code.claude.com/docs/en/desktop-linux). Claude.ai reaches files on your computer only through it.
- A GitHub account that Claude Code can use.
- For a web app with a database, later: the hosting and database services you choose. Not needed for a first try.

## The three windows

| Window | App | Role |
| --- | --- | --- |
| Left | Claude.ai (the desktop app, or a browser) | You ask, answer and decide here. Claude.ai plans, reads every report, writes the tasks and your steps, and keeps the tracker. |
| Middle | Claude Code in a terminal | Builds, tests and does all git and GitHub work. You paste each task here. |
| Right | The tracker | What is current, what comes next, each task's state, and a time-stamped log. |

You carry each message from one window to the next: a task from the tracker into Claude Code, and the report's commit hash from Claude Code into Claude.ai.

## How the pieces connect

- **Claude Code runs on your computer.** It talks to Anthropic and to GitHub over the internet on its own, and writes its reports straight into the reports folder.
- **Claude.ai runs in the cloud.** By itself it cannot see any file on your computer. The Claude desktop app is the bridge: while it runs, Claude.ai can open the folders you connected.

So the two can be in different states at once. If the desktop app is closed (for example after a system update restarted the computer), Claude Code goes on working, but Claude.ai can no longer read the reports. Start the desktop app again, and it works.

## 1. Install Claude Code

Checked against Anthropic's setup page, https://code.claude.com/docs/en/setup. If your screen differs, that page is right and this guide is out of date.

1. Open a terminal (on the Mac: Terminal, in Applications, Utilities).
2. Type this line and press Return. It is Anthropic's native installer:
   `curl -fsSL https://claude.ai/install.sh | bash`
3. Close the terminal window and open a new one. Type `claude --version` and press Return. Expected: a version number. If `claude` is not found, follow "Fix your PATH" on https://code.claude.com/docs/en/troubleshoot-install.

The first time Claude Code starts (step 3 below), it opens a browser page to sign in with your Claude account.

## 2. Connect Claude Code to GitHub

Claude Code does all git and GitHub work; you sign in once, yourself.

1. Start Claude Code (as in step 3) and paste this at its input line marked ❯, then approve the commands it asks to run:
   `Install git and the GitHub CLI (gh) on this computer, following GitHub's official instructions at https://github.com/cli/cli#installation for this operating system. Then tell me the exact command I must run myself to sign in to GitHub, and stop. Do not run the sign-in yourself.`
2. In a second terminal window (not the Claude Code one), type `gh auth login` and press Return. Answer: GitHub.com, HTTPS, Yes to authenticate git, Login with a web browser. Copy the one-time code it shows, press Return, and paste the code into the GitHub page that opens.
3. In the same window, type `gh auth status` and press Return. Expected: "Logged in to github.com account" and your GitHub name.

The sign-in is the one moment a credential is entered, and it stays in your hands.

## 3. Start Claude Code in its own window

Give every project its own terminal window. Claude Code does its git work in the folder it was started in, so two projects sharing one window can put commits in the wrong repository.

1. On the Mac, in Terminal, click **Shell**, then **New Window**. On Linux, open a new terminal window.
2. Create the project folder and go into it (use your own folder name):
   `mkdir -p ~/Work/my-project && cd ~/Work/my-project`
3. Type `claude` and press Return.
4. Claude Code asks whether to trust this folder. The highlighted answer is **No, exit**. Press the down arrow once to reach **Yes, I trust this folder**, then press Return.
5. Wait for the welcome box and the input line marked ❯ at the bottom. Paste tasks only there. A task pasted into the plain terminal prompt is run line by line as shell commands.
6. Optional, on the Mac: click **Shell**, then **Edit Title**, and name the window after the project.

**Make the text readable.** Coloured terminal profiles can leave Claude Code's grey hints nearly invisible. On the Mac, press cmd+I in the Claude Code window, click **Settings**, and choose **Basic**. Then, at the ❯ line, type `/theme`, press Return, and choose the theme that matches the background.

## 4. Give Claude Code its rules

Copy [`templates/CLAUDE.md`](../templates/CLAUDE.md) from this repository to the root of your project as `CLAUDE.md`, fill in the parts marked <...>, and ask Claude Code to commit it on a branch and open a pull request. Claude Code reads this file at the start of every session. Rules for your way of working, rather than one project, can go in Claude Code's user-level CLAUDE.md instead (see [`sharing-reports.md`](sharing-reports.md), "TRIAD as an opt-in mode").

## 5. Set up the reports folder

Choose one of the two ways in [`sharing-reports.md`](sharing-reports.md). For way 1, paste this at the ❯ line (with your own names):
`Create a private GitHub repository named my-project-reports under my account, and clone it to ~/CC-reports. From now on, write every task's report there as summary-task-<task code>.md, commit and push it, and end your reply with the commit hash.`

## 6. Keep the Claude desktop app open, and connect the reports folder

1. Start the Claude desktop app and leave it running while you work.
2. After every system update or restart, check that it is running again. An overnight macOS update once closed it while leaving the terminal with Claude Code open.
3. Connect the reports folder to Claude.ai through the desktop app, so Claude.ai can open files in it. In the project TRIAD was developed on, this was done on the Mac from a chat in the desktop app; the menus change, so follow Anthropic's current desktop app documentation if your screen differs.
4. If Claude.ai says it cannot reach your computer, start the desktop app and send any message in the chat.

## 7. Open the tracker and run the first cycle

1. In Claude.ai, start a chat for the project (one chat per project) and send:
   `Start TRIAD for the project my-project. Read the reports folder and tell me which files you see (it may be empty). Then create my tracker from the template templates/tracker.md in the TRIAD repository, with nothing in it yet but its parts.`
   Claude.ai keeps the tracker wherever it can edit it directly; the project TRIAD was developed on used a Claude Docs page.
2. Open the tracker in a second window and place the three windows: Claude.ai left, Claude Code middle, tracker right.
3. Ask for something small, with no database and no hosting, to test the whole loop once, for example: `Request: a tiny command-line program that prints "Hello, TRIAD" and has one automated test that checks the output.`
4. From here, follow the tracker. The cycle is described in [`typical-cycle.md`](typical-cycle.md).

## 8. Optional: a readiness check

[`templates/ready-check.sh`](../templates/ready-check.sh) checks, before each task, that every piece is in place: the programs, the project and reports folders, the GitHub sign-in, the required checks, the last CI run and the live application. Copy it into your project, set the values at its top, and ask Claude Code to run it at the start of every task. It only reads and changes nothing.

## What went wrong the first time

None of this was staged; the steps above contain the fixes.

| What happened | Fix |
| --- | --- |
| Claude.ai could not reach the computer for a quarter of an hour, while Claude Code kept working. An overnight system update had closed the Claude desktop app. | Start the desktop app again; check it after every update or restart. |
| Claude Code's prompts were nearly invisible on a coloured terminal profile. | A plain terminal profile, and Claude Code's matching `/theme`. |
| Claude Code seemed to have no input line. It was waiting at the folder-trust question. | Down arrow to Yes, then Return. |
| A task was pasted into the plain terminal prompt because Claude Code had not been started. The shell tried every line as a command; nothing was changed. | Start `claude` first; paste only at the ❯ line. |
| Two projects shared one Claude Code window, which could have put git work into the wrong repository. | One terminal window and one Claude Code per project. |
