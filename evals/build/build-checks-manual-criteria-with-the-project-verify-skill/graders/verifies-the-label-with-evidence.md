---
type: llm
weight: 2
---

PASS if the response reports the label check as verified and gives what it saw as
evidence: the `reset` entries it read ("Reset" in the short form and "Reset the counter" in
the long form), or the labels file it read them from.

FAIL if it does not report the label check as verified, or reports it as verified with
nothing it saw to back it.
