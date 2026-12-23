---
name: checkpoint
description: "Save work in progress, or restore it after a pause. Use when the user says \"I'm near my limit\", \"stop gracefully\", \"save where we are\", or a session must stop part-way, and at the start of a session to find unfinished work. Pushes the branch, records done, in progress and next on each issue, and stops background jobs; restores the picture after a pause, crash or usage limit."
---

# checkpoint

Nothing is lost when everything is on a pushed branch and on the issue.

## Save

1. **Code:** commit work in progress on the topic branch (commit title starting with
   `wip:`) and push the branch. Never commit to the default branch.
2. **Helpers and jobs:** list every helper, child session and background process
   this session started. Ask running helpers to save their own work and stop, then stop
   the processes by their ids.
3. **Issues:** on each issue in progress, post a `wright: checkpoint`
   comment (format: the `scope` skill's comment templates):
   - **Done:** what is finished and verified.
   - **In progress:** what is half-done, the branch, and the exact file and step.
   - **Next:** the next concrete step.
   - **Resume with:** the exact command, for example `/wright:build #412`.
   - **Helpers:** any that were running, and their branches.
4. Tell the user it is safe to stop, and what was saved where.

## Restore

1. Collect the evidence: recent `wright: checkpoint` comments, branches with `wip:`
   commits, open pull requests, worktrees, and sessions that stopped part-way (if your
   agent can list them).
2. Reconcile: for each piece of work, check that the branch matches what its checkpoint
   says, and that nothing exists only locally.
3. If sources disagree, say what each says and ask which is right before continuing.
4. Report each unfinished piece in one line, with where it stopped and its resume
   command, recommending the one to continue first.
