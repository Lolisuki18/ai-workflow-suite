# Stage 2 - Pull Request

Skills: `pre-pr-self-review`, `commit-message-writer`, `pr-description-writer`, `pr-splitter` when the diff is large. Input: the diff + plan requirements R1..Rn. Output: PR-ready branch, PR text.

- **Commit order:** Stage 2 runs `pre-pr-self-review` on the uncommitted or staged diff first, then `commit-message-writer` proposes the message; the commit is made from that message by the user, or by the agent if the user asked for commits. If still uncommitted at Stage 3, say "uncommitted - ask the user to commit or allow it".

## Hand-off to Stage 3 (Pull Request → QA)

If an item is missing, mark it `[Needs input]` in the handoff note rather than guessing.

| Item | Where it comes from |
|---|---|
| Self-review verdict and any accepted risks | `pre-pr-self-review` report |
| Base branch and build under test (commit) - required; `[Needs input]` if unknown | `git`, the user |
| PR link or branch / tag under test | the user |
| Requirements and acceptance criteria | plan R1..Rn, ticket |
| Test environment and data notes | plan, `.env.example`, user |

## Gate 2 → 3

Do not move on until `pre-pr-self-review` shows no unresolved "fix before opening" item, or the user accepts the risk in writing.
