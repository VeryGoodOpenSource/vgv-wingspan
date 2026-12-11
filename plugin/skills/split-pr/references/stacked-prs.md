# Stacked Pull Requests Reference

How to publish a set of branches as a stack of pull requests, using GitHub's native stacked
pull requests when they are available.

## What the caller supplies

| Input | What it is |
| ----- | ---------- |
| `BASE_BRANCH` | The trunk the bottom of the stack targets. |
| `BRANCHES` | The branches, ordered bottom to top. Each already exists locally and carries its own commits. |
| A title and body per branch | Already agreed with the user. This reference never invents them. |

The branches are built and verified before this reference runs. Nothing here creates a
branch, rewrites one, or decides what belongs in it.

Anything specific to the caller's workflow — a line naming the branch the stack came from, a
note about what happens to it — belongs in the bodies the caller passes in, not here.

## Detect the available path

Run in parallel:

```bash
gh --version 2>/dev/null
glab --version 2>/dev/null
gh extension list 2>/dev/null
```

| Result | Path |
| ------ | ---- |
| `gh` present and `gh-stack` listed | **Native stack** below. |
| `gh` present, `gh-stack` missing | Offer to install it: `gh extension install github/gh-stack`. On decline, use the **manual fallback**. |
| Only `glab`, or neither | **Manual fallback**. GitLab has no equivalent of GitHub stacks. |

GitHub's stacked pull requests are in public preview. If a `gh stack` command fails because the feature is unavailable for the repository, fall back to the manual path and tell the user why rather than retrying.

## Native stack

Stacks require every branch to live in the **same repository**. Cross-fork stacks are not supported, so a contributor working from a fork must use the manual fallback.

### Adopt the branches

The branches already exist locally, so adopt them rather than authoring a new stack. Pass them bottom-to-top:

```bash
gh stack init --base <BASE_BRANCH> <branch-1> <branch-2> <branch-3>
```

Verify the order before going further:

```bash
gh stack view
```

The output lists the branches from trunk upward. If the order is wrong, fix it with `gh stack modify` — it needs a clean working tree and no rebase in progress.

### Open the pull requests

`gh stack submit` pushes every branch and creates a pull request per branch, each targeting
the branch below it, wired together as a stack on GitHub.

Bare `submit` opens an editor to set each pull request's title and description. **A shell tool
cannot drive that editor** — there is no terminal to type into, so the command either hangs or
exits on an empty buffer, and the titles the caller supplied never arrive. Only a human at a
real terminal should run it that way.

Submit non-interactively instead, then write the supplied titles and bodies onto the pull
requests it created:

```bash
gh stack submit --auto
gh stack view
```

`--auto` creates every pull request as a draft with a generated title. Restore the real one
per branch, reading the numbers from `gh stack view`:

```bash
gh pr edit <number> --title "<title>" --body "<body>"
```

Then take them out of draft, once the titles are right and not before:

```bash
gh pr ready <number>
```

| Flag | Effect |
| ---- | ------ |
| none | Interactive editor. Needs a human at a terminal. New pull requests default to ready for review. |
| `--auto` | No editor, auto-generated titles, created as drafts. The only form a shell tool can use. |
| `--open` | Mark new and existing pull requests ready for review. Pairs with `--auto` to skip the draft state — leave it off when the titles still need fixing. |

To publish only part of the stack, submit the branches you want and leave the rest off the
stack until their turn. In the interactive editor a human can deselect with `Ctrl+X`;
deselecting a branch also deselects everything above it, since a pull request cannot target
an unpublished branch.

### What the user gets

GitHub renders the stack on each pull request, so the position and dependencies are visible without a hand-written merge guide. Pull requests merge bottom-up: merging one mid-stack also merges everything below it, and the ones above automatically retarget. There is no manual retargeting to do.

### Useful follow-ups

| Command | Use |
| ------- | --- |
| `gh stack view` | Show the stack, its pull requests, and each branch's position. |
| `gh stack sync` | Fetch, fast-forward trunk, cascade-rebase the stack, push, and reconcile pull request state. |
| `gh stack rebase` | Cascade-rebase after the base branch moves. `--continue` and `--abort` handle conflicts. |
| `gh stack merge <pr>` | Merge every pull request up to and including `<pr>`. All-or-nothing. `--squash`, `--merge`, `--rebase` pick the method. |
| `gh stack unstack --local` | Stop tracking the stack locally without changing it on GitHub. |

Mention `gh stack sync` to the user in the closing summary. Review feedback on a lower pull request is the normal case, and after amending it the stack above needs a cascade-rebase to stay consistent.

Never merge the stack as part of the run. Merging is the user's call after review.

## Manual fallback

Without stack support, reproduce the shape by hand: each pull request targets the branch below it.

### Push

```bash
git push -u origin <branch-n>
```

### Open each pull request

Bottom to top, so each target branch exists before the pull request pointing at it:

| CLI | Command |
| --- | ------- |
| `gh` | `gh pr create --title "<title>" --body "<body>" --base <parent-branch>` |
| `glab` | `glab mr create --title "<title>" --description "<body>" --target-branch <parent-branch>` |
| neither | Output the titles and bodies as Markdown for the user to open by hand. |

Use the repository's pull request template when one exists at `.github/PULL_REQUEST_TEMPLATE.md`, `.github/pull_request_template.md`, or `docs/pull_request_template.md`.

In each body, state the position and the dependency explicitly, since nothing renders it automatically:

```markdown
Part 2 of 6. Depends on #101.
```

Some teams also put the position in the title, such as `feat: (2/6) add user profile model`. Follow the convention already visible in the repository's recent pull requests rather than introducing one.

### Merge guide

Close with the order, because the platform will not track it:

```markdown
## Merge order

1. #101 — API endpoints → base `main`
2. #102 — user profile model → base `<branch-1>`, retarget to `main` after #101 merges
3. #103 — settings interface → base `<branch-2>`, retarget to `main` after #102 merges

Retarget each pull request to `main` once the one below it merges. Repositories with
"automatically retarget" enabled do this for you.
```

Warn the user that a squash merge on a lower pull request rewrites its commits, which orphans the branch above it. After each squash merge, the next branch needs `git rebase --onto main <old-parent> <branch>` before it will show a clean diff.
