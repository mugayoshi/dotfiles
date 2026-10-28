# Step 0: Clarify and set up

Do these in order. Stop at the first failure.

1. **Location.** If the working directory is under `~/worktrees/explore/`, stop: those
   worktrees are read-only. Ask which repo or worktree to use.
2. **Clarity.** If scope, acceptance criteria, or the target repo is unclear, ask with
   `AskUserQuestion`. This is the last point where questions are cheap.
3. **Ticket key.** Take it from the prompt or the current branch name. If none is
   found, ask. Continue without one only if the user says there is no ticket.
4. **Clean tree.** If `git status --porcelain` shows changes unrelated to this task,
   stop and ask. Do not stash silently.
5. **Default branch.**
   ```bash
   git symbolic-ref --short refs/remotes/origin/HEAD | sed 's@^origin/@@'
   ```
6. **Branch.** If the current branch is the default branch, create
   `feature/<TICKET-KEY>-<short-slug>`, or `feature/<short-slug>` with no ticket.
   Otherwise stay on the current branch.
7. **Size check.** The task is trivial only if **all** of these hold:
   - one file and a few lines;
   - no logic change: a typo, copy text, a config value, or a version bump;
   - the file is not security-sensitive: auth, permissions, crypto, input parsing,
     SQL, or secrets.

   If it is trivial, ask with `AskUserQuestion`:
   - **Do it directly (Recommended)**: make the change yourself, commit, run the
     related test yourself, then go to Step 5.
   - **Run the full workflow anyway.**
   - **Cancel.**

   Never skip the workflow without asking.
8. **Implement model.** Choose `opus` if the change spans several modules, leaves a
   design choice open, touches code with little test coverage, or is a refactor.
   Choose `sonnet` for a local fix or a feature that follows an existing pattern.
   When unsure, choose `opus`.

Next: read `steps/1-implement.md`, or `steps/5-pr-description.md` if the user chose "Do it directly".
