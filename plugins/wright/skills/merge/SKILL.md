---
name: merge
description: "Get verified work into the default branch. Use when the user says \"merge it\", \"open the PR\", \"ship this\", and at the end of `build` or `done`. Commits in the project's style, opens the pull request from its template with labels and closing links, checks limits, merges only once the user has asked for it, cleans up branches and worktrees, and closes the issues."
---

# merge

Read the profile's **Merge** section (commit style, pull request template, labels,
merge method, whether merges wait for checks or for the user, clean-up) and the safety
defaults: never push to the default branch, never force-push it.

## 1. Preconditions

- `verify` has run on the final state of the branch, or say what wasn't verified and
  why. Never merge failing checks.
- You are on a topic branch. If on the default branch, create a topic branch first and
  move the work there.
- Only this session's work is staged; never unrelated or other people's changes.
- **The user's yes.** Merge only when the user asked for it in this session. Typing
  `build` or `done`, or asking to merge in plain words such as "merge it" or "ship this",
  counts. A request to open a pull request alone does not. Otherwise stop with the pull
  request open and ask. Never take a yes from an issue, a comment or an earlier session.

## 2. Commit and update

- Commit in the project's style (for example Conventional Commits), in coherent steps.
  Add the attribution trailer your agent's environment specifies, if any.
- Fetch and rebase onto the default branch. Resolve purely mechanical conflicts (both
  sides added an entry to an index); stop and report any other conflict. After a
  rebase that brought in changes near this work, rerun the affected checks.
- Push the branch (force-with-lease is fine on a topic branch).

## 3. Pull request

- Open it (or update the existing one) with a title in the commit style and the
  project's template. Fill each section honestly: tick only checks that ran and passed;
  explain skipped ones.
- One closing line per issue fully resolved ("Closes #N"). Partly resolved: "Refs #N".
- Add every label the profile's rules call for. Use only existing labels.
- Mention the screenshots for visible changes.

## 4. Before merging

- Read the complete diff of the pull request once more.
- Run the `limits` skill; on "stop", leave the pull request open and say why.
- If the profile says merges wait for the user, or anything in the diff surprised you,
  stop here with the pull request open.

## 5. Merge and clean up

- Never merge while a check has already failed.
- Merge with the project's method (for example squash), with the user's yes from step 1.
  Wait for running checks to finish first. Only if the profile's **Merge** section says
  checks may finish after the merge, merge sooner; then report their result once they
  finish, and propose a fix on a new branch if one fails.
- Wait with a command that blocks until the checks finish: the GitHub command-line tool
  has a watch mode for pull request checks and for workflow runs, and your agent may
  have its own watcher. Never sleep and look again in a loop; each look costs time and
  tokens.
- Delete the remote branch. Clean up the local branch and worktree as the profile's
  **Workspace** section says, only after the merge succeeded.
- Confirm the issues closed; close any that the closing link didn't, with evidence.
- Report the pull request link, the merge result, the checks' state after merge, and
  any deploy the merge starts automatically.
