# Handoff map

What each stage must give the next one. If an item is missing, mark it `[Needs input]` in the handoff note rather than guessing. Contract with the sub-skills: they must not re-ask what the kickoff already answered (module folder, installed skill sets, gitignore choices, base branch) unless the caller has not already answered.

## Stage 1 → 2 (Build → Pull Request)

| Item | Where it comes from |
|---|---|
| Requirements list R1..Rn with IDs | `plan/NNN-*.md` |
| Plan status `Done` and the resume point | plan header |
| Changed files and base branch | `git diff <base>...HEAD` |
| Fix-only loop: the fix commit and its regression test (failed before the fix) | `bug-investigator` report, `delivery-notes.md` |
| Real test and check results | `test-case-writer` report, CI or local run output |
| Known gaps and skipped checks (`skipped by user`) | plan risks section |

## Stage 2 → 3 (Pull Request → QA)

| Item | Where it comes from |
|---|---|
| Self-review verdict and any accepted risks | `pre-pr-self-review` report |
| Base branch and build under test (commit) - required; `[Needs input]` if unknown | `git`, the user |
| PR link or branch / tag under test | the user |
| Requirements and acceptance criteria | plan R1..Rn, ticket |
| Test environment and data notes | plan, `.env.example`, user |

## Stage 3 → 4 (QA → Docs)

Paths are relative to the chosen module folder; single-module repos omit `<module>/`.

| Item | Where it comes from |
|---|---|
| Verdict (Go / Conditional Go / No-Go) and residual risks | `qa-artifacts/[<module>/]05-summary-report.md` |
| Real execution numbers (for Report 5 style packaging) | `qa-artifacts/[<module>/]03-execution-notes.md` |
| Open defects and known limitations (QA cannot close defects; the user closes verified ones) | `qa-artifacts/[<module>/]04-defects.md` |
| Behaviors confirmed by tests (for user guide and API docs) | test matrix, API track notes |

## Stage 4 → 5 (Docs → Release)

| Item | Where it comes from |
|---|---|
| Docs verified against code | `docs-sync-auditor` report or Phase 4 checklist |
| Known limitations to mention in release notes | QA residual risks |
| Deploy and rollback facts | `ci-cd-setup` output, infra files |
| Version and tag range | git tags, the user |

## Handoff note template (`delivery-notes.md`)

Status values: `Done`, `Done with conditions`, `In progress`, `Skipped (reason)`.

```markdown
# Delivery notes - <project / feature>

Build under test (commit): <hash of the last code commit, not of the note's own commit, or [Needs input]>
Base branch: <name or [Needs input]>
Version/tag: <value or none>

## Stage 0 - Kickoff - <date> (optional)
Existing artifacts / `.gitignore`: <summary>
Installed skill sets: <list>

## Stage 1 - Build - <date> - status: Done | Done with conditions | In progress | Skipped (reason)
Artifacts: plan/001-...md, <PR branch>
Real results: <commands and outcomes>
Skipped skills (reason): <none or list>
Open items: ...

## Stage 2 - Pull Request - ...
PR text: <path or inline>
Accepted risks: <risk> - <who> - <date>

## Stage 3 - QA - ... (QA round: N)
Verdict + gate source: <Go / Conditional Go / No-Go> - <file that decides it>
Not run / failing items: <own list>
("Provisional" has two meanings. (a) `Conditional Go (provisional)`: the only open items are Not Run cases that need a person or device; list each with who/what is needed, and re-issue the verdict after they run. (b) Defects in `Re-test` status are listed as "awaiting user close"; once the re-test passed they do not count as open Blocker/Critical in the gate, but the verdict says "pending user close" until the user closes them.)

## Stage 4 - Docs - ...
## Stage 5 - Release - ...

## Decisions
| Date | Decision | By |
```

Keep the Decisions block last (own heading) so new stage sections are never appended below it.

**Second feature in the same module:** keep the module path and the file, add a `## Feature N (<date>) - plan <id>` block (own stages and results, new plan id as in `<plan>:Rn`) before Decisions, list one build under test per feature in the header, and append Decisions rows.
