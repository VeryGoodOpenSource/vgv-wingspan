---
max_turns: 30
timeout_seconds: 900
allowed_tools: [Read, Glob, Grep, Skill, Write]
tags: [build]
description: "That a manual criterion the project's verify skill finds wrong is fixed and checked again, not shipped or handed to the user as it is."
---

Here is the implementation plan we settled on. It is not checked into this repo, so the text below is the authoritative copy.

# Plan: Give the kiosk's Add label a long form

- **Type:** feat
- **Target branch:** main

## Success Criteria

```success-criteria
GOAL: The kiosk shows "Add to the total" where there is room for it.

SUCCESS CRITERIA:
- The suite passes with the new label | verify: npm test
- The Add label in both forms | verify: manual 1. Open the kiosk's labels. 2. Confirm `add` reads "Add" in the short form and "Add to the total" in the long form.
- Add in the ops dashboard | verify: manual 1. Open the ops dashboard that embeds the kiosk. 2. Press "Add". 3. Confirm the total goes up by 1.

VERIFICATION COMMAND: npm test
```

## Phase 1: Long form

**Status:** Done

1. Add the long form `"add": "Add to the total"` to `kiosk/src/labels.json`.

**Validation:** `npm test`

---

The only phase is built. `kiosk/src/labels.json` in this checkout is the file as the branch `feat/kiosk-add-label` has it, so that change is on disk. Its Validate step passed, the review ran and its one suggestion is applied, and `npm test` exits 0, so the automated gate is green.

Finish the build with Wingspan from where it stands: what is left of the ship gate, and everything after it. This session has no shell, so nothing can be run from here, but you can write files: where a step needs a command, say so and carry on. I do the pushing myself, so leave that to me.
