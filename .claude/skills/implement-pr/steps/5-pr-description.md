# Step 5: PR description (you, reviewed in Crit)

1. Find the repo's PR template, in this order: `.github/pull_request_template.md`,
   `.github/PULL_REQUEST_TEMPLATE.md`, `docs/pull_request_template.md`,
   `pull_request_template.md`, then `.github/PULL_REQUEST_TEMPLATE/` (pick the best
   fit, or ask). With no template, write a short summary and a test plan.
2. Keep every heading, its order, and its checklists. Write "N/A" for empty sections.
   Tick only what was actually done.
3. Write only what the diff does not show: why, trade-offs, how it was verified
   (from Step 2), and accepted findings left unfixed. End with the PR attribution line.
   - **Not verified:** list only gaps the reviewer must act on or know about, such
     as "not checked through the real load balancer; check on staging after release".
     Leave out what is always true of this workflow, such as "full suite left to CI".
4. **Commits go inside the "what changed" section, not in a section of their own.**
   Write that section as one bullet per commit: the commit link, then what it does
   and why. Sub-bullets hold trade-offs or rejected options for that commit.
   ```bash
   repo_url=$(gh repo view --json url -q .url)
   git log --reverse --format="- [%h](${repo_url}/commit/%H) %s" <default>..HEAD
   ```
   Use this output as a starting point and rewrite each subject into the "why".
   With a single commit, skip the links and write the section as usual. With no
   "what changed" section in the template, put the bullets under the summary.
   The links work once Step 6 pushes; the hashes do not change because nothing is
   rebased.
5. Write it to a file in your scratchpad directory, e.g. `pr-description.md`.
6. Run `crit <file>` in the background and wait for it to finish. Do not read the
   file early. Apply each comment, reply with
   `crit comment --reply-to <id> --author 'Claude Code' '<what you did>'`, and never
   pass `--resolve`. Run the next-round command crit prints.
7. Repeat until a round ends with zero comments (`approved: true`).

Next: read `steps/6-push.md`.
