# Stage 1 - Build

Skills: `dev-lifecycle` (+ `feature-plan-writer`, `test-case-writer`, `refactor-planner` or `migration-writer` when needed). Input: idea or ticket. Output: code and `plan/NNN-*.md` with status `Done`.

- **Bug-fix loop in Stage 1:** no new plan; `bug-investigator`, map the fix to existing R-ids, record it. A fix round is small (`<= 5` source files or `<= 500` lines) by its diff and the modules it touches, not the whole project; it may compact output and list skipped skills.
- A browser regression test (UI defect) is written by the dev side if the repo already has a browser test setup, else listed as a QA case (`qa-e2e-writer`).

## Hand-off to Stage 2 (Build → Pull Request)

If an item is missing, mark it `[Needs input]` in the handoff note rather than guessing.

| Item | Where it comes from |
|---|---|
| Requirements list R1..Rn with IDs | `plan/NNN-*.md` |
| Plan status `Done` and the resume point | plan header |
| Changed files and base branch | `git diff <base>...HEAD` |
| Fix-only loop: the fix commit and its regression test (failed before the fix) | `bug-investigator` report, `delivery-notes.md` |
| Real test and check results | `test-case-writer` report, CI or local run output |
| Known gaps and skipped checks (`skipped by user`) | plan risks section |

## Gate 1 → 2

Do not move on until the plan is `Done`; tests and checks the plan requires have real results. A bug fix needs a committed fix with a regression test that failed before.
