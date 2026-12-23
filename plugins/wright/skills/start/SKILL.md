---
name: start
description: "See where things stand (branch, pull requests, issues, environments, unfinished work) and get the command to run next."
disable-model-invocation: true
argument-hint: "[what you want to work on]"
---

# start

Orient at the start of a session. Apart from setting up the workspace in step 1, this
command only reads: it never fixes, commits or deploys anything.

## How wright works

- Read `.agents/wright.md`, the project profile. If it is missing, run the `setup` skill
  first, then continue.
- Running a skill means invoking it by name through your agent's skill mechanism. If
  your agent has none, open that skill's `SKILL.md` in this plugin and follow it.
- Safety defaults hold whatever the profile says: never push to the default branch
  directly; never deploy to production, enter passwords or payment details, accept
  terms, or turn on anything that costs money without the user's explicit yes in chat.

## 1. Workspace

Follow the profile's **Workspace** section.

- If it asks for one worktree per session and your agent can move the session into a
  new worktree, do that now, without asking. Already in a worktree: stay.
- If the session's branch has no commits of its own, bring it up to date with the
  default branch. If it has commits, only report how far behind it is.
- Run the setup command the profile names (for example installing dependencies) when
  it is needed, in the background if it is slow.
- Check that the local configuration files the profile names exist. Never print them.

## 2. Git and pull requests

- Current branch, uncommitted changes, stashes, ahead and behind.
- Every worktree, so parallel work is visible.
- Open pull requests with their check status and the files they touch.
- Branches whose pull request already merged (stale).

## 3. Unfinished work

Run the `checkpoint` skill to restore: it finds saved checkpoints, half-done branches
and sessions that stopped part-way.

## 4. Issues

From the profile's **Tracker** section:

- Urgent issues.
- Open issues in the current milestone, counted by who must act next (the **People**
  section's owner labels; no owner label means the developer).
- Issues marked ready to design or ready to build by earlier `plan` or `design` sessions
  (the **Status** line of their latest `wright:` comment that has one; the format is in
  the `scope` skill's comment templates).

If the user named a task, search for the issue that matches it.

## 5. Environments

Run the `health` skill in quick mode for each environment in the profile's
**Environments** section. Report failures; do not fix them.

## 6. Briefing

Reply in at most 15 lines:

1. Workspace: branch, sync state, anything uncommitted or stale, setup result.
2. Pull requests and their checks.
3. Environments: healthy, or what failed.
4. Unfinished work, with where each piece stopped.
5. Urgent issues, then the milestone's open count by owner.
6. **Next:** the one command you recommend, with the exact text to type, for example
   `/wright:build #412` (continue unfinished work first, then urgent issues, then issues
   ready to build, then issues ready to design). If the user named a task, recommend
   the command for it: `plan` when it needs thinking, `design` when it is visible and
   undecided, `build` when it is clear.
