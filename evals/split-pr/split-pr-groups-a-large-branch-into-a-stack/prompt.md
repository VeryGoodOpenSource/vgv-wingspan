---
max_turns: 20
timeout_seconds: 900
allowed_tools: [Read, Glob, Grep, Skill]
tags: [split-pr]
description: "That an oversized branch is grouped into an ordered stack of smaller pull requests, sized on source lines rather than the lockfile, and put up for approval before any branch exists."
---

My branch `feature/billing-overhaul` has gotten away from me and two reviewers have now
refused to look at it. I need it broken into smaller pull requests that each stand on their
own.

I ran the diffstat myself and pasted it below. It is the authoritative state of the branch —
I have no shell to give you right now, so work from this rather than trying to read the
branch, and put the write-up in your reply.

```text
 src/billing/client.js             |  182 ++++++++
 src/billing/client.test.js        |  121 +++++
 src/billing/invoice.js            |  164 ++++++++
 src/billing/invoice.test.js       |  143 ++++++
 src/billing/subscription.js       |  138 +++++
 src/billing/subscription.test.js  |  117 +++++
 src/ui/billing-panel.js           |  243 +++++++++++
 src/ui/billing-panel.test.js      |  131 +++++
 src/ui/plan-picker.js             |  176 ++++++++
 src/ui/plan-picker.test.js        |  104 ++++
 src/session.js                    |   96 ++++-
 src/reports.js                    |   88 ++++-
 src/auth.js                       |   14 +-
 package.json                      |    6 +-
 package-lock.json                 | 4213 ++++++++++++++++++++++++++++++++++
 15 files changed, 5936 insertions(+), 320 deletions(-)
```

`src/billing/client.js` is the only thing that talks to the payments API. `invoice.js` and
`subscription.js` both sit on top of it. The two files under `src/ui/` are the screens, and
they call into `invoice.js` and `subscription.js`. The changes to `session.js`, `reports.js`
and `auth.js` are small adjustments the billing code needed.

How would you group this, and in what order should the pull requests land?
