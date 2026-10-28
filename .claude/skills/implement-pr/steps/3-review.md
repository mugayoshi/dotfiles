# Step 3: Reviews (two subagents, `sonnet`, in parallel)

Start both in **one message** so they run at the same time.

| Review | Subagent runs |
|---|---|
| Code review | the `code-review` skill, args `medium <current-branch>` |
| Security review | the `security-review` skill, no args |

Both prompts must say:

- review the whole branch against `<default>`, not only uncommitted changes. If the
  skill sees an empty diff, review `git diff <default>...HEAD` directly instead;
- do not use `--fix` or `--comment`, and do not edit files;
- from round 2, include the **accepted findings** list: "These are known and
  accepted. Do not report them again.";
- return each finding as one line:
  `severity | file:line | summary | failure scenario`.

Next: read `steps/4-triage.md`.
