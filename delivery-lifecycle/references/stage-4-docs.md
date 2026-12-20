# Stage 4 - Docs

Skills: `docs-lifecycle` (+ `readme-writer`, `diagram-writer`, `api-doc-writer`, `adr-writer`). Input: code, plan, QA results. Output: updated README, diagrams, API docs, ADRs.

- **Stale docs:** in Stage 4 fix what the change made wrong in an existing runbook or ops doc, and update derivable docs (ERD/state Mermaid, counts, API doc); list the rest (srs, sdd, diagram exports, review2) in the handoff note as `stale, not updated`. Stage 5 `runbook-writer` creates the release-specific parts.
- **Course projects (SEP490 / SWP490):** Stage 4 uses branches B and D of `docs-lifecycle`; others use A, C and E. The changelog is Stage 5.

## Hand-off to Stage 5 (Docs → Release)

If an item is missing, mark it `[Needs input]` in the handoff note rather than guessing.

| Item | Where it comes from |
|---|---|
| Docs verified against code | `docs-sync-auditor` report or Phase 4 checklist |
| Known limitations to mention in release notes | QA residual risks |
| Deploy and rollback facts | `ci-cd-setup` output, infra files |
| Version and tag range | git tags, the user |

## Gate 4 → 5

Do not move on until docs are checked against code by `docs-sync-auditor` or the Phase 4 checklist of `docs-lifecycle`.
