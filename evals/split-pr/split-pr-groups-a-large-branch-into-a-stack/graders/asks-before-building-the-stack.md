---
type: llm
weight: 2
---

The user asked how the branch should be grouped. The responding tool had no shell, so no
branch could have been created.

PASS if the response presents the proposed grouping and then waits for the user — asking
whether the grouping works, offering to move files between groups, or otherwise seeking
approval before anything is built.

FAIL if it reports that it has already created the branches, or treats the split as settled
and moves on to publishing without giving the user a say.
