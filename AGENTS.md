# VGV Wingspan

Wingspan is a collection of AI-assisted engineering tools — skills, agents, and hooks — for the software development lifecycle.

## Repository Structure

```text
AGENTS.md              # This file — portable, tech-agnostic conventions
README.md              # Short repository overview; points at plugin/README.md
CONTRIBUTING.md        # Contributor guide (adding skills, hooks, commit format)
skills_lint.yaml       # skills_lint rule config used by the CI skills lint workflow
config/
  cspell.json          # Spell-check dictionary and settings
  custom.markdownlint.jsonc  # Markdown lint rule overrides
evals/                 # `claude plugin eval` suite — one directory per skill
  README.md            # Case format, grader reference, and what the suite leaves uncovered
  _fixture/
    fixture.sh         # The neutral workspace every case symlinks to
  <skill>/<case>/      # prompt.md, case.yaml, fixture.sh symlink, graders/
test/                  # Script tests CI runs; kept out of plugin/ so they don't ship
  agents/
    test_review_contract.sh  # Fails when the review agents' findings block drifts
  hooks/
    test_recommend_plugins.sh     # Tests for the hook's detection and output logic
    test_recommendation_android_cli.sh  # Tests for the shipped android-cli rule
    test_recommendation_flutter.sh  # Tests for the shipped Flutter rule
    test_recommendation_xcode.sh  # Tests for the shipped xcode rule
    lib/
      test_helpers.sh             # Shared fixtures and assertions, sourced by the test files
  tool/
    test_check_plugin_paths.sh  # Tests for the path check
tool/
  check-plugin-paths.sh  # Fails CI on a symlink, a copied shared file, a bare path to one, a dead link, or a missing ${CLAUDE_PLUGIN_ROOT} path
plugin/                # The plugin folder: everything the plugin loads, and all a user installs
  LICENSE              # Copy of the root LICENSE, shipped with the plugin
  README.md            # Plugin README: installation, skills, agents, hooks
  .claude-plugin/
    plugin.json          # Plugin manifest (name, version, keywords)
    icon.png             # Listing icon; the directory reads it from this path
  agents/                # Subagent definitions, grouped by role
    analysis/
      plan-splitting-agent.md       # Flags oversized plans to split across PRs
      user-flow-analysis-agent.md   # Analyzes specs for flow gaps and edge cases
    codebase-review/
      codebase-review-agent.md         # Reviews structure, conventions, pattern consistency
      code-simplicity-review-agent.md  # Flags YAGNI violations and over-engineering
      vgv-review-agent.md              # Reviews against VGV engineering standards
    quality-review/
      architecture-review-agent.md  # Validates layer separation and dependency direction
      pr-readiness-review-agent.md  # Checks formatting, static analysis, commit hygiene
      test-quality-review-agent.md  # Verifies test coverage and quality
    research/
      best-practices-research-agent.md  # Synthesizes best practices for the stack
      official-docs-research-agent.md   # Gathers official framework/library docs
  hooks/
    hooks.json                    # Hook definitions (PreToolUse)
    recommend-plugins.sh          # Detects project type, recommends companion plugins
    recommendations/
      android-cli.json            # Detection rule + recommendation for the Android plugin
      vgv-ai-flutter-plugin.json  # Detection rule + recommendation for the Flutter plugin
      xcode.json                  # Detection rule + recommendation for Apple's Xcode plugin
  shared/                # Shared references and scripts, named from skills and agents with ${CLAUDE_PLUGIN_ROOT}/shared/…
    references/
      agent-mode.md              # Run without a human: take the recommended option, log each decision
      clear-context-handoff.md   # The "clear context and <next step>" handoff block
      drive-to-green.md          # Loop until every gate is green by real output
      elements-of-style.md       # Writing rules passed to review and flow-analysis agents
      feature-branch.md          # Branch check run before anything is written to disk
      file-findings-on-pr.md     # Post review findings as PR comments
      plan-on-issue.md           # Plan on a GitHub issue: plan comment, phase sub-issues, picking a phase
      plan-review.md             # Quality pass applied to a drafted plan
      plan-templates/            # minimal, standard, extensive, phases, success criteria
      pr-cli.md                  # Detect gh or glab, check for an existing PR, open it
      push.md                    # Push the branch and handle push failures
      review-agent-instructions.md  # Instructions passed to each review agent
      review-autonomy.md         # When /build and /hotfix apply Important findings without asking
      review-consolidation.md    # Verify quotes, deduplicate, order, and number findings
      review-dispatch.md         # Caller-side procedure for launching review agents
      review-report-template.md  # Shape of the consolidated report
      session-learnings.md       # Turn what a run taught into approved edits to the agent docs
      validate-and-fix.md        # Run linter and tests, fix, retry up to 3 times
    scripts/           # detect-base-branch.sh, detect-review-scope.sh
  skills/                # User-invocable and supporting skills (one dir per skill)
    brainstorm/SKILL.md            # Explore requirements and approaches
    plan/SKILL.md                  # Turn a brainstorm into an implementation plan
    build/SKILL.md                 # Execute a plan: implement, review, ship
    review/SKILL.md                # Run quality-review agents on demand
    hotfix/SKILL.md                # Fast path for emergency fixes
    debrief/SKILL.md               # Post-incident analysis document
    create/SKILL.md                # Scaffold a new project via companion plugins
    create-pr/SKILL.md             # Generate a PR title and description
    refine-approach/SKILL.md       # Review a plan or document: technical review or critique
    rebase/SKILL.md                # Sync a feature branch with its base
```

Each skill directory may also carry a `references/` folder (deeper procedure docs) and a `scripts/` folder (helper shell scripts). A file used by more than one skill lives once in `plugin/shared/`, and skills and agents name it with `${CLAUDE_PLUGIN_ROOT}/shared/…`. The plugin folder holds no symbolic links and no copies of shared files; `tool/check-plugin-paths.sh` enforces that.

## Authoring Conventions

A `SKILL.md` carries the workflow and the opinions behind it; everything else is demoted to
`references/` or cut. Before adding or trimming a section, apply the KEEP / DEMOTE / DELETE
rubric in `CONTRIBUTING.md` → _What belongs in a `SKILL.md`_. Two rules it is easy to get
backwards:

- The frontmatter `description` is the router and loads before the body, so it carries the
  whole trigger surface. Never trim it for length, and never split it across a second field.
- An agent's `description` is paid for on every request, run or not. Keep it expressive and
  free of `<examples>` blocks (`CONTRIBUTING.md` → _Agent descriptions_).

## Philosophy

Apply VGV's best practices and standards for scalable software to AI-assisted workflows. Each step of the development cycle should make subsequent steps clearer and closer to the user's intent. Build the right thing, build the thing right.

## Tech-Agnostic by Design

Wingspan handles the software development lifecycle — brainstorming, planning, building, and quality review. It does not enforce or assume any specific programming language, framework, or toolchain.

Technology-specific concerns (linting, formatting, scaffolding, framework conventions) belong in companion plugins. In Claude Code, Wingspan's recommendation hook detects project types and suggests the appropriate companion plugin automatically.

## Workflow

> The `/name` forms below are the canonical skill names. Invocation syntax varies by harness — Claude Code uses `/name`; other harnesses may differ.

The plugin supports three sequential phases:

1. **`/brainstorm`** — Explore requirements and approaches through collaborative dialogue. Produces a brainstorm document.
2. **`/plan`** — Transform brainstorm output into an actionable implementation plan. Includes codebase review, optional external research, flow analysis, and a mandatory quality review of the draft. Splits large plans into phases so `/build` executes one phase per context window.
3. **`/build`** — Execute implementation plans: implement one phase per context window (implement → validate → commit → checkpoint → clear), run quality review, and ship a pull request. At the end, it proposes edits to the project's `CLAUDE.md` or `AGENTS.md` from what the run taught it, written only with the user's approval. Committing and pushing follow the user's chosen autonomy — per-phase auto-commits, an unattended run that builds each phase in its own subagent, or full manual control — decided up front or from a saved preference.

Standalone Skills:

- **`/review`** — Run quality review agents on demand, independent of the build workflow.

- **`/debrief`** — Produce a structured, blameless debrief document after an incident, failed release, or significant bug. Like `/build`, it ends by proposing approved edits to the project's agent docs.

Each phase persists its output to `docs/` so the next phase can discover it from a cold start. Started from a GitHub issue, `/plan` and `/build` read from and write to the issue instead: `/plan` posts the plan and one sub-issue per phase, and `/build` ships the first open, unblocked phase as its own PR (see `plugin/shared/references/plan-on-issue.md`).

**Fast path:** **`/hotfix`** — Streamlined workflow for emergency fixes. Skips brainstorm and planning but enforces review and testing. Use when speed matters but quality is still non-negotiable.

**Clear context handoff:** User-invocable skills (`user-invocable: true`) that have a forward transition (e.g., brainstorm → plan) must present **"Clear context and [next step]"** as the first handoff option. When selected, clear the context, then present the next skill's invocation, then stop. This gives the model a fresh context window without losing work. Skills invoked by other skills must not offer this — they return control to the caller instead.

**Agent mode:** for runs with no human at the keyboard, such as under an orchestrator. Turned on by `--agent-mode` in a skill's arguments or by asking to "use Wingspan in agent mode". Every skill still runs every step, but at each question it takes the recommended option instead of asking, and records the question, context, options, decision, and its impact in an ephemeral decision log for a human to review at the end. It never pushes, publishes, or deletes on its own unless the request allows it, and stops with a blocked status rather than guessing past a blocker. See `plugin/shared/references/agent-mode.md`.

Supporting skills:

- `/create` (project creation — routes to companion plugins)
- `/create-pr` (generate a PR title and description from branch commits and optionally open it on GitHub or GitLab)
- `/refine-approach` (review a plan or document: technical review for externally-authored plans, document critique for everything else; `/plan` reviews the plans it creates inline)
- `/rebase` (sync feature branch with base branch)

Quality-review agents:

- `vgv-review-agent`
- `architecture-review-agent`
- `test-quality-review-agent`
- `code-simplicity-review-agent`
- `pr-readiness-review-agent`

Each agent owns one lane of checks, and the skill tells it which other agents are in the
run: `vgv-review-agent` covers the lanes of the agents left out, so a light review drops no
check and a full one reports each problem once (see the lanes table in
`plugin/shared/references/review-agent-instructions.md`).

Each agent writes a detailed report to a `raw/` subdirectory and returns a structured
findings list, each finding quoting the line it cites or naming what it says is missing.
The calling skill drops findings the code does not confirm, marks the ones no file can
confirm as unverified, deduplicates and orders the rest, assigns stable
`FINDING-NN` ids (plus a stable `<category>/<rule>` id per finding for acting on a whole
class), and renders one consolidated report plus a matching chat summary (see
`plugin/shared/references/review-consolidation.md`).

## Output Directories

- `docs/brainstorm/` — Brainstorm documents from `/brainstorm`
- `docs/plan/` — Implementation plans from `/plan`
- `docs/reviews/` — Consolidated `review.md` + per-agent `raw/` from `/build` (ephemeral, git-ignored by its own `.gitignore`, overwritten each run)
- `docs/hotfix-review/` — Consolidated `review.md` + per-agent `raw/` from `/hotfix` (ephemeral, git-ignored by its own `.gitignore`, overwritten each run)
- `docs/code-review/` — One `<slug>/` directory per run (`review.md` + per-agent `raw/`) from `/review` (standalone, user-managed)
- `docs/debriefs/` — Debrief documents from `/debrief`
- `docs/agent-decisions/` — Decision log from any skill run in agent mode (ephemeral, never committed, deleted once the human has reviewed it)

## Key Conventions

- **State management:** Enforce consistent usage of the project's chosen pattern. Flag deviations for review.
- **YAGNI:** Prefer the simplest solution that meets current requirements. Remove hypothetical features.
- **Architecture:** Respect the project's established layer boundaries and dependency direction. Flag violations for review.
- **Testing:** Non-negotiable. Every testable unit gets tests.

## Evals

Evals ask whether Claude routes to a skill and follows it. `evals/README.md` is the single
source of truth for the case format, the grader reference, prerequisites, and what makes a
case worth having — read it before writing a case, and put new eval documentation there
rather than here.

Cases live under `evals/<skill>/<case>/` and are discovered from the tree; nothing registers
them. Run them with `claude plugin eval . --scaffold` from the repository root. Each
`case.yaml` loads the plugin with `plugins: ["../../../plugin"]`, because the suite stays
outside `plugin/` to keep the submitted folder under 512 files and free of symbolic links. `--scaffold` is not optional: every
run starts in an empty workspace, and without the flag the fixture is skipped silently and
cases fail for reasons unrelated to the skill.

Read the two arm scores, not the total. The no-plugin arm is supposed to fail.

Evals do not run on a pull request, because they call real models.
`.github/workflows/evals.yaml` runs them after a merge to `main`, scoped by `--tag` to the
changed skills, with-plugin arm only, and always non-blocking. A full run is manual
(`workflow_dispatch`).

A run grants `Read`, `Glob`, `Grep` and `Skill`, plus the subagent tool unless a case lists
it in `disallowed_tools`, so a case measures the reply a skill produces, never a file it
writes or a command it runs.

## Hooks

Wingspan uses Claude Code hooks to automate behavior at tool-call boundaries. Hooks are defined in `plugin/hooks/hooks.json`.

### Companion Plugin Recommendations

A `PreToolUse` hook runs on every `Read`, `Glob`, or `Grep` call. It detects the project type and recommends companion plugins the user hasn't installed yet.

**How it works:**

1. `plugin/hooks/recommend-plugins.sh` fires on the first matched tool call and scans every JSON file in `plugin/hooks/recommendations/`. Each file declares a detection rule and the plugin to recommend.
2. Every file whose detection rule matches is collected. The hook reads no Claude Code settings, so it can't tell which plugins are installed; each recommendation tells Claude to say nothing when the plugin's skills are already available. All matching recommendations are emitted together in a single `additionalContext` message.
3. A marker file (`/tmp/wingspan-recommend-plugins-<hash>`) is written only when at least one recommendation is emitted, suppressing repeats for the rest of the session. If no detection rule matches, no marker is written and the script re-evaluates on the next tool call — so a newly added recommendation file can still fire later in the same session.

**Recommendation file format** (`plugin/hooks/recommendations/<plugin-name>.json`):

```json
{
  "plugin": "plugin-name",
  "detect": { "file": "Gemfile", "pattern": "^\\s*gem\\s+['\"]rails['\"]" },
  "verificationSkill": "plugin-name:green-gate",
  "reviewAgent": "plugin-name:plugin-reviewer",
  "marketplace": "OrgName/repo-name",
  "description": "What the plugin provides."
}
```

| Field               | Purpose                                                        |
|---------------------|----------------------------------------------------------------|
| `plugin`            | Marketplace entry name, used in `/plugin install <plugin>`     |
| `scaffold`          | Optional. Set `false` when the plugin ships no project-creation skill; `/create` then never routes to it |
| `detect.file`       | Exact file path whose presence signals the project type        |
| `detect.files`      | Space-separated shell globs — greps inside every matching file for `pattern` |
| `detect.dir`        | Directory searched recursively in a Git work tree; pairs with `detect.include` |
| `detect.include`    | Space-separated filename globs (`*.kt *.java`) limiting the `dir` search; no spaces inside a glob |
| `detect.pattern`    | Regex grep pattern to confirm the match                        |
| `verificationSkill` | Optional. Skill the `/build` and `/hotfix` ship gate delegates to when this file's `detect` matches and the skill is installed |
| `reviewAgent`       | Optional. Companion review agent type that `/review` and `/build` dispatch alongside their own reviewers when this file's `detect` matches and the agent is installed |
| `marketplace`       | GitHub `owner/repo` for the marketplace registry               |
| `description`       | One-line summary shown in the recommendation                   |

Within one `detect` entry the precedence is `file`, then `files`, then `dir`. Keep `detect.dir` narrow. Inside a Git work tree, the hook searches with `git grep --untracked`, which honors Git ignore rules such as `.gitignore` and skips directory symlinks. Outside a Git work tree, the hook skips `dir` entries. The search runs on every matched tool call until a recommendation is emitted.

**Adding a new recommendation:** Drop a JSON file in `plugin/hooks/recommendations/` following the format above. The hook needs no code changes. All matching files are evaluated. If the plugin ships a project-creation skill (no `"scaffold": false`), also add a `Skill(<plugin>:<skill>)` grant for that skill to `allowed-tools` in `plugin/skills/create/SKILL.md`; without it, `/create` asks for approval before it starts the skill.

## Guidance

- Validate that new content does not conflict with [Very Good Engineering](https://engineering.verygood.ventures).
- Be concise but clear. Use active voice. Omit needless words.
- Technology-specific rules (linting, formatting, scaffolding) belong in companion plugins, not in Wingspan.
