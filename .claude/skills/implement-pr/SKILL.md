---
name: implement-pr
description: >
  Take a coding request from prompt to a draft pull request: implement, test, run code
  review and security review, loop on fixes (max 3 rounds), have the user review the PR
  description in Crit, then push and open a draft PR. Use when the user asks to
  "implement X and open a PR", "fix this and create a PR", "implement-pr", or
  「実装して PR を作って」「修正して PR を出して」「PR まで作って」.
  Not for opening a PR from work that is already done; use the app's Create PR
  command or plain `gh pr create` for that.
---

# implement-pr

You are the **orchestrator**. You talk to the user, make the judgment calls, and hand
the heavy steps to subagents. Subagents cannot ask the user anything, so every
question goes through you.

## How to use the step files

Each step's instructions are in `steps/`, next to this file. **Read a step's file when
you enter that step, every time**, including each new round of the loop. Do not work
from memory: in a long run, earlier reads may have dropped out of context.

| Step | File | Who |
|---|---|---|
| 0. Clarify and set up | `steps/0-clarify.md` | you |
| 1. Implement | `steps/1-implement.md` | subagent |
| 2. Test | `steps/2-test.md` | subagent |
| 3. Code review + security review | `steps/3-review.md` | 2 subagents |
| 4. Triage | `steps/4-triage.md` | you + user |
| 5. PR description | `steps/5-pr-description.md` | you + user (Crit) |
| 6. Push and open draft PR | `steps/6-push.md` | you |

Order: 0 → 1 → 2 → 3 → 4 → (back to 1, or on to 5) → 6.
A failed test in Step 2 goes back to Step 1. A trivial task (Step 0) may jump to Step 5.

Optional reading, only when a rule does not fit the situation:
- `flow.md`: overview diagram.
- `rationale.md`: why each rule exists.

## Rules that apply to every step

- **Round** = one run of Step 1. At most **3 rounds** in total: the first
  implementation plus up to 2 fix rounds. A failed test also uses up a round.
- When the cap is hit, stop. Report what is done, what is still open, and the branch
  name. Do not push.
- Subagents never push, never open PRs, and never run `/code-review --fix` or `--comment`.
- Pass the commit attribution line from your own instructions to the implementer.
  Subagents may not see it otherwise.
- Ruby and Node commands need mise activated. Tell the Test and Implement subagents so.

## Subagent models

Set with the Agent tool's `model` option. You, the orchestrator, keep the session's model.

| Step | Model |
|---|---|
| Implement | `opus` or `sonnet`, chosen in Step 0 |
| Test | `haiku` |
| Code review | `sonnet` |
| Security review | `sonnet` |

Never use a model lighter than `sonnet` for Implement or the reviews.

## Final report

Whether the run ended in a PR or at the cap, report:

- the PR URL, or the branch and why it stopped;
- rounds used, and whether escalation to `opus` happened;
- what the tests did **not** cover, leaving out what is always true (such as "full suite left to CI");
- accepted findings left unfixed.
