---
name: plan
user-invocable: true
description: Turns high-level brainstorming and ideas into well-structured, actionable implementation plans. Use when the user says "plan this", "create a plan", "how should we implement", or "write an implementation plan", or when handed a GitHub issue to plan.
effort: high
argument-hint: feature, bug fix, or improvement to plan, or a GitHub issue
compatibility: Designed for Claude Code (or similar products with agent support)
---

# Create a new implementation plan (or bug fix)

Transform feature descriptions, bug reports, or improvement ideas into well-structured markdown files that follow VGV conventions and best practices, at a detail level matched to the work.

> **Every question in this skill goes through the AskUserQuestion tool.** When that tool is
> not available — another harness, or a non-interactive session — put the same question and
> the same options in your reply as a short numbered list, and stop there for the answer.
> Never answer a question on the user's behalf and carry on: a question the user never sees
> is not a question, and a step that waits on one is not optional.
>
> **Except in agent mode.** When the user turned on agent mode (`--agent-mode`, or "use
> Wingspan in agent mode"), follow agent mode (`${CLAUDE_PLUGIN_ROOT}/shared/references/agent-mode.md`) instead: take the
> recommended option, record the decision in the decision log, and keep going.

**Never write code at this stage.** The output is a plan.

## Feature Description

<feature_description>$ARGUMENTS</feature_description>

### 0. Idea Refinement

Check for brainstorm output first — before asking the user anything.

If `<feature_description>` contains a GitHub issue URL or `#<number>`, the brainstorm lives in that issue. Read it and skip the local search:

```bash
gh issue view <url-or-number> --json title,body
```

Treat the issue body as the brainstorm document, announce "Found brainstorm issue: [title]", and proceed. If the command fails, fall back to the local search below.

**Planned from an issue, the plan goes back to it**: one plan comment, and one sub-issue per
phase, each blocked by the one before. Follow plan on an issue (`${CLAUDE_PLUGIN_ROOT}/shared/references/plan-on-issue.md`)
from here on. Its _Before planning_ check runs now, and the steps below say where the rest
applies.

```bash
ls docs/brainstorm/
```

A brainstorm is relevant if created within the last 7 days and its topic semantically matches the feature description (if provided).

| Brainstorms found | Feature description provided? | Action |
|-------------------|------------------------------|--------|
| One relevant | Yes | Read it, announce "Found brainstorm from [date]: [topic]", extract key decisions, proceed |
| One relevant | No | **AskUserQuestion**: "Plan this brainstorm?" — (Recommended) use it, or describe something different |
| Multiple relevant | Either | **AskUserQuestion**: list candidates, ask which to use |
| None / not relevant | No | Ask: "What would you like to plan?" |
| None / not relevant | Yes | Run /brainstorm to clarify the idea first |

Do not proceed until you have a clear feature description — from arguments, a brainstorm, or the user.

**Skip option**: if the description is already detailed enough, ask the user if they want to skip idea refinement and proceed directly to planning.

### 1. Tasks to complete

#### 1.1 Local research (always runs, and runs in parallel)

**Do not re-run `codebase-review-agent` here.** Codebase context was already captured in the brainstorm from `/brainstorm`.

Instead, extract what's needed from the brainstorm and run targeted searches:

1. **From the brainstorm doc**: Extract the architecture patterns, conventions, and relevant file paths already identified.
2. **Targeted codebase search**: Use Glob and Grep to search only the areas this plan will touch — the specific packages, layers, or features mentioned in the feature description and brainstorm.
   - Example: If planning a new repository, search for existing repository patterns in the relevant package.
   - Example: If planning a new state management unit, search for existing implementations in the same feature area.
3. **Read referenced files**: Read any specific files called out in the brainstorm as relevant context.
4. **Project planning tool**: Look for a spec-driven planning tool the project already uses,
   such as OpenSpec or Spec Kit. Signals: a folder the tool owns at the repository root, its
   skills or commands installed in the project, or `CLAUDE.md`/`AGENTS.md` naming it as the
   home of plans and specs. Announce "Found planning tool: [name]" and read its existing
   specs and in-flight changes as research. If the signals are unclear, ask with
   **AskUserQuestion**: plan in that tool (Recommended), or in `docs/plan/`.

#### 1.1.1 Research decision

Based on the findings from `0. Idea Refinement` and `1.1 Local research`, decide whether external research is needed:

| Signal | Decision |
|--------|----------|
| High-risk topic (security, payments, external APIs, personal data) | Always research — cost of missing something is too high |
| Strong local context (good patterns, CLAUDE.md or AGENTS.md guidance, clear user intent) | Skip external research |
| Uncertainty or unfamiliar territory (no codebase examples, new technology) | Research |

Announce the decision briefly and proceed. User can redirect if needed.

#### 1.1.2 Conditional external research

Only run this step if `1.1.1 Research decision` determines that external research is needed.

Run these agents in parallel to gather external information:

- **@official-docs-research-agent**: Fetches and synthesizes official documentation for relevant frameworks, libraries, and APIs.
- **@best-practices-research-agent**: Researches and synthesizes best practices for the project's technology stack, following VGV conventions first, then official documentation, and finally industry standards.

#### 1.1.3 Consolidate research findings

After all research steps complete, consolidate findings:

- Document relevant file paths from repo research (e.g., `src/authentication/forms/authentication_form:42`)
- **Include relevant institutional learnings** from project documentation (key insights, gotchas to avoid)
- Note external documentation URLs and best practices (if external research was done)
- List related issues or PRs discovered
- Capture conventions from the project's conventions files (`CLAUDE.md` and/or `AGENTS.md`)

**Optional validation:** Briefly summarize findings and ask if anything looks off or missing before proceeding to planning.

### 2. Title, filename, and structure

Draft the plan's title, derive its filename, and gather supporting material per
[plan authoring](references/plan-authoring.md).

### 3. User Flow Analysis

After planning the issue structure, run the **user-flow-analysis-agent** to analyze the plan for flow completeness and gap identification:

- Task @user-flow-analysis-agent(feature_description, research_findings, writing_rules)

`writing_rules` is the full text of `${CLAUDE_PLUGIN_ROOT}/shared/references/elements-of-style.md`.
Paste it verbatim into the prompt so the agent writes its gaps and questions to those rules.

**Flow Analysis Output:**

- [ ] Review flow analysis results
- [ ] Incorporate any identified gaps or edge cases into the issue
- [ ] Update success criteria based on flow analysis findings

### 4. Success Criteria Gate

Before selecting a template, derive the plan's success criteria and make each one machine-checkable. This block is the contract `/build` consumes, so it must be precise.

**For each criterion, apply one rule — can a command prove this without human judgment?**

- **Yes** → attach `verify: <command>` (exit code 0 = pass).
- **No, but a human can check it** → attach `verify: manual <numbered steps>`.
- **Neither (vacuous or unmeasurable, e.g. "make it work", "code is clean")** → reject it and rewrite it into a concrete, provable criterion.

Surface every rejected or rewritten criterion to the user with **AskUserQuestion** before writing the plan file — do not silently change the spec they approved.

Planning from an issue, start from the acceptance criteria it already states, and surface any you rewrite the same way.

These criteria populate the `success-criteria` block defined in `${CLAUDE_PLUGIN_ROOT}/shared/references/plan-templates/success-criteria.md`; fill it in when you write the plan file in Step 6. That reference shows the block's shape and the `verify:` convention.

`/build` reads the block back, so its shape holds even when the reference cannot be read from
here. The plan carries a `## Success Criteria` section, and every criterion names what proves
it after `verify:` — a shell command whose exit 0 is the pass, or `verify: manual` followed by
numbered human steps. A criterion with nothing to run against it — "make it work", "the
feature is done" — is not a criterion; rewrite it as something a command or a numbered
procedure can settle.

`verify:` commands reflect the project's own toolchain. If the project has a companion verification skill available, its gates are the canonical `verify:` commands.

### 5. Select implementation detail template

**Default to Standard.** Use a different level only when the task clearly warrants it.

| Level | When to use | Template |
|-------|-------------|----------|
| **Minimal** | Simple bugs, small enhancements, straightforward implementation | minimal (`${CLAUDE_PLUGIN_ROOT}/shared/references/plan-templates/minimal.md`) |
| **Standard** (default) | Most features and bug fixes needing moderate detail | standard (`${CLAUDE_PLUGIN_ROOT}/shared/references/plan-templates/standard.md`) |
| **Extensive** | Major features, architectural changes, significant risk or uncertainty | extensive (`${CLAUDE_PLUGIN_ROOT}/shared/references/plan-templates/extensive.md`) |

Whatever the level, a plan that carries more than one phase embeds the
Implementation Phases block (`${CLAUDE_PLUGIN_ROOT}/shared/references/plan-templates/implementation-phases.md`) verbatim: `## Implementation Phases`,
one `### Phase N:` each, and the `**Status:**`, `**Scope:**`, `**Files touched:**`,
`**Acceptance criteria:**` and `**Validation:**` fields. `/build` parses those names to execute one
phase per context window — renaming them to anything of your own, however clear, breaks execution.

### 5.1. Set up workspace

Run the feature branch check (`${CLAUDE_PLUGIN_ROOT}/shared/references/feature-branch.md`) before writing anything to disk.
Planning from an issue, skip it: the draft leaves the repository once it is published. If
the user declines to publish, run it then, before the plan continues as a local plan.

### 6. Write and review the plan file

Write the file, then check it against the formatting and pre-submission rules in
[plan authoring](references/plan-authoring.md).

**When the project has a planning tool** (found in Step 1.1), the plan lives in that tool,
not in `docs/plan/`. Create it through the tool's own skill or CLI when one is installed,
otherwise in the layout its documentation gives. Keep this skill's research, success
criteria, and plan review: carry the criteria and phases into the tool's files. Run the
tool's own validation if it has one, and fix what it reports before presenting options.
The tool's change path replaces the plan file path everywhere below.

## Output Format

**Filename:** `docs/plan/YYYY-MM-DD-<type>-<descriptive-name>-plan.md`, derived in Step 2 —
e.g. `docs/plan/2026-01-15-feat-user-authentication-flow-plan.md`.

## Plan Review

After writing the plan file and before presenting options, run a mandatory quality pass on it. This is the technical review that `/refine-approach` runs on externally-authored plans — plans created here are reviewed here.

- **Minimal template** → skip this section. The overhead is not worth it for a small plan.
- **Standard or Extensive template** → follow the plan review procedure (`${CLAUDE_PLUGIN_ROOT}/shared/references/plan-review.md`) with `<PLAN_PATH>` set to the plan file. It runs the simplicity, VGV, and scope-splitting agents in parallel, applies their findings to the plan inline, and — if the plan is too large for one PR — offers to restructure the work into phases (still one PR) or split it into part-N files (one PR per part).

Planning from an issue, a recommended split offers only phases or no phases: each phase
already ships as its own PR (see `${CLAUDE_PLUGIN_ROOT}/shared/references/plan-on-issue.md`).

Return here once the review completes, then present the options below.

## Publish to the issue

Planning from an issue, publish the reviewed plan per
plan on an issue (`${CLAUDE_PLUGIN_ROOT}/shared/references/plan-on-issue.md`): confirm first, then post the plan comment,
whose first line is `<!-- wingspan:plan -->`, create the phase sub-issues, and fill their
numbers into the comment. Once published, `ISSUE_URL` replaces the plan file path
everywhere below, **Read the plan here** prints the plan comment as posted (fetch it from
the issue: the sub-issue numbers are filled in after the draft), **Open the plan file in
my code editor** opens the issue instead (`gh issue view <number> --web`), and **Review and
refine** is dropped: refine through **Edit** before publishing, not after. If the user
declines, the local plan file stands and nothing below changes.

## Post-Generation Options

After the review completes, use the **AskUserQuestion tool** and present the following options:

**Options:**

1. **Clear context and build (Recommended)**: clear context for a fresh start, then build
2. **Start building**: execute this plan with `/build`
3. **Read the plan here**: show the full plan in this session, then choose again
4. **Review and refine**: improve the plan through self-review

**If the user selects "Clear context and build"** → Follow the clear context handoff (`${CLAUDE_PLUGIN_ROOT}/shared/references/clear-context-handoff.md`) for `/build` with the actual plan file path. Then stop.

**For other selections:**

- **Start building** → Call the `/build` skill with the plan file path
- **Read the plan here** → Read the file, then write the whole plan into your reply,
  exactly as written, not a summary: the user is deciding whether to build on it, and a
  summary hides the part they would object to. Reading the file is not showing it: the user
  does not see tool output. Do not edit the plan while showing it; changes go through
  **Other**, or **Review and refine** while the plan is still local. Then ask again with
  the same options, this one replaced by **Open the plan file in my code editor**: open
  the plan file for review (the issue, once published).
- **Open the plan file in my code editor** → Run `open docs/plan/<plan_filename>.md` to open the file in the user's default editor
- **Review and refine** → Load `/refine-approach` skill. It runs a document critique, since the plan review above already covered the technical review.
- **Other** (automatically provided) → Accept free text for rework or specific changes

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
