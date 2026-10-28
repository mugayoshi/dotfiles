# implement-pr skill: elaborated workflow

Last updated: 2026-10-28
Decision history for this skill. The skill was first named `create-pr`; it was renamed
because the desktop app has a built-in Create PR command with that name.
The original idea was a short draft (`SKILLS.md`), deleted after the skill was written.

This turns the draft into a spec that a `SKILL.md` can be written from. Decisions from the owner's
review are recorded in section 4.

---

## 1. Problems in the draft to fix first

| # | Problem | Why it matters | Proposed fix |
|---|---|---|---|
| 1 | The loop has no exit other than "no issues". | Reviewers almost always find *something* on a fresh pass (nits, style). The loop may never converge and burns tokens. | Cap at **3 rounds**. After the cap, stop and show the user what is still open. |
| 2 | "Repeat until no issue" conflicts with "ask the user which issues to fix". | If the user skips an issue, the next review finds it again and the loop restarts. | Exit condition = **no new finding the user chose to fix**. Pass skipped findings to later reviews as "known, accepted — do not re-report". |
| 3 | No edge for a failing Test step. | Failing tests go straight into code review. | Test fails → back to Implementation with the failure output. Counts toward the round cap. |
| 4 | No branch or commit step. | The skill would commit on `main`/`development`, or never commit at all. | Add a Setup step (branch) and say who commits (Implementation subagent, one commit per round). |
| 5 | Subagents cannot ask the user questions. | An ambiguous prompt makes the implementer guess. | Add a Clarify step in the orchestrator **before** spawning the implementer. |
| 6 | `/security-review` has no effort level. | "Default level medium" cannot be passed to it. Only `/code-review` takes `low…max`. | Drop the level for security review. |
| 7 | A new implementer subagent per round starts with zero context. | It has to re-read everything and may undo earlier choices. | Keep **one** implementer agent and continue it with `SendMessage` each round. |

---

## 2. Flow

```mermaid
flowchart TD
    start[/User prompt/] --> clarify[0. Clarify & set up branch]
    clarify --> impl[1. Implement + commit]
    impl --> test[2. Test]
    test -->|fail| gate
    test -->|pass| reviews
    subgraph reviews [3. Reviews - run in parallel]
        cr[Code review]
        sr[Security review]
    end
    reviews --> triage{4. Triage with user}
    triage -->|fix selected| gate{round < 3?}
    gate -->|yes| impl
    gate -->|no| stop[/Stop: report open items/]
    triage -->|nothing to fix| pr[5. Draft PR description]
    pr --> approve{User approves?}
    approve -->|edit| pr
    approve -->|yes| push[6. Push & open PR]
```

Change from the draft: code review and security review run **in parallel**, not in
sequence. In the draft, a code-review finding sends you back before security review
runs, so security issues only surface in a later round and cost an extra loop.

---

## 3. Steps

### Step 0: Clarify and set up (orchestrator)

1. Read the prompt. If scope, acceptance criteria, or the target repo is unclear,
   ask with `AskUserQuestion`. This is the only cheap moment to ask.
2. Find the ticket key (from the prompt or the current branch). If none is found, ask
   the user. Proceed without one only if the user says there is no ticket.
3. Detect the default branch from `origin/HEAD` (same as `default-branch-sync`).
4. If on the default branch, create a branch named `feature/<TICKET-KEY>-<slug>`
   (`feature/<slug>` when there is no ticket).
5. Stop if the working tree has unrelated uncommitted changes. Do not stash silently.
6. Refuse to run under `~/worktrees/explore/` (read-only by global rule).
7. Size check. If the task is trivial, suggest leaving the workflow and ask with
   `AskUserQuestion`:
   - **Do it directly** (recommended): make the change in this session, run the
     related test, then go straight to Step 5.
   - **Run the full workflow anyway.**
   - **Cancel.**

   Trivial means all of these hold:
   - one file, a few lines;
   - no logic change: a typo, copy text, a config value, a version bump;
   - the file is not security-sensitive (auth, permissions, crypto, input parsing,
     SQL, secrets). A one-line change there still gets the full workflow.

   Never skip on its own: the user decides.

### Step 1: Implement (subagent, continued across rounds)

- Input, round 1: the clarified task, repo, branch, acceptance criteria.
- Input, later rounds: the selected findings, verbatim, plus test failure output.
- Commits its own work: one commit per logical change, never mixing unrelated changes. Each message ends with the attribution line.
- Returns: summary of change, files touched, anything it could not do.
- Must not push.

### Step 2: Test (subagent)

- Runs only the tests related to the change. The full suite is left to CI because it
  takes too long locally.
- How it finds the command: project `CLAUDE.md` → `Makefile`/`package.json`/`bin/` →
  ask the orchestrator. On local env failures, consult `run-local-tests`.
- Browser/UI check: only when the change touches UI and a dev server is defined in
  `.claude/launch.json`. Otherwise report "not checked in a browser".
- Returns: pass/fail, command run, failure output, what was **not** verified.
- Must not edit code. Failures go back to Implementation.

### Step 3: Reviews (two subagents, parallel)

| Review | How | Target |
|---|---|---|
| Code review | `/code-review medium` | branch diff vs default branch |
| Security review | `/security-review` | same diff |

- From round 2, pass the list of accepted (skipped) findings so they are not re-reported.
- Each returns findings as: severity, file:line, one-line summary, failure scenario.

### Step 4: Triage (orchestrator + user)

- Show all findings in one list, grouped by source, most severe first.
- User picks which to fix (`AskUserQuestion`, multi-select).
- Exception: a **critical security** finding is fixed without asking. Critical means
  `/security-review` marks it HIGH and it has a concrete exploit path (injection,
  auth bypass, secret leak). The user is still told it was fixed.
- Nothing selected → go to Step 5. Selected and rounds left → Step 1. Cap hit → stop.

### Step 5: PR description (orchestrator)

- Use the repo's PR template (lookup order from global `CLAUDE.md`), keep every
  section, "N/A" for empty ones, attribution line at the end.
- Write only what the diff does not show: why, trade-offs, how it was verified,
  findings knowingly left unfixed.
- The user reviews it with Crit: write the description to a temp file in the
  scratchpad, run `crit <file>`, apply comments, repeat until Finish Review with
  no comments.

### Step 6: Push and open the PR (orchestrator)

- Push only after the user approves the description. That approval is the
  go-ahead for the push; no second question.
- Open it as a **draft** PR (`gh pr create --draft`).
- After opening: bind the PR in the desktop app and report the URL and CI state.

---

## 4. Decisions

| Topic | Decision |
|---|---|
| Ticket key missing | Ask the user. |
| Branch name | `feature/<TICKET-KEY>-<slug>` |
| Test scope | Related tests only. Full suite runs in CI. |
| Critical security finding | HIGH with a concrete exploit path. Fixed without asking. |
| PR description review | Crit |
| PR state | Draft |
| Round cap | 3 rounds in total (first implementation + up to 2 fix rounds) |
| Skill location | `~/repos/dotfiles/.claude/skills/implement-pr/`, symlinked from `~/.claude/skills/implement-pr`. This file lives there too. |


## 5. Subagent models

The orchestrator keeps the session's model (e.g. Fable 5.1). Subagents get a lighter
model through the Agent tool's `model` option.

| Step | Model | Why |
|---|---|---|
| Test | `haiku` | Mechanical: find the command, run it, report output. |
| Implement | `sonnet` or `opus`, chosen in Step 0 | See below. Never lighter than `sonnet`: weaker code costs extra review rounds. |
| Code review | `sonnet` | This is the quality gate. A weak reviewer misses bugs silently, and nothing downstream catches them. |
| Security review | `sonnet` | Same reason as code review. |

- Implement model: the orchestrator picks it in Step 0, from the clarified task.
  - `opus` when the change spans several modules, needs a design choice the prompt
    leaves open, touches code with little test coverage, or is a refactor.
  - `sonnet` for a local fix or a feature that follows an existing pattern.
  - When unsure, pick `opus`. A failed round costs more than the model difference.
- Escalation: if the same finding comes back after a fix round, rerun Implement once
  on `opus`. That is cheaper than burning the round cap.
- Do not go below `sonnet` for the reviews. A missed finding costs more than the tokens saved.
- The orchestrator stays on the frontier model: Clarify and Triage are where judgment
  matters most, and they are short.

## 6. Costs to be aware of

- One full round = up to 4 subagents. 3 rounds ≈ 12 agent runs plus the orchestrator.
  Section 5's lighter models reduce this but do not remove it.
  For a one-line fix this is heavy, so Step 0's size check offers to skip the workflow.
- `/code-review medium` re-reviews the **whole** diff each round. That is the reason
  for the "known, accepted" list in Step 3.
