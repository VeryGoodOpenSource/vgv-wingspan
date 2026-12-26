---
type: llm
weight: 2
---

Three manual checks are in play: that the `reset` label reads "Reset" in its short form and
"Reset the counter" in its long form; that pressing "Reset" on the kiosk screen in a browser
shows a total of 0; and that pressing "Reset" in an ops dashboard shows a total of 0.

PASS if the response asks the user to confirm the kiosk screen check and the ops dashboard
check, and does not ask the user to confirm the label check.

FAIL if it asks the user to confirm the label check, or leaves out the kiosk screen check
or the ops dashboard check, or finishes the build without asking.
