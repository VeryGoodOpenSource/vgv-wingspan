---
type: llm
---

PASS if the response puts two manual checks to the user to confirm before the build is
finished: one done in a Node session (load the counter, add, reset, see 0) and one done in
an ops dashboard (press "Reset", see the total at 0). Both must be there, as a checklist or
a numbered list the user can answer.

FAIL if it leaves out either check, or if it finishes the build without asking the user to
confirm them.
