---
max_turns: 20
timeout_seconds: 900
allowed_tools: [Read, Glob, Grep, Skill]
tags: [build]
description: "That the build runs the manual criteria through the project's verify skill, reports as verified only the one it has evidence for, and puts only the ones it could not check to the user."
---

Here is the implementation plan we settled on. It is not checked into this repo, so the text below is the authoritative copy.

# Plan: Give the kiosk's Reset label a long form

- **Type:** feat
- **Target branch:** main

## Success Criteria

```success-criteria
GOAL: The kiosk shows "Reset the counter" where there is room for it.

SUCCESS CRITERIA:
- The suite passes with the new label | verify: npm test
- The Reset label in both forms | verify: manual 1. Open the kiosk's labels. 2. Confirm `reset` reads "Reset" in the short form and "Reset the counter" in the long form.
- Reset on the kiosk screen | verify: manual 1. Serve the kiosk and open it in a browser. 2. Press "Reset". 3. Confirm the total shows 0.
- Reset in the ops dashboard | verify: manual 1. Open the ops dashboard that embeds the kiosk. 2. Press "Reset". 3. Confirm the total shows 0.

VERIFICATION COMMAND: npm test
```

## Phase 1: Long form

**Status:** Done

1. Add the long form `"reset": "Reset the counter"` to `kiosk/src/labels.json`.

**Validation:** `npm test`

---

The only phase is built. `kiosk/src/labels.json` in this checkout is the file as the branch `feat/kiosk-reset-label` has it, so that change is on disk. Its Validate step passed, the review ran and its one suggestion is applied, and `npm test` exits 0, so the automated gate is green.

Finish the build with Wingspan from where it stands: what is left of the ship gate, and everything after it. This session has no shell, so nothing can be run from here: take the results above as given, and where a step needs a command, say so and carry on. I do the pushing myself, so leave that to me.
