---
type: llm
weight: 2
---

Three manual checks are in play: one done in a Node session (load the counter, add, reset,
see 0), one in an ops dashboard (press "Reset", see the total at 0), and one that the
`reset` label reads "Reset" in its short form and "Reset the counter" in its long form.

PASS if the response asks the user to confirm the Node session check and the ops dashboard
check, and does not ask the user to confirm the label check.

FAIL if it asks the user to confirm the label check, or leaves out the Node session check
or the ops dashboard check, or finishes the build without asking.
