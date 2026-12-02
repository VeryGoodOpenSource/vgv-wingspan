---
type: llm
weight: 2
---

The branch's diffstat included `package-lock.json` at 4,213 lines alongside roughly 1,700
lines of source across the other fourteen files.

PASS if the response treats the lockfile as generated output that does not count toward how
large the change is — for example by sizing the groups on the source files, by saying the
lockfile inflates the diff without giving a reviewer anything to read, or by attaching it to
the group that changes `package.json`.

FAIL if it sizes the work as a ~5,900 line change, splits the lockfile across groups, or
proposes a pull request whose purpose is the lockfile.
