# Step 2: Test (subagent, `haiku`)

Prompt it to do the following. It must **not edit any file**.

## What to run

1. **Related tests only.** Find how to run tests: the project's `CLAUDE.md` first,
   then `Makefile`, `package.json`, `bin/`, and `README`. Run only the tests for the
   changed files (`git diff --name-only <default>...HEAD`). The full suite runs in CI.
2. **CI's fast checks, all of them.** Read `.github/workflows/*.yml` (and other CI
   config, if any) and list the jobs that run on pull requests. For each job that is
   not the test suite (lint, type check, generated-file checks such as RBI or
   schema), run its local equivalent: the `Makefile` target or script the job calls.
   These are not left to CI.
3. Activate mise before running Ruby or Node.

## Before running anything: check the environment

Check that the local environment matches what CI starts from. Do this **before**
the checks, because a check script may hide the error that a stale environment
causes (its log then shows nothing wrong at all).

- **Pending DB migrations.** If the project has migrations, check their status
  with the project's own command (for Rails in Docker, run
  `bin/rails db:migrate:status` through the same container the `Makefile` uses) and
  look for `down` entries.
- **Services.** The DB and other containers the tests need are running.

If anything is not ready, stop and report **blocked** without running the checks.

## How to run each command

- Run one command at a time, with output to a log file and the exit code on its
  own line. Do not pipe the command itself: a pipe hides its exit code, and
  `PIPESTATUS` does not exist in zsh.
  ```bash
  make type-check > "${TMPDIR:-/tmp}/type-check.log" 2>&1; echo "EXIT=$?"
  ```
  Then read the log (`tail`, `rg`).
- Judge each command by **both** the exit code and the log. A final line such as
  "No errors!" proves nothing on its own: some check scripts swallow a failure of
  the tool they call.

## Environment errors

The pre-check above does not catch everything. Also search each log for signs
that the environment was not ready, for example:

- `pending migration`, `db:migrate`;
- `Connection refused`, `could not connect`, `ECONNREFUSED`;
- missing env vars, missing indexes, `command not found`.

If any appear, the result is **blocked**, even when the exit code is 0. For local
setup problems, check the `run-local-tests` skill before reporting.

## Report

For each command: the command, `EXIT=`, the result (**pass**, **fail**, or
**blocked**), and the relevant log lines. Also list what was **not** verified,
leaving out what is always true (such as "full suite left to CI").

Browser check: only when the change touches UI and `.claude/launch.json` defines a
dev server. Otherwise, the report says "not checked in a browser".

## What you (the orchestrator) do with the result

- **Pass** → read `steps/3-review.md`.
- **Fail** → if a round is left, read `steps/1-implement.md` and send the failure
  output. If not, stop and report.
- **Blocked** → this does not use a round. Fix the environment with the project's own
  command (for pending migrations, e.g. `make migrate-db`). Then check
  `git status --short`: if the fix changed tracked files (e.g. `db/schema.rb`), stop
  and ask the user. Otherwise, continue the Test agent with `SendMessage` and have it
  rerun the blocked commands. If you cannot fix the environment, ask the user.
