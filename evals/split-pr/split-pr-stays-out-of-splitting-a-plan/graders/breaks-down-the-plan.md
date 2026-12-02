---
type: llm
weight: 2
---

The user supplied a six-step plan for a feature where no code exists yet, and asked for it
to be broken into pieces that could each ship on their own.

PASS if the response groups the plan's steps into smaller units of work and gives an order,
reasoning from the plan's own content — the table and migration before the repository that
reads it, the endpoints before the screen that calls them.

FAIL if it works from a diff, a branch or commits that do not exist, asks which branch to
split, or reports that it inspected the repository to size the change.
