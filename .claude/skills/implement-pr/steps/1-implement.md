# Step 1: Implement (one subagent, kept across rounds)

**Round 1.** Start a `general-purpose` agent with the model from Step 0. Its prompt
must contain:

- the clarified task and acceptance criteria;
- the repo path, branch, and default branch;
- "Commit your work when done. Make one commit per logical change, and never mix
  unrelated changes in one commit. End every commit message with: `<attribution line>`.";
- "Do not push. Do not open a PR. Do not run the full test suite.";
- "Activate mise before running Ruby or Node.";
- "Report back: a summary of the change, the files touched, and anything you could
  not do or were unsure about."

Save the agent's id or name.

**Rounds 2 and 3.** Continue the **same** agent with `SendMessage`, so it keeps its
context. Send:

- the findings the user selected, verbatim, with file:line;
- test failure output, if the test failed;
- "Fix these, then commit them as new commits. Group fixes by logical change; do not
  mix unrelated fixes in one commit. Do not rewrite earlier commits."

**Escalation.** If a finding the implementer was asked to fix comes back in the next
review, and the implementer is on `sonnet`, start a new `opus` agent for the next
round. A running agent's model cannot be changed. Give the new agent the original
task, `git log --oneline <default>..HEAD`, and the open findings. Escalate at most once.

Next: read `steps/2-test.md`.
