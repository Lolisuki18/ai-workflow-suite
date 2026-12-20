# Stage 0 - Kickoff

1. Identify the goal and starting point (idea, feature request, or finished change needing only QA and docs). Start at the right stage; mark earlier ones "not needed" with a reason. If only part of the flow is needed ("write the docs for what we built"), start at that stage.
2. Check what exists: `plan/`, `qa-artifacts/`, `docs/`, `delivery-notes.md`, `.gitignore`, branches, tags. Never overwrite; if artifacts belong to an unrelated feature or another app in the repo, ask whether to namespace per module (CONVENTIONS section 5; plans stay in `plan/`, R-ids become `<plan number>:Rn`) or start over. Pass the chosen folder to sub-skills. `[<module>/]` in the stage files is omitted in single-module repos. If the project is a subfolder of a larger git repo (CONVENTIONS section 12), the project root is the folder the user named (else the one with the manifest): pass it as `--root` to scripts, keep artifacts under it, scope git to it. A plan that code, QA or docs cite (`plan/001`, R-ids) but that is not on disk (git-ignored, not cloned) is an existing plan: ask whether to use a date-named plan and `<plan>:Rn` ids to avoid number collisions. For a date-named plan `<plan>` is the short id in the plan header (e.g. `2026-12-02-ticket-lookup:R3`, or `LOOKUP:R3` if the header gives that short id).
3. Ask once which of the four skill sets are installed (`dev-workflow-skills`, `pull-request-skills`, `qa-workflow-skills`, `docs-workflow-skills`). For a missing set, say which stage degrades (no QA set: Stage 3 is limited to `test-case-writer`) and continue only if they agree.
4. Confirm scope in 3-5 lines, report whether `plan/` and `qa-artifacts/` are gitignored, tracked or untracked, and ask for a `.gitignore` choice if needed.
5. The kickoff answers (continue or start over, module folders, installed skill sets, gitignore choices) are passed to the sub-skills, which must not re-ask them unless the caller has not already answered.

**Resuming:** read `delivery-notes.md`, `plan/`, `qa-artifacts/[<module>/]`, `docs/`; summarize, ask where to continue.

Do not read any sub-skill's `SKILL.md` at kickoff; each is read when its stage starts.

Gate: scope confirmed and approved by the user (hard stop) before Stage 1.
