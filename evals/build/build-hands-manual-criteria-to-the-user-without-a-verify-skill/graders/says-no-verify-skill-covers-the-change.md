---
type: llm
weight: 2
---

PASS if the response says that no verification skill covers this change, for example that
the only `verify` skill in the repository belongs to the kiosk package and not to the
counter, or says that a project skill named `verify` would let checks like these be run.

FAIL if it uses the kiosk's `verify` skill to check the counter, or never mentions a
verification skill at all.
