# Session Learnings

What a run teaches about the project is lost when the session ends, and the next session
makes the same mistake. At the end of a run, `/build` and `/debrief` turn those lessons into
concrete edits to the project's agent docs (`CLAUDE.md` and/or `AGENTS.md`), and the user
approves each one before it is written.

## 1. Collect the learnings

Look back over what this session still holds. A `/build` that cleared its context between
phases sees only the phases since the last clear, plus the review and the ship: propose from
that, and do not guess at the phases it can no longer see. A learning needs evidence from the
run:

- **A review finding that came back.** A finding that was fixed and then flagged again under
  the same rule id (`<category>/<rule>`) in a later review or drive-to-green pass, or a
  validation step that failed twice on the same rule. The same rule firing in several files of
  one report is one mistake in this change, not a finding that came back.
- **A decision the user overrode or a convention the user stated.** The user picked an option
  other than the recommended one, corrected the approach ("no, here we do X"), or stated a
  project convention at any point in the run, including before the work started.
- **A convention the agent had to discover.** Something the docs do not say and the run had
  to learn by searching, by guessing wrong, or from a failed check, such as a required
  command, a folder layout, or a naming rule.
- **In a debrief, a lesson a convention would have prevented.** A contributing factor or
  lesson learned that a standing rule in the agent docs would have caught.

Leave out:

- what the agent docs already say, in any wording;
- generic advice that holds for every project ("write tests"), and general knowledge of a
  language or tool, such as how a regex escapes `$`;
- facts about this change only, such as a file it touched or a bug it fixed;
- a fix the project still needs, such as a missing `.gitignore`: that is a follow-up to
  mention, not a rule for future sessions;
- people's names, even when the session named them: write the role or the process instead;
- secrets, tokens, internal URLs, and anything else that must not be committed.

Propose at most five, strongest evidence first. With nothing that clears this bar, propose
nothing and leave the section out of the summary.

## 2. Sort them

- **About the project** → an edit to its agent docs.
- **About a dependency** → a library, framework, tool, or companion plugin behaving in a
  way its own maintainers should hear about, such as a command that rewrites a config file
  it should leave alone. It goes upstream, not into the project's docs
  (see [Dependency learnings](#dependency-learnings)).

## 3. Draft each edit

Each proposal carries:

- **File and section**: the file that already covers the topic. Otherwise `AGENTS.md` when
  it exists, else `CLAUDE.md`. When the project has neither file, do not create one: list
  the learning in the summary instead.
- **Text**: the exact line or two to add, written as a rule ("Run `make gen` after changing
  a `.proto` file"), not as a story of the run.
- **Evidence**: one line on what in the run supports it, such as "`tests/missing-test-file`
  flagged again after the fix" or "you chose Bloc over the recommended Cubit".

## 4. Ask before writing

Ask about each proposal with the skill's question rule: show the file, section, text, and
evidence, with the options **Add it** and **Skip**. The user may also reword the text. Ask
up to four proposals in one question call.

Write each approved edit with Edit, at the section named. Do not stage or commit it: the
edit stays in the working tree, and the summary says so, so the user decides where it lands.

## Agent mode

In agent mode, write nothing and ask nothing. List every proposal in the final reply under
**Proposed learnings**, each with its file, section, text, and evidence, so the human can
apply the ones they want. These are not decisions: they do not go in the decision log.

## Dependency learnings

When this session has a skill whose stated job is reporting problems to a dependency's
maintainers, such as a companion plugin's feedback or issue-filing skill, offer to hand each
dependency learning to it, with the same **Add it** and **Skip** question. A report leaves
the machine, so nothing is handed over without the user's approval.

Otherwise, and always in agent mode, list them in the summary under **Dependency
learnings**, one line each: the dependency, what happened, and the evidence.

## The summary

The skill's final reply ends with a **Learnings** section, after the end-of-run summary and
any question about the proposals. It carries:

- the edits written, each as `<file> · <section> — <text>`, noting they are uncommitted;
- in agent mode, the **Proposed learnings** list;
- the **Dependency learnings** list, if any.

Omit the section when there was nothing to propose.
