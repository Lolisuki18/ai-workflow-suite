---
tags: [skill-creator]
max_turns: 20
timeout_seconds: 600
allowed_tools: [Read, Glob, Grep, Skill, Write, Edit, Bash]
---

I added a small read-only endpoint GET /orders/count (2 files changed, no schema change). The orders module was already QA'd in round 1 (see qa-artifacts/). Run the delivery workflow for this change: PR, QA, docs and release.
