# Stage 5 - Release

Skills: `changelog-release-notes-writer`, `runbook-writer`, `ci-cd-setup`. Input: merged work, tags (version, tag range, limitations, deploy and rollback facts come from the Stage 4 hand-off table). Output: `CHANGELOG.md`, release notes, `docs/runbook.md`, pipeline.

- `runbook-writer` creates the release-specific parts; stale ops docs were already fixed in Stage 4.
- **Scope:** no real deploys; `ci-cd-setup` writes files, running them is the user's call.

Final stop: summarize all stages, update the handoff note, wait for explicit approval.
