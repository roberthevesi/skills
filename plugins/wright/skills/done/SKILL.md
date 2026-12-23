---
name: done
description: "Wrap up the session. Finished work is checked, documented and merged; half-done work is saved as a checkpoint; then the session's lessons become rules."
disable-model-invocation: true
argument-hint: "[pause]"
---

# done

Leave everything in a state the next session (any agent, any day) can pick up from.

## How wright works

- Read `.agents/wright.md`, the project profile. If it is missing, run the `setup` skill
  first, then continue.
- Running a skill means invoking it by name through your agent's skill mechanism. If
  your agent has none, open that skill's `SKILL.md` in this plugin and follow it.
- Safety defaults hold whatever the profile says: never push to the default branch
  directly; never deploy to production, enter passwords or payment details, accept
  terms, or turn on anything that costs money without the user's explicit yes in chat.

## 1. Take stock

List what this session did: uncommitted changes, commits, pushed branches, pull
requests (open and merged), issues touched, background processes and helpers started.

Then go back through every message the user sent in this session and list each request
they made, not only those on the issue. Mark each one done, not done, or moved to an
issue.

## 2. Finish or pause

Decide from the state, without asking:

- **Finished:** the work is complete and can be checked. Run `verify`, then `document`,
  then `merge`.
- **Half-way:** the work is incomplete, failing, or the user said `pause` or is near a
  usage limit. Run the `checkpoint` skill to save.
- **Nothing changed:** skip to step 4.
- **Unsure:** pause. Never merge when unsure.

## 3. Issues

For every issue the session touched:

- Its "Done when" is met and the work merged: close it, with the evidence.
- Partly met: tick what is done, comment what is left.
- Waiting on someone else (an owner label, a real-device check): leave it open.

Every follow-up, open question or problem found becomes a new issue through the `scope`
skill. Never leave open work as a note in a document.

## 4. Clean up

Stop the processes and helpers this session started, by their ids, never by name.
Remove scratch files from the repository. Remove the session's worktree only after its
work merged, following the profile's **Workspace** section.

## 5. Learn

Run the `learn` skill. It turns the session's corrections into checks, rules or memory,
and asks the user to accept each one.

## 6. Report

Reply concisely:

1. Done this session, and every request from step 1 that is not done, with why.
2. Checks that ran and their results; what wasn't verified and how to verify it.
3. Pull requests, whether they merged, and their check results.
4. Issues closed, updated and opened.
5. Lessons accepted.
6. **Next:** the exact command for the next session, for example `/wright:build #543` or
   `/wright:start`.
