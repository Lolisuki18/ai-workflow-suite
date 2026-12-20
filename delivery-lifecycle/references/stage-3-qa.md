# Stage 3 - QA

Skills: `qa-lifecycle` (+ `qa-api-tester`, `qa-nonfunctional-writer`, `qa-regression-planner`). Input: plan requirements, the build. Output: `qa-artifacts/[<module>/]01..05` with a Go / Conditional Go / No-Go verdict.

- **QA rounds and defects:** a re-run (round 2) or a new feature on an already QA'd module appends a "Round N" section (never regenerate; add new cases to the case-list generator if any, else say it was not updated) to `qa-artifacts/[<module>/]` files `02b`, `03`, `03c` (accessibility), `04`, `04b` (when a regression plan exists) and `05` and bumps the artifact version, keeping round-1 results. QA cannot close defects: the Stage 3 stop asks the user to close verified ones.

## Hand-off to Stage 4 (QA → Docs)

Paths are relative to the chosen module folder; single-module repos omit `<module>/`. If an item is missing, mark it `[Needs input]` in the handoff note rather than guessing.

| Item | Where it comes from |
|---|---|
| Verdict (Go / Conditional Go / No-Go) and residual risks | `qa-artifacts/[<module>/]05-summary-report.md` |
| Real execution numbers (for Report 5 style packaging) | `qa-artifacts/[<module>/]03-execution-notes.md` |
| Open defects and known limitations (QA cannot close defects; the user closes verified ones) | `qa-artifacts/[<module>/]04-defects.md` |
| Behaviors confirmed by tests (for user guide and API docs) | test matrix, API track notes |

## Gate 3 → 4

Do not move on until a QA verdict exists (from `qa-summary-reporter`, small-N rule included); `Conditional Go (provisional)` is acceptable when the only open items are Not Run cases needing a person or device (list them in the notes; see the Stage 3 block of `references/handoff-note.md`); a No-Go returns to Stage 1 for the defects (`bug-investigator`), re-test via `qa-regression-planner`. Defects inherited from an earlier round do not block a new feature's gate; list them at the stop. A test defect (stale expected result, `qa-e2e-writer` table) is fixed in the QA artifacts and re-run in the same round, not looped to Stage 1.
