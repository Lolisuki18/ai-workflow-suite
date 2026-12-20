# Changelog

Format: newest first. Skills are prompts, so "breaking" means a change in behavior an agent will notice (labels, hard stops, script flags).

## [Unreleased]

### Added
- `web-launch-checker` (dev repo, skill 46) registered: `dev` profile in `scripts/install-all.py`, skill count 45 to 46 in the README, plugin description in `marketplace.json`.
- `CONVENTIONS.md` sections 12 (project root), 13 (uncommitted work and non-main base) and 14 (placeholder language).
- Eval case `delivery-lifecycle/evals/small-scope-merged-stops-and-round-append`.

### Changed
- CONVENTIONS section 5: `qa-artifacts/00-kickoff.md` listed (kickoff decisions such as the opt-in release gate).
- `delivery-lifecycle` (context trim): `SKILL.md` slimmed from 10.5 KB to 5.9 KB (labels, hard stops, stage order, light-run note); one reference per stage (`references/stage-0-kickoff.md` .. `stage-5-release.md`, read only when that stage starts) holding its steps, hand-off items and gate; `handoff-map.md` is now one routing line per stage; the note template moved to `references/handoff-note.md`. No rule changed.
- CONVENTIONS section 1: labels in a single autonomous run open each step's output; skipped steps use `[<Family> X/N: skipped - reason]`.
- `delivery-lifecycle` (round 2): stage label required on user-facing messages and stop prompts (tool-only turns exempt); `<plan>:Rn` defined for date-named plans; merged stop may use a Draft plan, light-mode dev-lifecycle still writes a minimal plan with R-ids; stale docs listed as `stale, not updated`; handoff note form for a second feature in a module. `CONVENTIONS.md` section 15 (Windows); sections 10 and delivery both say about 5 files.
- `delivery-lifecycle`: small change merges stops into three, commit order (self-review on the uncommitted diff, commit after the message), handoff note never claims its own commit hash, kickoff detects a cited but missing plan and passes `--root`, a new feature on a QA'd module appends a Round, gate 3 -> 4 for inherited defects and test defects, stale ops docs fixed in Stage 4, sub-skills loaded per stage and must not re-ask kickoff answers (also in `references/handoff-map.md`).

## [1.0.0] - 2026-11-27

### Added
- Shared automated eval runner `scripts/run-evals.py` (multi-turn cases through the `turns:` convention, `--dry-run`, `--runs`, `--report`), documented in `EVALS.md`.
- Manual `evals.yml` GitHub Actions workflow (`workflow_dispatch` only, never on push) and unit tests in `tests/test_run_evals.py`.
- `RELEASING.md`: owner checklist for tagging and releasing the five repos.
- `delivery-lifecycle/evals/trigger-prompts.md` with positive and negative trigger prompts, including the full idea-to-ship request.
- `delivery-lifecycle` orchestrator (build, pull request, QA, docs, release) with a hand-off map and one eval case.
- `CONVENTIONS.md` shared by the four skill repos.
- `scripts/install-all.py` (`--repos`, `--profile`, `--only`) and `scripts/sync-tools.py` that keeps `install.py`, `readme-index.py` and `validate.py` identical in every repo.
- `.claude-plugin/marketplace.json` listing the five plugins (not yet checked with `claude plugin validate`).
- `scripts/readme-index.py`, `scripts/validate.py`, `scripts/install.py`, MIT `LICENSE`, CI workflow.
- `scripts/check-links.py` (cross-repo skill names, relative links, repository URLs) and a CI job that checks the five repos out side by side.
- `install-all.py --repos`, `--profile` (`minimal`, `dev`, `qa`, `full`) and `--only`; `install.py --only` / `--exclude`.
- Shared `readme-index.py` generates the skill index in every README.

### Changed
- `scripts/sync-tools.py` also copies `run-evals.py` into the dev, pull-request and docs repos (`qa-workflow-skills` keeps its own trigger runner).
- `delivery-lifecycle` reads sub-skill references at the step that names them and `handoff-map.md` once at the first hand-off. Measured (tokens = bytes / 3.8): single-thread worst case for all 5 stages (23 skills) 86,351 -> 62,114 (-28%); eager path 63,880 -> 62,114 (-2.8%).
- `delivery-lifecycle` description covers idea-to-shipped requests (build, tests, docs, release) and excludes single phases; gate 3 → 4 refers to the small-N rule of `qa-summary-reporter`.
- `CONVENTIONS.md` section 4: re-run before claiming, record baseline failures, keep line endings.
- `delivery-lifecycle`: module-form artifact paths, `02b`/`03c` in QA round list, stage-end merged approvals, two meanings of "provisional", fix rounds sized by diff, commit and browser-regression-test ownership; `CONVENTIONS.md` section 10 fix-round sizing.
- `CONVENTIONS.md`: one module-namespacing form (section 5), one small-scope size rule (section 10), new section 11 "Sub-skills inside a lifecycle", placeholder translation, rule that skills do not cite `CONVENTIONS.md` as shipped. `delivery-lifecycle` uses the same module form, accepts a provisional Conditional Go for Not Run cases that need a person or device, and defers path-only hard stops to the approved file list.
- `delivery-lifecycle`: bug-fix loop, commit ownership, base branch and build under test as required hand-off fields, QA round rule, defect closing by the user, merged kickoff answers and approvals, Stage 4 route mapping; the `delivery-notes.md` template gains build, base branch, verdict and gate source, accepted risks, PR text, not-run list, QA round and version fields, a `Done with conditions` status and a last Decisions block.
- `CONVENTIONS.md`: evidence rules for `file:line` and placeholders vs real results; new section 10 "Small scope".
- All skill descriptions are English only and about 35% shorter (one sentence of purpose, 4 trigger phrases, `Do NOT use for ...`); about 8,500 to 5,400 tokens for 44 skills. The shared validator now requires English and at most 650 characters.
- `install-all.py` installs the `minimal` profile by default; use `--profile full` for everything.
