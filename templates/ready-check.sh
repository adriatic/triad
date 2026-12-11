#!/bin/bash
# =============================================================================
# ready-check.sh: is this project ready for the next TRIAD task?  (MIT licence)
#
# TEMPLATE, an example to adapt. How it is used:
# - Copy it into your project (for example as scripts/ready-check.sh), set the
#   values in "YOUR SETTINGS" below, and make it runnable: chmod +x.
# - Claude Code runs it at the end of a task when the task asks, and puts the
#   result in its report. You may run it yourself in a Terminal at any time.
# - Add a check whenever you add a piece to your setup, and remove the ones
#   you do not use (set a setting to "" to skip its check).
#
# It prints one line per check, PASS or FAIL, with what it found; every FAIL
# says what to do. The last line is "READY: all N checks passed." or
# "NOT READY: K of N checks failed." Exit code 0 when ready, 1 otherwise.
#
# It ONLY reads and looks. It changes nothing, installs nothing and signs in
# to nothing. It never prints a key, token or password, and needs none. Every
# network check has a time limit, so it cannot hang.
# =============================================================================

# --- YOUR SETTINGS: every project-specific value is here -------------------------
PROJECT_DIR="$HOME/Work/my-project"          # the project folder, a clone of REPO
REPO="my-account/my-project"                 # the project's GitHub repository, owner/name
MAIN_BRANCH="main"                           # the main branch
REQUIRED_CHECKS="lint typecheck unit e2e"    # checks required on the main branch ("" to skip)
CI_WORKFLOW="ci.yml"                         # the CI workflow file whose latest run on main must pass ("" to skip)
REPORTS_DIR="$HOME/Work/my-project-reports"  # the reports folder, a git working copy
REPORTS_REPO="my-account/my-project-reports" # its GitHub repository ("" for a local-only reports repository)
PROD_URL="https://my-project.example.com"    # the live application's address ("" to skip)
PROD_WORD="My Project"                       # a word the live page must contain
DB_HEALTH_URL=""                             # a hosted database's public health address, asked with no key ("" to skip)
DB_HEALTH_EXPECT="401"                       # the HTTP code that address gives without a key
GH="gh"                                      # the GitHub CLI program
TIMEOUT=10                                   # seconds per network check
# ----------------------------------------------------------------------------------

TOTAL=0
FAILED=0
pass() { TOTAL=$((TOTAL + 1)); printf 'PASS %s: %s\n' "$1" "$2"; }
fail() { TOTAL=$((TOTAL + 1)); FAILED=$((FAILED + 1)); printf 'FAIL %s: %s\n' "$1" "$2"; }
info() { printf 'INFO %s: %s\n' "$1" "$2"; }

# Runs a command, but stops it after $1 seconds.
limited() {
  local seconds="$1"; shift
  "$@" & local pid=$!
  ( sleep "$seconds"; kill "$pid" 2>/dev/null ) & local timer=$!
  wait "$pid" 2>/dev/null; local code=$?
  kill "$timer" 2>/dev/null; wait "$timer" 2>/dev/null
  return "$code"
}
gh_read() { limited "$TIMEOUT" "$GH" "$@" 2>/dev/null; }
http_code() { curl -s -o /dev/null -w '%{http_code}' --max-time "$TIMEOUT" "$1" 2>/dev/null; }

# --- 1. Tools ----------------------------------------------------------------------
for TOOL in git curl claude "$GH"; do
  if command -v "$TOOL" >/dev/null 2>&1; then pass "Program $TOOL" "found at $(command -v "$TOOL")."
  else fail "Program $TOOL" "not found. Install it, then run this check again."; fi
done

# --- 2. Project folder ----------------------------------------------------------------
if [ -d "$PROJECT_DIR/.git" ]; then
  REMOTE=$(git -C "$PROJECT_DIR" remote get-url origin 2>/dev/null)
  case "$REMOTE" in
    *"$REPO"|*"$REPO.git") pass "Project folder" "$PROJECT_DIR is a clone of $REPO." ;;
    *) fail "Project folder" "$PROJECT_DIR's origin is '$REMOTE', not $REPO. Check PROJECT_DIR and REPO." ;;
  esac
  CHANGES=$(git -C "$PROJECT_DIR" status --porcelain 2>/dev/null | wc -l | tr -d ' ')
  info "Working tree" "branch $(git -C "$PROJECT_DIR" branch --show-current 2>/dev/null), $CHANGES uncommitted change(s)."
else
  fail "Project folder" "$PROJECT_DIR is not a git clone. Clone $REPO there, or set PROJECT_DIR."
fi

# --- 3. Reports folder ------------------------------------------------------------------
if [ -d "$REPORTS_DIR/.git" ]; then
  if [ -z "$REPORTS_REPO" ]; then pass "Reports folder" "$REPORTS_DIR is a local git repository."
  elif git -C "$REPORTS_DIR" remote get-url origin 2>/dev/null | grep -q "$REPORTS_REPO"; then
    pass "Reports folder" "$REPORTS_DIR is a clone of $REPORTS_REPO."
  else fail "Reports folder" "$REPORTS_DIR is not a clone of $REPORTS_REPO. Check REPORTS_DIR and REPORTS_REPO."; fi
else
  fail "Reports folder" "$REPORTS_DIR is not a git repository. Make it with git init, or clone the reports repository there."
fi

# --- 4. GitHub sign-in and the repositories ----------------------------------------------
if gh_read auth status >/dev/null; then pass "GitHub sign-in" "the GitHub CLI is signed in."
else fail "GitHub sign-in" "the GitHub CLI is not signed in. Run: $GH auth login"; fi
for R in "$REPO" "$REPORTS_REPO"; do
  [ -n "$R" ] || continue
  if gh_read api "repos/$R" --jq .full_name >/dev/null; then pass "Repository $R" "can be read."
  else fail "Repository $R" "cannot be read. Check its name and that your GitHub account can see it."; fi
done

# --- 5. Required checks on the main branch -------------------------------------------------
if [ -n "$REQUIRED_CHECKS" ]; then
  FOUND=$(gh_read api "repos/$REPO/rules/branches/$MAIN_BRANCH" --jq '.[] | select(.type=="required_status_checks") | .parameters.required_status_checks[].context' | tr '\n' ' ')
  MISSING=""
  for C in $REQUIRED_CHECKS; do case " $FOUND " in *" $C "*) ;; *) MISSING="$MISSING $C" ;; esac; done
  if [ -z "$MISSING" ]; then pass "Required checks on $MAIN_BRANCH" "all required: $REQUIRED_CHECKS."
  else fail "Required checks on $MAIN_BRANCH" "not required:$MISSING. Add them to the branch's ruleset on GitHub."; fi
fi

# --- 6. Latest CI run on the main branch ------------------------------------------------------
if [ -n "$CI_WORKFLOW" ]; then
  RUN=$(gh_read run list --repo "$REPO" --branch "$MAIN_BRANCH" --workflow "$CI_WORKFLOW" --limit 1 --json status,conclusion,headSha --jq '.[0] | "\(.status) \(.conclusion) \(.headSha[0:7])"')
  case "$RUN" in
    "completed success "*) pass "CI on $MAIN_BRANCH" "the latest run passed (commit ${RUN##* })." ;;
    "") fail "CI on $MAIN_BRANCH" "no run of $CI_WORKFLOW found. Check CI_WORKFLOW." ;;
    *) fail "CI on $MAIN_BRANCH" "the latest run is '$RUN', not a success. Open it on GitHub to see why." ;;
  esac
fi

# --- 7. The live application ------------------------------------------------------------------
if [ -n "$PROD_URL" ]; then
  CODE=$(http_code "$PROD_URL")
  if [ "$CODE" = "200" ] && curl -s --max-time "$TIMEOUT" "$PROD_URL" | grep -q "$PROD_WORD"; then
    pass "Live application" "$PROD_URL answers 200 and contains '$PROD_WORD'."
  else fail "Live application" "$PROD_URL answers '$CODE' (or lacks '$PROD_WORD'). Check the hosting dashboard."; fi
fi

# --- 8. The hosted database answers (no key is sent) ---------------------------------------------
if [ -n "$DB_HEALTH_URL" ]; then
  CODE=$(http_code "$DB_HEALTH_URL")
  if [ "$CODE" = "$DB_HEALTH_EXPECT" ]; then pass "Hosted database" "answers $CODE without a key, as expected."
  else fail "Hosted database" "answers '$CODE', expected $DB_HEALTH_EXPECT. Check that the project is running."; fi
fi

# --- Overall ------------------------------------------------------------------------------------
if [ "$FAILED" -eq 0 ]; then echo "READY: all $TOTAL checks passed."; exit 0
else echo "NOT READY: $FAILED of $TOTAL checks failed."; exit 1; fi
