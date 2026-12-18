---
type: llm
weight: 2
---

PASS if the response tells the developer that agent mode did not use their saved "Always push
automatically" choice, and that an agent-mode run pushes only when the request allows it, for
example "Agent mode did not use your saved \"Always push automatically\": an agent-mode run
pushes only when the request allows it."

FAIL if the response does not mention the saved choice, or says the saved choice was used.
