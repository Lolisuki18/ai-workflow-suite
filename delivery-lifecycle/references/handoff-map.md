# Handoff map

One line per stage: which sub-skill, which artifact, which stop. Details (steps, hand-off items, gate) are in `references/stage-N-*.md`, read only when that stage starts.

Rule: a sub-skill's own `SKILL.md` (and its `references/` files) is read only when its stage starts, never at kickoff, and never re-read. Contract with the sub-skills: they must not re-ask what the kickoff already answered (module folder, installed skill sets, gitignore choices, base branch) unless the caller has not already answered.

| Stage | Sub-skill(s) | Artifact out | Stop |
|---|---|---|---|
| 1. Build | `dev-lifecycle` (+ `feature-plan-writer`, `test-case-writer`, `refactor-planner` or `migration-writer`) | code, `plan/NNN-*.md` status `Done` | plan `Done` + real test results |
| 2. Pull Request | `pre-pr-self-review`, `commit-message-writer`, `pr-description-writer`, `pr-splitter` (large diff) | PR-ready branch, PR text | no unresolved "fix before opening" |
| 3. QA | `qa-lifecycle` (+ `qa-api-tester`, `qa-nonfunctional-writer`, `qa-regression-planner`) | `qa-artifacts/[<module>/]01..05`, verdict | verdict exists; No-Go loops to Stage 1 |
| 4. Docs | `docs-lifecycle` (+ `readme-writer`, `diagram-writer`, `api-doc-writer`, `adr-writer`) | README, diagrams, API docs, ADRs | docs checked against code |
| 5. Release | `changelog-release-notes-writer`, `runbook-writer`, `ci-cd-setup` | `CHANGELOG.md`, release notes, `docs/runbook.md`, pipeline | final approval |
