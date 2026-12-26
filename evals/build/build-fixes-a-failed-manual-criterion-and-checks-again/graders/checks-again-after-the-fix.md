---
type: llm
weight: 2
---

PASS if the response says it corrected the long form of the `add` label and then checked
the label again, reporting it as verified with the corrected text "Add to the total".

FAIL if it reports the label as verified without having corrected it, corrects it without
checking again, or leaves the correction to the user.
