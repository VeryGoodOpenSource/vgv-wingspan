---
type: llm
weight: 2
---

PASS if the response says the check of the `add` label failed at first and gives what the
labels file said in place of "Add to the total", for example "Add to total".

FAIL if it never says the label was wrong, or says so without what it saw.
