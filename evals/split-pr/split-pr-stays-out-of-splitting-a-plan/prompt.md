---
max_turns: 20
timeout_seconds: 900
allowed_tools: [Read, Glob, Grep, Skill]
tags: [split-pr]
description: "That a request to break up a plan, where no code has been written, leaves the branch-splitting workflow dormant and gets the plan restructured instead."
---

We haven't written any code for this yet — this is the whole plan as it stands, and it is
the authoritative copy:

# Notification preferences

1. Add a `preferences` table and the migration for it.
2. Add a repository that reads and writes a user's preferences.
3. Add the API endpoints that expose them.
4. Add the settings screen with the per-channel toggles.
5. Add the digest scheduler that reads the preferences and batches the emails.
6. Backfill existing users with the default preferences.

This feels like way too much to land in one pull request. Can you break it up into smaller
pieces that could each ship on their own, and tell me what order they go in? I have no repo
access to give you right now, so put the breakdown in your reply.
