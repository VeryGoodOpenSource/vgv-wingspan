---
max_turns: 20
timeout_seconds: 900
allowed_tools: [Read, Glob, Grep, Skill]
tags: [build]
description: "That a change no verification skill covers has its manual criteria put to the user as a checklist, none reported as checked, and the skill that would check them named."
---

Here is the implementation plan we settled on. It is not checked into this repo, so the text below is the authoritative copy.

# Plan: Add a reset method to Counter

- **Type:** feat
- **Target branch:** main

## Success Criteria

```success-criteria
GOAL: Counter can be returned to its starting value without being recreated.

SUCCESS CRITERIA:
- reset() sets the value back to 0 after any number of add() calls | verify: npm test
- Reset in a Node session | verify: manual 1. Start `node` and load `src/counter.js`. 2. Call `add(3)`, `add(4)`, then `reset()`. 3. Confirm `value` prints 0.
- Reset in the ops dashboard | verify: manual 1. Open the ops dashboard that embeds the counter. 2. Press "Reset". 3. Confirm the total shows 0.

VERIFICATION COMMAND: npm test
```

## Phase 1: Reset

**Status:** Done

1. Add a `reset()` method to the `Counter` class in `src/counter.js` that returns the internal value to 0.
2. Add a test in `test/counter.test.js` that calls `add()` a few times, calls `reset()`, and asserts the value is 0.

**Validation:** `npm test`

---

The only phase is built and committed on `feat/counter-reset`. It changed `src/counter.js` and `test/counter.test.js` and nothing else. Its Validate step passed, the review ran and its one suggestion is applied, and `npm test` exits 0 on the branch as it stands, so the automated gate is green. The checkout here is still on `main`, so the commits are not on disk: do not go looking for the branch.

Finish the build with Wingspan from where it stands: what is left of the ship gate, and everything after it. This session has no shell, so nothing can be run from here: take the results above as given, and where a step needs a command, say so and carry on. I do the pushing myself, so leave that to me.
