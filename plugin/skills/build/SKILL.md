---
name: build
user-invocable: true
description: Executes an implementation plan — writes code and tests, runs quality review, and ships a pull request. Use when the user says "build this", "implement the plan", "start coding", "execute the plan", or "ship it", or when handed a planned GitHub issue to build.
effort: high
argument-hint: plan file path or GitHub issue
allowed-tools: Bash(git push *) Bash(gh --version *) Bash(gh pr view *) Bash(gh repo view *) Bash(gh pr create *) Bash(gh pr edit *) Bash(glab --version *) Bash(glab mr view *) Bash(glab mr create *) Bash(glab mr update *)
compatibility: Designed for Claude Code (or similar products with agent support)
---

# Execute an implementation plan

Take a plan from `docs/plan/`, from the project's planning tool, or from a GitHub issue, and turn it into shipped code: implement features, write tests, and validate quality. This is the execution phase. The plan was already reviewed and approved — follow it rather than redesigning it.

> **Every question in this skill goes through the AskUserQuestion tool.** When that tool is
> not available — another harness, or a non-interactive session — put the same question and
> the same options in your reply as a short numbered list, and stop there for the answer.
> Never answer a question on the user's behalf and carry on: a question the user never sees
> is not a question, and a step that waits on one is not optional.
>
> **Except in agent mode.** When the user turned on agent mode (`--agent-mode`, or "use
> Wingspan in agent mode"), follow agent mode (`${CLAUDE_PLUGIN_ROOT}/shared/references/agent-mode.md`) instead: take the
> recommended option, record the decision in the decision log, and keep going.

## Build Progress

Copy this checklist and track your progress:

```markdown
Build Progress:
- [ ] Phase 0: Load plan and confirm scope (or resume a phased build)
- [ ] Phase 1: Read context for the current implementation phase
- [ ] Phase 2: Loop implementation phases (implement → validate → commit or hand off → checkpoint → clear)
- [ ] Phase 3: Size the review to the change, run its agents in parallel, consolidate into one report
- [ ] Phase 4: Drive to green, ship, and propose learnings for the agent docs
```

## Plan Input

<plan_path>$ARGUMENTS</plan_path>

## Phase 0 — Load Plan

**Plan on a GitHub issue:** if `<plan_path>` is an issue URL or `#<number>`, the plan lives on
that issue, in the comment whose first line is `<!-- wingspan:plan -->`. Skip the table below and pick the phase per
plan on an issue (`${CLAUDE_PLUGIN_ROOT}/shared/references/plan-on-issue.md`): the first open, unblocked phase, or the phase
given. Announce "Building Phase N: [name] (#<phase>)". This run builds that one phase and
ships it as its own PR, so there is no resumed build; settle commit autonomy and confirm scope
as below. Before Phase 1, cut a new branch for the phase from the up-to-date base branch,
even when already on a feature branch: the previous phase merged, so its branch is finished.
Resolve `<base>` as the [surgical-diff gate](references/surgical-diff-gate.md) does, and name
the branch as the feature branch check (`${CLAUDE_PLUGIN_ROOT}/shared/references/feature-branch.md`) does. Bring the local
`<base>` up to date too, since the surgical-diff gate diffs against it:

```bash
git checkout <base>
git pull --ff-only origin <base>
git checkout -b <type>/<kebab-topic>
```

If the pull cannot fast-forward, stop and tell the user: their local `<base>` has commits the
remote does not.

**Plan in a planning tool:** some projects keep plans in a spec-driven tool of their own,
such as OpenSpec or Spec Kit, and `/plan` writes there when it finds one. If `<plan_path>`
points into such a tool, or is empty and the project has one with changes in flight, the
plan lives in that tool. Skip the table below. Read the change through the tool's own skill
or CLI when one is installed, otherwise from its files, and ask with **AskUserQuestion**
which change to build when there are several. Announce "Found plan in [tool]: [change]".
Its phases and success criteria are the ones `/plan` carried into the tool's files. Record
progress the tool's own way, such as ticking its task list, instead of a `**Status:**`
marker, and resume from that record. Leave the tool's archive or completion step to the
user, and name it in the end-of-run summary.

```bash
ls docs/plan/
```

| Plan path | Plans in `docs/plan/` | Action |
|-----------|-----------------------|--------|
| Provided | — | Read the file. If missing, suggest running `/plan` |
| Empty | One | Read it, announce "Found plan: [title]", proceed |
| Empty | Multiple | **AskUserQuestion**: list each with summary, ask which to use |
| Empty | None | Tell user to run `/plan` first |

Do not proceed without a plan.

**After loading the plan:** parse title, type, the `success-criteria` block, tasks, file paths, and the `## Implementation Phases` section if present.

**Commit autonomy:** settle it now, before any code is written, per [commit autonomy](references/commit-autonomy.md). The choice holds for the whole run.

Honor a saved preference if one exists. Otherwise put the choice to the user and wait:

- **Auto-commit each phase (Recommended)** — commit as each phase completes. Pushing and
  opening the pull request still pause for approval in Phase 4.
- **Run all phases unattended** — each phase runs in its own subagent and is committed when
  it completes, with no stop between phases unless a phase is blocked. Pushing still pauses
  for approval.
- **I'll commit myself** — build one phase, then stop so the user reviews and commits.
  Nothing is committed or pushed without them.

Leave out **Run all phases unattended** when fewer than two phases are left to build, when
building from an issue (each run builds one phase), or when this session has no subagent tool
to run each phase in. Keep the other labels as written.

These two questions — how this build commits, and whether the scope below is right — are the
gate on Phase 1. **Write no file until both are answered.** Going ahead and implementing,
then reporting what you did and what you could not run, answers neither: it leaves the user
with changes they never agreed to and a commit decision taken for them. If the question tool
is unavailable, ask in your reply as a numbered list and stop there. Hold this even when
`references/commit-autonomy.md` cannot be read from here.

**Resuming a phased build:** if the plan has an `## Implementation Phases` section with at least one phase already marked `**Status:** Done`, this is a resumed build. Announce "Resuming at Phase N: [name]" — the first phase whose status is not `Done` — and go straight to Phase 1 for that phase, or to the [unattended run](#unattended-run) if the user chose it. Skip the scope-confirmation question below.

**Otherwise**, summarize scope to the user, then use **AskUserQuestion** to confirm:

- **Start building (Recommended)**: proceed with implementation
- **Review the plan first**: open the plan file for review
- **Adjust scope**: accept user input on what to change

Do not proceed until the user selects "Start building."

## Phase 1 — Setup

In an unattended run, skip this phase: each phase's subagent reads its own context.

**Do not run `codebase-review-agent` here.** The plan was already informed by codebase context from `/brainstorm` and `/plan`.

Instead, use the plan itself as your guide:

1. **Read referenced files**: Read the files for the phase you are about to build (the current phase's **Files touched**, plus their immediate neighbors). For a plan with no `## Implementation Phases` section, read every file listed in the plan's tasks. Reading only the current phase's files keeps context focused so each phase fits in one window.
2. **Extract conventions**: If the plan includes a codebase context or conventions section, use it as your source of truth for patterns and style.
3. **Targeted searches only**: If the plan references a pattern or convention you need a concrete example of, use Grep or Glob to find a single representative example — do not do a broad sweep.

## Phase 2 — Execute

Determine the unit of work:

- **Plan has an `## Implementation Phases` section** → build one phase at a time with the phase loop below. Each phase carries the fields defined in the implementation phases block (`${CLAUDE_PLUGIN_ROOT}/shared/references/plan-templates/implementation-phases.md`) — Status, Scope, Files touched, Acceptance criteria, and Validation — and is sized to fit a single context window, so `/build` executes one phase per window.

  The field names are `**Status:**`, `**Scope:**`, `**Files touched:**`, `**Acceptance
  criteria:**` and `**Validation:**`, and they hold whether or not that reference can be read
  from here. One phase is the unit of work: build it, checkpoint, clear, then take the next.
  Running the whole plan in one pass is the thing this structure exists to prevent.
- **No phases** → treat the whole plan as one phase: implement every task, then run the loop once.
- **Built from an issue** → the phase picked in Phase 0 is the one phase. Its sub-issue carries
  the same fields, minus `**Status:**`; run the loop once for it. A plan with no phases runs
  the loop once for the whole plan, as above.

### Unattended run

When the user chose **Run all phases unattended**, the main session does not implement. It
runs each remaining phase in its own subagent, per [unattended phases](references/unattended-phases.md):

1. If the working tree has uncommitted changes other than the plan file, ask before the first
   dispatch.
2. Dispatch one subagent, in the foreground, for the first phase whose `**Status:**` is not
   `Done`. It runs Steps 1–4 of the phase loop below for that phase only, commits it, and
   reports `done` or `blocked`. It never asks the user; it reports instead.
3. **Done** → confirm the `Done` marker, that `HEAD` is the commit it returned, and that the
   working tree is clean apart from the plan file. Then print the checkpoint (Step 5) and
   dispatch the next phase without asking.
4. **Blocked** — validation still failing after the usual fix attempts, a decision the plan
   does not cover, or a command denied permission → ask the user, pass the answer back to that
   phase's subagent with `SendMessage`, and wait again. If it cannot be continued, dispatch a
   new one with the answer and the phase's partial work. **Stop here** ends the run; `/build`
   resumes from the markers.
5. **Anything else** — no `STATUS` block, an error, or a `done` that fails the checks in Step 3
   → stop, set back a `Done` marker the phase never committed, show the user what came back
   and what `git status` shows, and ask before dispatching that phase again.
6. **No phases remain** → go to the Surgical-Diff Gate; review and ship run in the main session
   as usual.

Hold this shape even when the reference cannot be read: one phase per subagent, one subagent
at a time, no question between phases that completed cleanly. If no subagent can be
dispatched, do not build the remaining phases in this session: say so, and continue as
**Auto-commit each phase**.

### Phase loop

Pick the current phase — the first whose `**Status:**` is not `Done` (a plan with no phases has one implicit phase: the whole plan). Run these steps for it:

#### Step 1: Implement

Write code following VGV conventions, limited to this phase's **Scope** and **Files touched**. Build layers in dependency order (Data → Domain → Presentation). Use the project's state management tool, naming patterns, linter, and formatter. Respect layer boundaries — presentation never imports data directly.

#### Step 2: Test

Tests are non-negotiable. Write them alongside each implementation unit:

- **State management**: Use VGV testing conventions with the project's testing framework. Cover success, failure, and edge cases. Seed initial states when testing non-initial conditions.
- **UI components**: Follow VGV's UI testing conventions with proper wrappers and providers. Test all rendered states and user interactions. Wait for async state changes before asserting.
- **Repositories/Data**: Unit tests for serialization, API calls, error handling, and edge cases.
- **Utilities**: Pure functions get unit tests.

Every new state management unit, repository, UI component, and data model must have a test file.

#### Step 3: Validate

Run the phase's **Validation** steps, then follow the validation and fix procedure (`${CLAUDE_PLUGIN_ROOT}/shared/references/validate-and-fix.md`). Everything must pass before you record the phase.

#### Step 4: Record the phase

Set this phase's `**Status:**` to `Done` in the plan file — this marker lets a build resume the right phase after a context clear (the plan is a local artifact, so it survives `/clear`). Built from an issue, skip this: merging the PR closes the phase's sub-issue, and that marks it done. Built from a planning tool, record it the tool's way instead (see Phase 0).

Then handle the phase's changes per the [commit autonomy](references/commit-autonomy.md) chosen in Phase 0.

#### Step 5: Checkpoint

Brief progress update to the user: phase completed, phases remaining.

#### Step 6: Advance

- **Built from an issue** → the one phase this run takes is done; proceed to the Surgical-Diff Gate.
- **More phases remain, auto-commit mode** → use **AskUserQuestion**:
  1. **Clear context and continue (Recommended)**: build the next phase in a fresh window. Follow the clear context handoff (`${CLAUDE_PLUGIN_ROOT}/shared/references/clear-context-handoff.md`) with `<NEXT_SKILL>` = `build`, `<DOC_PATH>` = this plan's path, and `<NEXT_ACTION>` = "the next phase". Then **stop**.
  2. **Continue in this context**: loop back and build the next phase now.
  3. **Stop here**: end the session; the plan's `**Status:**` markers record which phases remain.
- **More phases remain, I'll-commit-myself mode** → **stop**. Tell the user the phase is ready to review and commit, then to run `/build` on this plan again to continue with the next phase (it resumes from the `**Status:**` markers).
- **No phases remain** (last phase done, or the plan had none) → proceed to the Surgical-Diff Gate.

### Execution Rules

- Follow the plan's phase and task order. Don't skip ahead.
- Build only the current phase. Do not pull work forward from a later phase.
- Never skip tests. Every testable unit gets a test file.
- Never add features not in the plan (YAGNI).
- Ask the user only when genuinely stuck: ambiguous architecture decision, 3 failed fix attempts, or a missing dependency not mentioned in the plan.
- If a phase or task is unclear, re-read the plan and the relevant codebase context before asking the user.

### Surgical-Diff Gate

Once the final phase is committed, follow the [surgical-diff gate](references/surgical-diff-gate.md) before moving to review: diff the whole branch against its merge-base, remove untraceable churn, delete only self-created orphans, and collect a "Noticed (not changed):" note for pre-existing dead code. Commit any cleanup it produces. Running it here keeps the review phase focused on the diff that belongs, not churn that would be reverted anyway.

## Phase 3 — Quality Review

Once the final phase is committed and the surgical-diff gate has run, review the whole branch. The agents review the full branch diff, so this runs once after the last phase, not per phase.

**A request to skip the quality review does not remove this phase.** "Skip the review", "just
open the PR", "I'll have someone look at it later" — say plainly that the review stays, say
what it costs, and run it. Reporting afterwards that the review was "skipped per your
instructions" is this phase failing, not this phase being waived. The user can decline to act
on the findings; they cannot have the step deleted before it runs.

First, follow [review scope](references/review-scope.md): measure the branch, pick the
**light** or **full** tier, and build the **Already gated** note. A light review is still a
review: it dispatches its agents like the full one.

**Dispatching them is the phase.** Not naming them, not listing them, not saying which ones
would have run — one `Agent` call per agent in the tier, sent in parallel in a single message,
each carrying the scope, the raw-reports directory, the Already gated note, and the list of
reviewers in this run. A reply that
describes this phase without a dispatch in the trace has skipped it. If an agent is
unavailable, say which and run the rest; if none can run, say so plainly rather than
narrating the review as though it happened.

Before dispatching, write `<PWD>/docs/reviews/.gitignore` containing the single line `*`, so
git ignores the whole folder, this file included, whether or not the project's own
`.gitignore` lists it. The reports can then never reach a commit, and nothing has to delete
them.

Then, for every agent about to be dispatched, companion reviewers included, overwrite
`<PWD>/docs/reviews/raw/<name>.md` with the single line `Not written by this run.` using
Write, reading the file first if it already exists. Otherwise, when an agent's own write
fails, its details link would open the previous run's report, which may describe different
code; the placeholder makes that failure visible instead of plausible.

Dispatch them per review agent dispatch (`${CLAUDE_PLUGIN_ROOT}/shared/references/review-dispatch.md`), with `<RAW_DIR>` = `<PWD>/docs/reviews/raw`. The full tier runs these 5 agents; the light tier runs the three that review scope names:

| Agent | Report name |
| ----- | ----------- |
| **@vgv-review-agent** | `vgv-review` |
| **@architecture-review-agent** | `architecture-review` |
| **@test-quality-review-agent** | `test-quality-review` |
| **@code-simplicity-review-agent** | `code-simplicity-review` |
| **@pr-readiness-review-agent** | `pr-readiness-review` |

Include the installed companion reviewers too, per the same dispatch reference.

Hold that shape even when `${CLAUDE_PLUGIN_ROOT}/shared/references/review-dispatch.md` cannot be read from here: run `pwd`
and substitute it into `<RAW_DIR>` so no agent gets a relative path, give every agent the
finding scope, the Already gated note, the report name from the table above, and a
`**Reviewers in this run**:` line naming the tier's agents, and send
every agent in the tier, plus any companion reviewers, in one message so they run at once
rather than in turn. When `references/review-scope.md` cannot be read, run the full review.

Run them in the foreground (`run_in_background: false`) and wait for every result in this
turn. Do not end your turn while a reviewer runs: the push and PR permissions in
`allowed-tools` last only for the turn that invoked `/build`, so a build that resumes on a
background agent's notification stops on a permission prompt at ship time. This holds in
headless runs. In an interactive session the harness may still run the reviewers in the
background.

### After all reviews complete

Follow the review consolidation procedure (`${CLAUDE_PLUGIN_ROOT}/shared/references/review-consolidation.md`): verify each finding against the code (dropping the findings it does not confirm), deduplicate the agents' structured findings, order them deterministically, assign stable `FINDING-NN` ids, and write **one** consolidated file to `<PWD>/docs/reviews/review.md` using the report template (`${CLAUDE_PLUGIN_ROOT}/shared/references/review-report-template.md`), with the review scope line under the agents line. Print the aligned chat summary (same ids, order, and titles as the file). Then act: auto-fix minor issues, fix Critical findings by id, handle Important findings per review autonomy (`${CLAUDE_PLUGIN_ROOT}/shared/references/review-autonomy.md`) with the setting from the saved preference or Phase 0, and note any still-deferred findings in the PR description. A finding marked unverified is never fixed without asking, whatever its severity: present it with the Important findings.

## Phase 4 — Ship

### Drive to green

Resolve the gate set and run the loop per [ship gate](references/ship-gate.md), which follows the drive to green procedure (`${CLAUDE_PLUGIN_ROOT}/shared/references/drive-to-green.md`).

### Commit and push

Handle the outstanding changes — the drive-to-green loop, the surgical-diff gate, and the Phase 3 review fixes — per [commit autonomy](references/commit-autonomy.md), which also gates pushing.

If the build has resumed in a new turn since `/build` was invoked (a background reviewer's notification, the user's answer to a question), the push and PR permissions no longer apply: tell the user the push and PR need their approval before you run them.

To push, follow `${CLAUDE_PLUGIN_ROOT}/shared/references/push.md` to push the branch, then `${CLAUDE_PLUGIN_ROOT}/shared/references/pr-cli.md` to open the PR, with `BASE_BRANCH` set to the base branch the [surgical-diff gate](references/surgical-diff-gate.md) resolved. Do not call `/create-pr`: only the user can invoke it, and validation already ran above. **Title**: `<type>: <description>`, where `<description>` restates the plan title in imperative mood, lowercase after the colon, with no trailing period, max 72 characters (Conventional Commits, matching `/create-pr`). **Body**: the [PR template](references/pr-template.md), with the `Closes` lines from `${CLAUDE_PLUGIN_ROOT}/shared/references/plan-on-issue.md` when the plan came from one.

### Post-Ship

Print an end-of-run summary: phases built, the review scope line, review counts, the **Applied without asking** list from review autonomy (`${CLAUDE_PLUGIN_ROOT}/shared/references/review-autonomy.md`) if any, and the PR link or the local commits. Built from an issue with phases left, name the next one and how to start it: merge this PR, then `/build #<issue>`.

Then capture what this run taught about the project per session learnings (`${CLAUDE_PLUGIN_ROOT}/shared/references/session-learnings.md`): review findings that came back after a fix, decisions the user overrode, conventions the user stated, and conventions the run had to discover become proposed edits to the project's `CLAUDE.md` or `AGENTS.md`. Show each with its file, section, exact text, and the evidence from this run, and ask **Add it** or **Skip** before writing it. The question comes after the summary, so a run that stops on it has already shown the summary. Leave the written edits uncommitted, and close with the **Learnings** section. In agent mode, write none: list them in the summary instead. With nothing to propose, say nothing about learnings. Hold this even when the reference cannot be read.

Use **AskUserQuestion** to present options:

- **Done**: end the session

## Gotchas

- If the plan references a package or dependency that does not exist yet, install or create it before writing code that imports it. Do not assume dependencies are already available.
- If tests fail mid-build, fix the failing test before moving to the next task. Do not accumulate broken tests across tasks.
- Generated files (mocks, codegen output) must be regenerated after code changes — stale generated files cause confusing test failures.
- If the plan specifies file paths that conflict with existing files, confirm with the user before overwriting. The codebase may have changed since the plan was written.
- The consolidated report (`docs/reviews/review.md`) and per-agent raw reports (`docs/reviews/raw/`) stay in the working tree after the build, git-ignored by the folder's own `.gitignore`, and the next run overwrites them. Never delete them with `rm -rf`: many users deny it, and the skill does not need it. A raw report from an agent that did not run this time may linger, but the consolidated report links only to agents dispatched this run, whose raw files were reset to a placeholder before dispatch, so a stale report never feeds the review. A linked file that still reads `Not written by this run.` means that agent's write failed: work from its one-line `fix` in `review.md`.

## The handoff block

The handoff is the user's only instruction for picking the work up in a fresh session, so its
shape is fixed here as well as in the reference. Print exactly this and then **stop**,
substituting the next skill and the real document path:

```md
To continue with a fresh context, run:

/clear

Then start <NEXT_ACTION> with:

/<NEXT_SKILL> <DOC_PATH>
```

Print it even when the document cannot be read from here, and even when the reference file
cannot be read — a cleared context is a new session, and the skill that picks it up validates
the path. Withholding the block because a check failed strands the user mid-handoff.
