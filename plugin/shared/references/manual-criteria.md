# Manual Criteria

A `verify: manual <steps>` criterion, or a phase `**Validation:**` that starts with `manual`, has no command to run. Check it in the running product before asking a person to.

Wingspan does not know how to run the product; the project does. A project verification skill owns the how: which build, which device or browser, which test data. Wingspan owns when the check runs and what counts as checked.

## Step 1 — Find the project's verification skill

Take the first match:

1. A skill named `verify` in the session's skill list that belongs to the project (its name carries no `<plugin>:` prefix).
2. `.claude/skills/**/verify/SKILL.md` in the project. With more than one, take the one whose directory is nearest the files this build changed.

| Condition | Action |
| --------- | ------ |
| No verification skill | Go to Step 3 with every criterion **Unchecked**. Say once that a project skill named `verify` lets Wingspan check these criteria itself. |
| Skill found | Go to Step 2. |

## Step 2 — Check each criterion

Invoke the skill once with every criterion's steps, word for word, so the product starts once. Record one result per criterion:

| Result | When | Requires |
| ------ | ---- | -------- |
| **Verified** | The skill performed the steps and observed the expected result | Evidence: a screenshot path, a log line, or the output observed |
| **Failed** | The skill performed the steps and observed something else | What it observed in place of the expected result |
| **Unchecked** | The skill could not perform the steps: no device, a missing tool, a judgment only a person can make | The reason |

A result with no evidence is **Unchecked**. Never record **Verified** because the code should make the criterion true.

A **Failed** criterion is a failure like a red test. Fix the cause, re-run the gate that was green before the fix, and check the criterion again. After 3 attempts on one criterion, stop and ask the user with **AskUserQuestion**, reporting what the skill observed each time.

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
```
