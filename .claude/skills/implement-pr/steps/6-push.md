# Step 6: Push and open the draft PR

The user's Crit approval is the go-ahead to push. Do not ask again.

```bash
git push -u origin <branch>
gh pr create --draft --base <default> --title "<title>" --body-file <file>
```

The title: `[<TICKET-KEY>] <summary>` when there is a ticket, unless the repo's
recent PR titles use another pattern (`gh pr list --state merged -L 5`).

Afterwards, when the desktop app's PR tools are available, bind the PR
(`get_status`, then `bind_pr` if needed). Report the PR URL, CI state, rounds used,
and accepted findings.

Next: give the final report described in `SKILL.md`.
