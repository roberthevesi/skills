---
name: build
description: "Build one or more issues, check the result, update the docs and merge it. Small fixes need no plan; several issues run side by side."
disable-model-invocation: true
argument-hint: "#issue [#issue…] | <small fix in your words> [--away]"
---

# build

A building session. It ends with merged, verified work and closed issues, or with an
honest report of what stopped it.

## How wright works

- Read `.agents/wright.md`, the project profile. If it is missing, run the `setup` skill
  first, then continue.
- Running a skill means invoking it by name through your agent's skill mechanism (the
  Skill tool in Claude Code). If your agent has none, open that skill's `SKILL.md` in
  this plugin and follow it.
- Safety defaults hold whatever the profile says: never push to the default branch
  directly; never deploy to production, enter passwords or payment details, accept
  terms, or turn on anything that costs money without the user's explicit yes in chat.
- `--away` means the user is not watching: never wait. Put questions on the issue, take
  the recommended option only when it is easy to undo, skip the parts that need the
  user, and finish everything else.

## 1. Workspace

Follow the profile's **Workspace** section: work in the session's own worktree and
branch, never in another session's.

## 2. Is it ready?

For each issue, read the issue, its comments, its plan, its decisions and its design.

- **Clear and small** (a bug, a copy change, a contained fix): no plan session needed.
  Run the `scope` skill if there is no issue yet, then post a three-line plan as a
  `wright: build` comment and continue.
- **Planned:** continue. If the plan is marked "not yet approved", ask the user to
  approve it first (with `--away`, build only the parts no open question touches).
- **Visible and undecided:** stop and recommend `/wright:design #N`.
- **Unclear or big** (open choices, several areas, no plan): stop and recommend
  `/wright:plan #N`. Don't plan a large change inside a build session.

## 3. Build

- **Several issues, or a plan with parts that can run side by side:** run the `delegate`
  skill. It groups the work by the files it touches and runs the groups in parallel.
- **A bug:** run the `debug` skill first, so the fix targets the cause.
- **Otherwise:** run the `implement` skill.

## 4. Check

Run the `verify` skill. It runs the project's checks, then `review`, `sweep` and, for
anything visible, `screenshots`. Fix what fails and run it again. Stop after three
rounds on the same failure and report it instead.

## 5. Document

Run the `document` skill.

## 6. Merge

Run the `merge` skill. It commits, opens the pull request, checks `limits`, merges as
the profile says, cleans up and closes the issues. If the profile says merges wait for
the user, stop with the pull request open.

## 7. Report

Post a `wright: build` comment on each issue, then reply with:

1. **Done and verified:** what changed, with the pull request links.
2. **Not verified:** what couldn't be checked here, and how to check it.
3. **Screenshots:** sent, and which ones you reviewed.
4. **Needs you:** a click-by-click list of steps only the user can take.
5. **New issues:** follow-ups found and filed.
6. **Next:** the exact command, for example `/wright:deploy staging` when a batch is
   ready, or the next ready issue.
