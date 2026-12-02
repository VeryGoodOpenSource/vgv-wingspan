# 🦄 Contributing to VGV Wingspan

First of all, thank you for taking the time to contribute! 🎉👍 Before you do, please carefully read this guide.

## Getting Started

1. **Fork** the repository and clone your fork locally.
2. Create a new branch from `main` for your work.
3. Open the project in your editor of choice — any text editor works.

## Types of Contributions

| Contribution | Where |
| ------------ | ----- |
| **New skill** | `plugin/skills/<skill-name>/SKILL.md` |
| **Improve an existing skill** | Edit the relevant `plugin/skills/*/SKILL.md` or `reference.md` |
| **Hooks** | `plugin/hooks/` directory |
| **Bug reports & feature requests** | [GitHub Issues](https://github.com/VeryGoodOpenSource/vgv-wingspan/issues) |

## Adding a New Skill

### 1. Create the skill file

Create `plugin/skills/<skill-name>/SKILL.md`. The file must begin with YAML frontmatter:

```yaml
---
name: <skill-name>
user-invocable: true
description: When this skill should be triggered — be specific.
argument-hint: "feature or idea to explore"
---
```

| Field | Required | Rules |
| ----- | -------- | ----- |
| `name` | Yes | Lowercase letters, numbers, and hyphens only |
| `user-invocable` | Yes | `true` if the user can invoke this skill directly, `false` otherwise |
| `description` | Yes | What the skill does **and** when to trigger it. This is the whole trigger surface — there is no separate `when_to_use` field |
| `argument-hint` | No | Placeholder hint shown to the user |

After the frontmatter, structure the file as:

1. **H1 title** — human-readable skill name
2. **Core Standards** — enforced constraints, always first
3. **Content sections** — architecture, code examples, workflows, anti-patterns

### 2. Update `plugin.json` tags

Add relevant keywords to the `keywords` array in `plugin/.claude-plugin/plugin.json`.

### 3. Update the README skills table

Add a row to the skills table in `plugin/README.md`:

```markdown
| **Skill Name** | `/skill-name <args>` | Short description of what the skill covers |
```

### 4. Update the `AGENTS.md` repository structure

Add the new skill directory and its files to the repository structure tree in `AGENTS.md`.

### 5. Add eval cases

Create one case directory per prompt under `evals/<skill-name>/`. See [Eval Cases](#eval-cases).

## Eval Cases

Evals ask one question: does Claude route to the skill, and does the output follow it?
[`claude plugin eval`](https://code.claude.com/docs/en/plugin-evals) runs every case twice,
once with this plugin loaded and once with no plugin at all, so a grader that passes in both
arms is measuring the model rather than the skill. Run it from the repository root:

```bash
claude plugin eval . --scaffold
```

Adding a skill means adding an `evals/<skill>/<case-name>/` directory per case, each with a
`prompt.md`, a `case.yaml`, and one file per grader under `graders/`. There is no central
registry to update — cases are discovered from the tree — and the new case's `fixture.sh` is
a symlink to `evals/_fixture/fixture.sh`. Its `case.yaml` loads the plugin with
`plugins: ["../../../plugin"]`, because the suite lives outside `plugin/`.

[evals/README.md](evals/README.md) is the single source of truth — the case format, the
grader reference, prerequisites, what makes a case worth having, and what these evals
deliberately do not cover. Read it before writing a case, and add new eval documentation
there rather than here.

## Skill Writing Guidelines

- **Use clear directives** — no soft language ("consider", "prefer"). Say "Use X" or "Do not use Y".
- **Fence all code blocks** with language identifiers (e.g., ` ```dart `).
- **Provide complete, copy-pasteable snippets** — not fragments.
- **Reference packages by full name** (e.g., `package:mocktail`, not just "mocktail").
- **Show anti-patterns alongside correct patterns** when helpful, so readers understand both what to do and what to avoid.
- **Decision tables over prose chains** — replace long if/else narratives with a table or compact bulleted list.
- **One sentence per rule** — if a guideline needs a paragraph to explain, it may be too complex or doing too much.
- **Collapse conditional blocks** — when multiple branches share structure, describe the shared part once and list only what differs.
- **Apply the KEEP / DEMOTE / DELETE rubric below** to decide what earns a place in the `SKILL.md` at all.

## What belongs in a `SKILL.md`

A skill earns its tokens by carrying what the model *cannot* infer: the workflow's decision
points and the opinions this team holds about them. Generic advice the model already applies
displaces those opinions and slows routing.

Every section you write gets one of three verdicts.

**KEEP in `SKILL.md`** — the workflow, and the judgement calls it encodes:

- Gates and their thresholds — the hotfix blast radius, three fix attempts before escalating,
  the `success-criteria` contract `/build` consumes
- Decision tables that route the run — which template, whether to research externally, which
  agent set to dispatch
- VGV opinions the model would not reach by default — tests are non-negotiable, YAGNI, one
  implementation phase per context window, clear-context handoff offered first
- Harness facts — **AskUserQuestion**, `$ARGUMENTS`, `${CLAUDE_PLUGIN_ROOT}`, the skill
  directory boundary, `allowed-tools` patterns
- Safety rules — never push without approval, never stage secret files

**DEMOTE to `references/`** — needed at one point in the run, not at load time:

- Document templates and rendered output formats
- Any procedure two or more skills share (see [Sharing content across skills](#sharing-content-across-skills))
- Deep-dive detail that only one branch of the workflow reaches

**DELETE** — no new information at any load time:

- A trailing `## Important` or `## Key Principles` block that restates the body. The body is
  read in order, so a summary at the end informs nothing. When a line there is load-bearing,
  move it to the step it governs — or to the opening paragraph when it governs the whole skill.
- Instructions duplicated between the `description` and the body, or between two steps
- Handoff option lists repeated verbatim for a second branch of the same question

Two things this rubric does **not** apply to:

- **The frontmatter `description`.** It is the router and loads before the body, so every
  trigger phrase is load-bearing. Do not trim it for length, and do not assume a phrase is
  redundant because the body repeats it — routing happens before the body is ever read.
- **Hard constraints.** Directive density is not the defect; generic restatement is. A rule
  that changes what the model does stays, and stays hard.

Wingspan's skills are procedural — the steps *are* the content — so there is no line target.
The test is per section: does this change what the model does at the point it is read?

## Agent descriptions

An agent's `description` is concatenated into the agent listing on **every** request, so its
cost is paid each turn across all ten agents, whether or not any of them runs.

Write a description expressive enough to route on its own: what the agent inspects, what it
returns, and when to reach for it. Do not add `<examples>` blocks — a well-shaped description
routes better than worked examples and costs a fraction of the tokens. Wingspan's agents are
dispatched by name from the skills that need them, so examples bought no routing accuracy at
all; removing them cut roughly 2,400 tokens from every request.

## Shared Resources & Skill Boundaries

### The skill directory boundary

A markdown link in a `SKILL.md` can only point at a file inside its own skill directory. `skills_lint` fails any other target with a "Linked file does not exist" error, including a link to `../shared/references/foo.md` and a link written as `${CLAUDE_PLUGIN_ROOT}/…`. Name files outside the skill directory as plain text in a code span, as the next section shows.

### Sharing content across skills

When multiple skills need the same content (templates, instructions, procedures), store one canonical file in `plugin/shared/`. Skills and agents name it with `${CLAUDE_PLUGIN_ROOT}/shared/…`. There are no per-skill copies and no symlinks, so a harness installs the file once.

`tool/check-plugin-paths.sh` runs in CI and fails on a symlink under `plugin/`, a file under `plugin/skills/` named like a shared file, a bare `references/` or `scripts/` path to a shared file, a relative markdown link that does not resolve, and a `${CLAUDE_PLUGIN_ROOT}/…` path with no file behind it.

**Directory layout:**

```text
plugin/
  shared/
    references/
      validate-and-fix.md          # canonical file
    scripts/
      detect-base-branch.sh        # canonical file
  skills/
    build/SKILL.md                 # names ${CLAUDE_PLUGIN_ROOT}/shared/references/validate-and-fix.md
    hotfix/SKILL.md                # same
```

**Referencing in SKILL.md and agents** — write the path in a code span, not a markdown link, and word the sentence so it reads well with the path in place of the link text:

```markdown
Follow the validation and fix procedure (`${CLAUDE_PLUGIN_ROOT}/shared/references/validate-and-fix.md`).
```

A reference file under a skill (`plugin/skills/<skill>/references/`) is read as plain text: nothing substitutes `${CLAUDE_PLUGIN_ROOT}` in it, and other harnesses copy the skill folder without `plugin/shared/`, so a relative link out of the skill breaks there. Name the shared file by its file name in such a file, and give its `${CLAUDE_PLUGIN_ROOT}/shared/…` path in the skill's `SKILL.md`.

**Adding a shared file:** put it under `plugin/shared/` and reference it as above. Nothing else needs registering. A file that only one skill uses stays in that skill's own `references/` and is linked with a normal relative link.

### Shared scripts

Store canonical scripts in `plugin/shared/scripts/` and call them by their full `${CLAUDE_PLUGIN_ROOT}` path.

**Referencing in SKILL.md** — use `${CLAUDE_PLUGIN_ROOT}` in the skill body and in the `allowed-tools` grant. Claude Code substitutes it in both places, so the grant pre-approves only that script. `vgv_ai_cli` copies frontmatter as written, so other harnesses see the placeholder unexpanded. An unexpanded path matches no command, so there the grant can at most cause a prompt, never pre-approve anything:

```yaml
---
name: my-skill
allowed-tools: Bash(${CLAUDE_PLUGIN_ROOT}/shared/scripts/detect-base-branch.sh)
---
```

````markdown
Run the detection script:

```bash
${CLAUDE_PLUGIN_ROOT}/shared/scripts/detect-base-branch.sh
```
````

Keep scripts executable (`chmod +x`) so they can be invoked directly without a `bash` wrapper. Avoid the fenced `` ```! `` auto-execute form — under stricter permission checks (Claude Code v2.1.98+) it passes the literal block content (including the `!` prefix) to the permission matcher, which no longer aligns with a `Bash(<path>)` pattern.

### When to use scripts vs inline bash

Use a script when the operation is:

- **Deterministic** — no LLM judgment needed, just structured output
- **Reusable** — the same logic appears in 2+ skills
- **Multi-step** — combines several commands with conditional logic

Keep inline bash when:

- It's a single, simple command (e.g., `git rev-parse --abbrev-ref HEAD`)
- The model needs to see the raw output to make a decision
- The command is skill-specific and unlikely to be reused

**Script conventions:**

- Use `#!/usr/bin/env bash` and `set -euo pipefail` — this exits on any error (`-e`), treats unset variables as errors (`-u`), and fails the whole pipeline if any command in a pipe fails (`-o pipefail`). Without it, scripts can silently swallow failures.
- Output structured, parseable text (e.g., `KEY=value` lines)
- Write errors to stderr, data to stdout
- Exit 1 on failure with a descriptive message

## Testing Locally

Editing a skill or hook and pushing straight to a PR only tells you the files
are valid, not that they work correctly. Load your working copy into a real Claude Code
session and exercise it before you commit.

### Prerequisites

- **Claude Code CLI** installed (`npm install -g @anthropic-ai/claude-code`).
- **jq** on your `PATH` — the recommendation hook needs it and skips silently without it.

### Load your local copy

From the repository root, launch Claude Code pointed at the plugin folder:

```bash
claude --plugin-dir plugin
```

`--plugin-dir` loads the plugin for that session only, needs no install or
marketplace, and overrides any marketplace-installed copy of the same plugin.
`${CLAUDE_PLUGIN_ROOT}` (used in `plugin/hooks/hooks.json`) resolves to the directory
you pass, so the hook script paths resolve correctly.

### Verify each component loaded

| Component | How to verify |
| --------- | ------------- |
| **Skills** | Run `/help`. Skills appear namespaced as `/vgv-wingspan:<skill>` (e.g. `/vgv-wingspan:brainstorm`). Invoke one to confirm it triggers. |
| **Agents** | Ask Claude to run one by name (e.g. "review this with the vgv-review-agent") and confirm it dispatches. |
| **Hooks** | In a project with a detectable type (e.g. a Flutter app), have Claude `Read` a file and confirm the plugin recommendation fires. |

The recommendation hook writes a marker file (`/tmp/wingspan-recommend-plugins-<hash>`)
after it emits a recommendation, suppressing repeats for the session. Delete the
marker to re-test:

```bash
rm -f /tmp/wingspan-recommend-plugins-*
```

### Iterate on changes

After editing a `SKILL.md` or `plugin/hooks/hooks.json`, **restart the
`claude --plugin-dir plugin` session** to guarantee the change is picked up. Changes
to `plugin/.claude-plugin/plugin.json` always require a restart. Edits to the hook
`.sh` scripts take effect on the next matching tool call with no restart, since
each hook runs the script fresh.

### Rehearse the real install (optional)

To mimic the marketplace install flow without pushing anything, register a
throwaway local marketplace. Create `.claude-plugin/marketplace.json` in a temp
directory with an **absolute** path to this repo's `plugin/` folder:

```jsonc
// /tmp/vgv-test-marketplace/.claude-plugin/marketplace.json
{
  "plugins": [
    {
      "name": "vgv-wingspan",
      "source": {
        "type": "directory",
        "path": "/ABSOLUTE/path/to/wingspan/plugin"
      }
    }
  ]
}
```

Then, inside a session:

```text
/plugin marketplace add /tmp/vgv-test-marketplace
/plugin install vgv-wingspan
```

### Validate before you push

Run the same check CI runs, from the repository root:

```bash
claude plugin validate plugin
```

This validates the manifest, skill frontmatter, hook JSON, and file references.
It is static, so it confirms structure but does not replace the live checks above.

### Troubleshooting

| Symptom | Likely cause | Fix |
| ------- | ------------ | --- |
| Skill missing from `/help` | Invalid frontmatter | Run `claude plugin validate plugin` and fix the reported error |
| Hook never fires | `jq` not installed, marker file left over, or `bash` not on the PATH | Install `jq`; remove the `/tmp/wingspan-recommend-plugins-*` marker; put `bash` on the PATH (on Windows, Git Bash) |
| Skill references a shared file that 404s | The `${CLAUDE_PLUGIN_ROOT}/shared/…` path is misspelled or the file moved | Run `bash tool/check-plugin-paths.sh`; see [Sharing content across skills](#sharing-content-across-skills) |
| `${CLAUDE_PLUGIN_ROOT}` not resolving | Session not launched via `--plugin-dir` (or restart pending) | Restart with `claude --plugin-dir plugin` from the repo root |
| Local marketplace won't install | `source.path` is relative | Use an absolute path in `marketplace.json` |

## CI Checks

Every pull request runs the following checks automatically:

| Check | What it does | Config |
| ----- | ------------ | ------ |
| Markdown lint | Lints all `*.md` files | `config/custom.markdownlint.jsonc` |
| Spelling | Runs cspell on all `*.md` files | `config/cspell.json` |
| Skills lint | Validates every skill's `SKILL.md` frontmatter, structure, and links via VGV's `skills_lint` reusable workflow | `skills_lint.yaml` |
| Plugin validation | Validates plugin manifests via Claude Code CLI, checks plugin paths resolve and nothing is symlinked or copied, and checks every eval case's `fixture.sh` is the expected symlink | `claude plugin validate --strict plugin`, `tool/check-plugin-paths.sh` |
| Script tests | Runs every hook test suite, checks the review agents' findings block has not drifted, and tests the plugin path check | `test/hooks/test_*.sh`, `test/agents/test_review_contract.sh`, `test/tool/test_check_plugin_paths.sh` |

Evals do **not** run on a pull request. They call real models, so they run after a merge to
`main` instead, scoped to the skills that changed:

| Check | What it does | Config |
| ----- | ------------ | ------ |
| Evals (post-merge) | Runs the eval cases for the changed skills, with-plugin arm only. Advisory, never blocking | `.github/workflows/evals.yaml` |

A regression is therefore reported after the merge rather than before it, a deliberate
trade: a single eval run is too noisy to gate on, and running the full suite on every push
to a PR would cost more than it saves. Run the cases for the skill you touched locally
before opening the PR — see [Eval Cases](#eval-cases).

If the spelling check flags a legitimate word, add it to `config/cspell.json` in the `words` array.

## Commit Convention

Use [Conventional Commits](https://www.conventionalcommits.org/) with the format:

```text
type(scope): description
```

| Type | When to use | Example |
| ---- | ----------- | ------- |
| `feat` | New skill or feature | `feat: add bloc skill` |
| `fix` | Fix an error or incorrect guidance | `fix: correct GoRouter redirect example` |
| `docs` | Documentation-only change | `docs: add logo to README` |
| `chore` | Maintenance, CI, tooling | `chore: update cspell config` |
| `refactor` | Restructure without changing behavior | `refactor: reorganize testing skill sections` |
| `ci` | CI pipeline changes | `ci: add manifest validation step` |

PRs are squash-merged with the PR title as the commit message, and release-please builds the changelog from those titles. The **PR title must follow Conventional Commits**.

## Pull Requests

- Branch from `main`.
- Use a Conventional Commits PR title, for example `feat: add debrief skill`.
- Keep PRs focused — **one skill per PR** for new skills.
- Fill out the [PR template](.github/PULL_REQUEST_TEMPLATE.md) completely.
- Ensure all CI checks pass before requesting review.
- Link any related issues in the PR description.
