# Step 4: Triage (you and the user)

1. Merge both lists. Group them by source, most severe first. Drop duplicates.
2. **Critical security findings are fixed without asking.** Critical means marked
   HIGH by the security review **and** with a concrete exploit path: injection, auth
   bypass, or secret leak. Tell the user which ones you are fixing.
3. For everything else, ask with `AskUserQuestion` (multi-select): which to fix.
4. Findings not selected go on the **accepted findings** list.
5. Decide:
   - nothing to fix → Step 5;
   - something to fix and a round left → Step 1;
   - something to fix and no round left → stop and report.

If there are no findings at all, go straight to Step 5 without asking.

Next: read the step file for where you go (`steps/1-implement.md` or `steps/5-pr-description.md`).
