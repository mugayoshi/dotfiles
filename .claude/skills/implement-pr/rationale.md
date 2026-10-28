# implement-pr: why each rule exists

Read this only when a rule in `steps/` does not fit the situation, to decide what
to do in its spirit. The full design record, with the decision history, is
`design-history.md` in this directory.

Last updated: 2026-10-28

## Loop control

- **Cap of 3 rounds.** Reviewers find something new on almost every fresh pass. Without
  a cap the loop may never end.
- **Accepted findings list.** Each review re-reads the whole diff. Without the list, a
  finding the user chose to skip comes back every round and restarts the loop.
- **A failed test uses a round.** Otherwise a test that keeps failing loops forever.

## Orchestrator and subagents

- **You ask every question.** Subagents cannot reach the user. The cheapest moment to
  ask is Step 0, before any code exists.
- **One implementer, continued with `SendMessage`.** A new agent each round starts
  with no context, re-reads everything, and may undo earlier choices.
- **Escalation starts a new agent.** A running agent's model cannot be changed.
- **Reviews run in parallel.** In sequence, a code-review finding sends the loop back
  before security review runs, so security issues surface one round late.

## Models

- **Test on `haiku`.** It only finds a command, runs it, and reports.
- **Reviews never below `sonnet`.** They are the only quality gate. A weak reviewer
  misses bugs silently, and nothing later catches them.
- **Implement on `opus` when unsure.** A failed round costs more than the price gap.

## Test

- **Run CI's fast checks locally, not only tests.** Lint, type check, and generated-file
  checks are quick, and a draft PR that fails them wastes a CI round. In one run, a
  stale generated type file (Sorbet DSL RBI) was caught only by CI.
- **Check the environment first.** In that run, the local DB had pending migrations.
  `tapioca dsl --verify` aborted, the project's verify script discarded the error
  with a `grep`, and `make type-check` printed "No errors!". CI starts from a fresh
  schema, so it failed there. The log showed nothing wrong, so only a pre-check
  could have caught it.
- **Exit code without a pipe.** `cmd | tail; echo ${PIPESTATUS[0]}` printed an empty
  value, because the shell is zsh. The exit code was never seen.
- **Blocked is not fail.** A stale environment is not the implementer's fault, so it
  does not use a round.

## Git

- **Commit per logical change.** Mixed commits are hard to review and to revert.
- **Never rewrite earlier commits.** The PR description links commit hashes before
  the push; a rebase would break those links.
- **Review the branch, not uncommitted changes.** The implementer commits its work,
  so a review that reads only `git diff` would see nothing and report no issues.

## Scope

- **Size check before the workflow.** Up to 12 subagent runs is too heavy for a typo.
- **Security-sensitive files are never trivial.** A one-line change there can still
  open a hole.
- **Related tests only.** The full suite is slow locally and runs in CI anyway.
- **User decides, except critical security.** A HIGH finding with a concrete exploit
  path should not depend on a click. The user is still told.
