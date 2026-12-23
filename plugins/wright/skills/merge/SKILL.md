---
name: merge
description: "Get verified work into the default branch. Commit in the project's style, open the pull request from its template with labels and closing links, check limits, merge as the project says, clean up branches and worktrees, close the issues. Use at the end of `build` or `done`, or when the user says \"merge it\", \"open the PR\", \"ship this\"."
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

- Merge with the project's method (for example squash), waiting for checks if the
  profile says so.
- Delete the remote branch. Clean up the local branch and worktree as the profile's
  **Workspace** section says, only after the merge succeeded.
- Confirm the issues closed; close any that the closing link didn't, with evidence.
- Report the pull request link, the merge result, the checks' state after merge, and
  any deploy the merge starts automatically.
