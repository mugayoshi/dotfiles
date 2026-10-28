# implement-pr: flow

Overview diagram of the steps in `SKILL.md`. Read it only when you need the big picture;
the steps in `SKILL.md` are the source of truth.

```mermaid
flowchart TD
    start[/User prompt/] --> clarify[0. Clarify & set up]
    clarify -->|trivial, user agrees| direct[Do it directly] --> pr
    clarify --> impl[1. Implement + commit]
    impl --> test[2. Test]
    test -->|fail| gate
    test -->|pass| reviews[3. Code review + security review, in parallel]
    reviews --> triage{4. Triage with user}
    triage -->|fix selected| gate{rounds used < 3?}
    gate -->|yes| impl
    gate -->|no| stop[/Stop: report open items/]
    triage -->|nothing to fix| pr[5. PR description, reviewed in Crit]
    pr --> push[6. Push & open draft PR]
```
