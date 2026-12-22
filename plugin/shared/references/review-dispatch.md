# Review Agent Dispatch

How a skill launches its quality-review agents. The calling skill supplies two things: the
absolute raw-reports directory (`<RAW_DIR>`) and the table of agents with their report names.

## Resolve the paths

Run `pwd` and let `<PWD>` be the result — subagents may change directories, so a relative
path is unreliable. Substitute `<PWD>` into `<RAW_DIR>` before dispatching; never pass a
relative path to an agent.

## Dispatch

Run every agent in the skill's table **in parallel**, in a single message. Each agent prompt
carries:

1. **The finding scope** — the changed-file list, the specific paths under review, or the
   whole project, whichever the calling skill established. It bounds what the agent may
   report and what a later fix may edit. It does not bound what the agent may read.
2. **The [review agent instructions](review-agent-instructions.md)**, with `<RAW_DIR>` set to
   the resolved absolute directory and `<name>` set to that agent's report name from the
   table (a bare stem — the agent writes `<RAW_DIR>/<name>.md`).
3. **The [writing rules](elements-of-style.md)** — paste the file's full text verbatim after the
   instructions. The agent cannot follow the relative link the instructions carry.
4. **The Already gated note**, when the calling skill builds one: the checks earlier steps
   already ran, and the merge strategy. Pass it verbatim.
5. **The reviewers in this run**: one line naming every agent this dispatch runs, project-added
   agents included, such as
   `**Reviewers in this run**: vgv-review-agent, test-quality-review-agent`. Leave
   companion reviewers out: they have no lane. Each agent reports only its own lane, and
   `vgv-review-agent` covers the lanes of agents that are not in the list (see
   [Lanes](review-agent-instructions.md#lanes)).

## Companion reviewers

When the calling skill includes companion reviewers, read the plugin's
`hooks/recommendations/*.json`. A file participates only if it carries a `reviewAgent`
field. Evaluate its `detect` rule against the current project using the [verification
driver's file matching rules](drive-to-green.md#step-1--select-the-driver).
When `detect` matches and the agent type named in `reviewAgent` is available, dispatch
it in the same parallel message as the skill's own agents. Pass it only the finding
scope: a companion reviewer has its own output format,
so it gets no review agent instructions. Its report name is the agent name without the
plugin prefix (`plugin-name:plugin-reviewer` → `plugin-reviewer`). When the agent type is
not installed, skip it; the recommendation hook already suggests the plugin.

## Handle failures

An agent failure is non-fatal. Note it, continue with the rest, and record the failure in
both the report header and the chat summary so the user knows the review is incomplete —
a silently halved review reads as a clean one.

Find the findings block anywhere in the reply, not only at the top: its heading line
(`## <Agent Name> Findings`) directly followed by a `**Verdict**:` line whose verdict is
literally `pass` or `fail`. Ignore any text before or after the block,
such as a one-line intro. A reply with no such pair counts as a failure too, so a missing or
empty reply never passes for a clean review.

Companion reviewers return their own format instead, which
[consolidation](review-consolidation.md) maps, so they skip the Verdict check. Judge a
companion reply by its shape, never its wording: an empty reply or an error is a failure;
any other reply that lists no findings is **ran, no findings**, which consolidation reports
on its own line, neither clean nor failed.
