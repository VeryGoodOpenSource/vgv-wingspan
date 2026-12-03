---
name: rebase
user-invocable: true
disable-model-invocation: true
description: Rebases the current feature branch onto the base branch (main/master/develop). Use when the user says "rebase", "sync branch", or "update branch".
allowed-tools: Bash(${CLAUDE_PLUGIN_ROOT}/shared/scripts/detect-base-branch.sh) Bash(git fetch *) Bash(git rebase *) Bash(GIT_EDITOR=true git rebase *) Bash(git stash *) Bash(git rev-parse *) Bash(git rev-list *) Bash(git status *) Bash(git merge-base *) Bash(git diff *) Bash(git add *) Read Edit(./**) AskUserQuestion
effort: medium
compatibility: Designed for Claude Code (or similar products with git access)
---

# Rebase onto base branch

Rebase the current feature branch onto the latest base branch to keep it up-to-date and prevent merge conflicts from accumulating. This skill manages git state only — it never modifies project files.

> **Every question in this skill goes through the AskUserQuestion tool.** When that tool is
> not available — another harness, or a non-interactive session — put the same question and
> the same options in your reply as a short numbered list, and stop there for the answer.
> Never answer a question on the user's behalf and carry on: a question the user never sees
> is not a question, and a step that waits on one is not optional.
>
> **Except in agent mode.** When the user turned on agent mode (`--agent-mode`, or "use
> Wingspan in agent mode"), follow agent mode (`${CLAUDE_PLUGIN_ROOT}/shared/references/agent-mode.md`) instead: take the
> recommended option, record the decision in the decision log, and keep going.

## Step 1: Validate preconditions

Run these checks in order. If any fail, inform the user and stop.

### Detect current branch and base branch

```bash
git rev-parse --abbrev-ref HEAD
```

If the result is `main`, `master`, or `develop` — inform the user they're already on the base branch and stop.

Detect the base branch:

```bash
${CLAUDE_PLUGIN_ROOT}/shared/scripts/detect-base-branch.sh
```

If the script exits with an error, inform the user no base branch was found and stop.

### Check for uncommitted changes

```bash
git status --porcelain
```

If there are uncommitted changes, use **AskUserQuestion**:

**Question:** "You have uncommitted changes. Rebase requires a clean working tree. What would you like to do?"

**Options:**

1. **Stash and rebase (Recommended)** — `git stash` before rebasing, `git stash pop` after
2. **Cancel** — stop without changes

## Step 2: Fetch and check

```bash
git fetch origin <base-branch> --quiet
```

Compare the merge base with the remote base:

```bash
git merge-base HEAD origin/<base-branch>
git rev-parse origin/<base-branch>
```

If they match, the branch is already up-to-date. Inform the user and stop.

## Step 3: Rebase

```bash
git rebase origin/<base-branch>
```

### Clean rebase (no conflicts)

Report success briefly:

- How many commits were replayed (`git rev-list --count origin/<base-branch>..HEAD`)
- The branch is now up to date with `origin/<base-branch>`
- Suggest running the project's own build, test, and format/lint checks — a clean rebase can still introduce semantic conflicts
- If the branch was previously pushed, mention that a force-push (`git push --force-with-lease`) will be needed to update the remote — but do NOT push automatically

If changes were stashed in Step 1, restore them with `git stash pop` (see Step 4d if the pop conflicts).

## Step 4: Handling conflicts

When `git rebase` stops with conflicts:

### 4a. Identify conflicted files

```bash
git diff --name-only --diff-filter=U
```

### 4b. Resolve each conflicted file

Read the full file content and locate conflict markers (`<<<<<<<`, `=======`, `>>>>>>>`). For each conflict chunk, decide:

**Auto-resolve** (the right answer is clear):

- Both sides added imports or list items — combine both sets, deduplicate, maintain sort order
- Generated or lock files (anything produced by a build step or dependency resolver rather than edited by hand) — keep your feature branch's version (the change being replayed), then note that regeneration is needed after the rebase completes. Caution: during a rebase `--ours` is the base branch and `--theirs` is your commit — the reverse of a merge — so resolve by reading the content, not by reaching for `--ours`/`--theirs`.
- Formatting / whitespace-only diffs — accept either side
- One side added new code, the other didn't touch that region — take the addition
- One side modified code the other side deleted — prefer the modification, but call this out prominently in the summary and ask the user to confirm the deletion wasn't intentional, since keeping the change resurrects a file the other side removed

**Stop and ask the user** (the right answer requires judgment):

- Both sides changed the same function or logic block differently
- Business logic where correctness depends on product intent

Do not reduce these to a choice between the two sides. Work out what each side was trying to achieve, then draft a resolution that satisfies both intents — the sides conflict textually far more often than they conflict in purpose.

Ask with the **AskUserQuestion tool**, one question per conflict chunk. Option labels are too short to hold code, so first print the conflicting chunk and the resolution you drafted, then offer:

- **Merge both intents**: the drafted resolution. Offer this only when you can state each side's intent in one line and the two are compatible; drop it when the sides encode genuinely contradictory decisions.
- **Keep the base branch's version**: with a one-line summary of what it does.
- **Keep your feature branch's version**: with a one-line summary of what it does.
- **Abort the rebase**: back out to the pre-rebase state and resolve by hand.

Mark the merged resolution `(Recommended)` when you can explain both intents from the code you read. If you had to guess at either one, do not offer it at all — a plausible-looking synthesis of an intent you invented is the one outcome here that loses work silently. Leave every option unmarked when nothing favors one. The tool supplies its own "Other" option for a hand-written resolution, so never add a catch-all of your own.

When in doubt, ask. Losing someone's work is far worse than pausing to check.

After resolving all conflicts in a file, write the clean version and stage it:

```bash
git add <resolved-file>
```

### 4c. Continue the rebase

```bash
GIT_EDITOR=true git rebase --continue
```

`GIT_EDITOR=true` stops `git` from opening an interactive editor for the commit message, which would otherwise hang with no terminal attached.

Multi-commit rebases may produce conflicts at multiple steps. Repeat 4a-4c for each. If `git rebase --continue` fails for a reason other than conflicts — for example, a pre-commit hook rejects the commit — stop and report the failure rather than looping.

### 4d. After all conflicts are resolved, report

- Every conflict that was resolved, with a one-line explanation of what you chose
- Any files flagged for regeneration
- Suggest running the project's own build, test, and format/lint checks to verify correctness
- If the branch was previously pushed, mention that a force-push (`git push --force-with-lease`) will be needed — but do NOT push automatically

If changes were stashed in Step 1, restore them with `git stash pop`. If `stash pop` fails due to conflicts, inform the user and suggest `git stash show` to review the stashed changes.

## Recovery (if needed)

If the rebase enters a bad state or a conflict is too ambiguous to resolve safely:

```bash
git rebase --abort
```

This restores the branch to its exact pre-rebase state — nothing is lost. Explain what went wrong so the user can decide how to proceed.

If changes were stashed in Step 1, restore them with `git stash pop`.

## Gotchas

- Detached HEAD state (`HEAD` instead of a branch name) means the user is not on any branch. Inform them and stop — do not attempt to rebase.
- If the base branch does not exist locally but does on the remote, `git fetch` in Step 2 will create the remote tracking ref. The rebase uses `origin/<base-branch>`, not the local branch.

## Rules

- Never force-push unless the user explicitly asks.
- Never squash, reorder, or edit commits during the rebase — just replay them.
- Never proceed on a dirty working tree without the user's consent.
- Prefer keeping both sides' changes when combining — err on the side of inclusion.
- Stage only the files you resolved — never `git add -A`.
- After resolving conflicts, always recommend running the project's own build, test, and format/lint checks to verify.
- Modify project files only to resolve rebase conflicts — make no other code changes.
- If changes were stashed, always restore them — even if the rebase fails.
