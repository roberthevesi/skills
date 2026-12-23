---
name: delegate
description: "Run several pieces of work side by side. Use when the user says \"run these in parallel\" or \"split this up\", when `build` gets several issues, or when a plan marks parts as parallel. Groups the work by the files it touches so helpers never collide, then reviews and merges their results in order."
---

# delegate

You stay responsible for the outcome: you plan the split, brief, watch, review, verify
and merge. Helpers implement.

## 1. Map the work to files

For each issue or plan part, list the files and shared resources it will touch (read
the code; don't trust plan line numbers). Also list the files touched by open pull
requests from other sessions.

## 2. Make lanes

- Work that shares a file goes in the same **lane** and runs one after another.
- Lanes that share nothing run side by side.
- Order inside a lane follows the plan's "Blocked by" links.
- Run at most three helpers at once, so you can review properly.

If your agent can't run helpers, do the lanes yourself one at a time and skip to step 5.

## 3. Brief each helper

Each brief stands alone: the helper hasn't seen this conversation.

- The goal in two sentences and the issue it closes.
- The plan section, quoted, and the settled decisions.
- The exact files, functions and tests, with what you found when you read them.
- How to verify: the checks to run, the screenshots to take.
- The rules: follow the project's written conventions; work only in your own
  worktree; commit and push your branch and open a pull request; **never merge, never
  push the default branch, never deploy, never change accounts or settings**; never
  print secrets.
- What to report back: what changed, what was verified, what wasn't, anything surprising.

Run each helper in its own worktree, in the background. Send follow-up instructions to
the running helper rather than starting a new one.

If your agent lets you choose a helper's model, use the profile's **Models** section:
the standard tier for helpers that write code, the strongest tier for reviewing, the fast
tier for read-only searches. With no line there for your agent, pick its closest models
for those tiers. Without the section, helpers use the session's model.

## 4. Watch

Check on helpers as they report. Answer their questions. If one goes off-plan, stop it
and correct the brief.

## 5. Review and merge, in order

For each finished lane:

- read the whole diff yourself; run the `review` skill on it;
- run the `verify` skill on the branch, including screenshots for visible changes;
- fix small things yourself on the branch, or send it back;
- run the `merge` skill, then rebase the next pull request in the same lane onto the
  updated default branch before reviewing it.

## 6. Report

Per lane: what merged, what didn't and why, what wasn't verified, and the follow-ups
filed.
