# Manual Criteria

A `verify: manual <steps>` criterion, or a phase `**Validation:**` that starts with `manual`, has no command to run. Check it in the running product before asking a person to.

Wingspan does not know how to run the product; the project does. A project verification skill owns the how: which build, which device or browser, which test data. Wingspan owns when the check runs and what counts as checked.

## Step 1 — Find the project's verification skill

A verification skill is a skill named `verify` in a `.claude/skills/` directory of the project. It covers the files under the directory that holds that `.claude`.

Start from the files this build changed. Each file is covered by the nearest `verify` skill above it: look in its directory and in each parent, up to the repository root, for `.claude/skills/verify/SKILL.md`.

Run a criterion through the skill that covers the files it is about. A criterion about files that no skill covers, or about files under more than one skill, is **Unchecked**.

A `verify` skill anywhere else in the repository covers another part of it. One from a plugin, or from the user's personal skills, is not the project's. Use neither: each may drive another product, device or test data.

| Condition | Action |
| --------- | ------ |
| No changed file has a covering skill | Go to Step 3 with every criterion **Unchecked**. Say once that a project skill named `verify` lets Wingspan check these criteria itself. |
| At least one criterion has a covering skill | Go to Step 2. |

## Step 2 — Check each criterion

Invoke each skill once with the steps of every criterion it covers, word for word, so the product starts once. Record one result per criterion:

| Result | When | Requires |
| ------ | ---- | -------- |
| **Verified** | The skill performed the steps and observed the expected result | Evidence: a screenshot path, a log line, or the output observed |
| **Failed** | The skill performed the steps and observed something else | What it observed in place of the expected result |
| **Unchecked** | The skill could not perform the steps: no device, a missing tool, a judgment only a person can make | The reason |

A result with no evidence is **Unchecked**. Never record **Verified** because the code should make the criterion true.

A **Verified** result stands only for the code it was observed on. Evidence must come from the code that ships.

A **Failed** criterion is a failure like a red test. Fix the cause and re-run the gate that was green before the fix. Then run **every** manual criterion through the skill again, not only the one that failed: a fix can break a criterion that passed, and its earlier evidence describes code that no longer exists. After 3 rounds with a criterion still failing, stop and ask the user with **AskUserQuestion**, reporting what the skill observed each time.

If the code changes for any other reason after the criteria were checked, check them all again before shipping.

## Step 3 — Confirm what is left

| Condition | Action |
| --------- | ------ |
| Every criterion is **Verified** | Ask nothing. |
| Some are **Unchecked** | Present only those with **AskUserQuestion** as a checklist, each with its reason, and continue only on explicit confirmation. |

## Step 4 — Report

Return every criterion with its result. The caller records them where a reviewer can audit them:

```text
- <criterion> — Verified by the project's `verify` skill: <evidence>
- <criterion> — Confirmed by the user
- <criterion> — Pending human: <why the skill could not check it>
```

An **Unchecked** criterion the user has not confirmed is never reported as confirmed. In agent mode nobody is asked, so every one of them is **Pending human**.
