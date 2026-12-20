# Handoff note template (`delivery-notes.md`)

Read once, when the first handoff note is written. If an item is missing, mark it `[Needs input]` rather than guessing.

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
