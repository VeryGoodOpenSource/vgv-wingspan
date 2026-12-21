# Commit Autonomy

Decide once, in Phase 0, how this build commits; carry the choice through the whole run.
Honor a saved preference if one exists. Otherwise use **AskUserQuestion**:

- **Auto-commit each phase (Recommended)** — commit as each phase completes. Pushing and
  opening the PR still pause for approval.
- **Auto-commit and apply review findings** — as above, and also apply Important review
  findings without asking, per review autonomy (`review-autonomy.md`, a shared file whose path `SKILL.md` gives).
- **Run all phases unattended** — auto-commit each phase, and run each phase in its own
  subagent with no stop between phases, per [unattended phases](unattended-phases.md).
- **I'll commit myself** — build one phase, then stop so the user reviews and commits.
  Nothing is committed or pushed without them.

Leave out **Run all phases unattended** when fewer than two phases are left to build: a single
phase has nothing to run unattended between. Leave it out when building from a GitHub issue,
for the same reason: each run builds one phase and ships it as its own pull request, per
plan on an issue (`plan-on-issue.md`, a shared file whose path `SKILL.md` gives). Leave it out too when this session has no
subagent tool (such as `Agent`): the option exists to give each phase a fresh context, and
building every phase in one session is what it prevents.

The choice is a per-developer preference, not a repo convention, so it never belongs in the
project's `CLAUDE.md` or `AGENTS.md`.

Review autonomy can also be saved on its own, through **Always apply** at the findings stop.
When it is saved, leave out **Auto-commit and apply review findings** and say in the question
that Important findings will be applied per the saved preference. Only one source then decides review autonomy, so a
Phase 0 choice never loses silently.

## Applying it

| Moment | Auto-commit or unattended | I'll commit myself |
| ------ | ------------------------- | ------------------ |
| A phase completes (Phase 2, Step 4) | Stage and commit the phase (unattended: the phase's subagent does) | Summarize the changed files, leave them staged, stop |
| Review fixes and drive-to-green land (Phase 4) | Commit whatever is still outstanding; skip if nothing is | Summarize everything uncommitted, leave it staged |

Commit message formats:

```text
<type>: <phase name>

<one-line summary of what the phase delivered>
```

```text
<type>: address review findings

<one-line summary of the fixes>
```

`<type>` matches the plan's type (`feat`, `fix`, `refactor`, …). One commit per phase keeps
the branch history clean and each phase independently reviewable; a single-phase plan
produces one implementation commit. Review findings are fixed in place and the report is
git-ignored and overwritten by the next run, so no commit cites `FINDING-NN` ids — there
would be no report left to map them to.

## Pushing

Pushing is outward-facing, so it is gated separately from the commit choice. Outside agent
mode, with a saved preference to push automatically, push and open the PR without asking.
Otherwise use **AskUserQuestion** before anything leaves the machine:

1. **Review locally first (Recommended)** — stop here; the commits stay local and the user
   opens the PR when ready. Do not push or open the PR.
2. **Push and open the PR now** — proceed this once.
3. **Always push automatically** — proceed, and remember the preference for future builds.

### In agent mode

Agent mode answers this gate itself, per agent mode (`agent-mode.md`, a shared file whose
path `SKILL.md` gives): it pushes and opens the PR only when the agent-mode request allows it,
and records the push decision in the decision log either way. A saved preference to push
automatically does not count as that permission.

When this gate leaves the commits on the machine, because it kept them local or because the
push the request allowed failed, end the final reply with one line naming the next
step, after the decision log review. After a failed push, the line follows the diagnosis that
push (`push.md`, a shared file whose path `SKILL.md` gives) prints:

```text
Next step: push `<branch>` and open the PR.
```

When the gate kept the commits local and the developer saved **Always push automatically**,
the same line says agent mode did not use it:

```text
Next step: push `<branch>` and open the PR. Agent mode did not use your saved "Always push automatically": an agent-mode run pushes only when the request allows it, for example "agent mode, push and open the PR".
```

After a failed push the line leaves that out: the request allowed pushing, so the saved choice
changed nothing.

Leave the line out when the push succeeded, when nothing was committed, or when the run
stopped before this gate, at a phase handoff or blocked: its next step is then the handoff's
command or the blocker.

The saved choice still gets its notice when the run never reaches this gate. When the
developer saved **Always push automatically** and the run stops before this gate, at a phase
handoff or blocked, or ends with nothing committed, end the final reply with this line:

```text
Agent mode did not use your saved "Always push automatically": an agent-mode run pushes only when the request allows it, for example "agent mode, push and open the PR".
```
