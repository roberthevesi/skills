---
name: implement
description: "Write the code for an issue. Use when building is the next step for an issue that has a plan (or is small and clear), or when a helper is given an implementation brief. Test-first where there is a clean seam, follows the project's conventions, and works in the session's own worktree."
---

# implement

Read the issue, its plan, its decisions and its design before touching code. Read the
project's rules: the profile, and the conventions document it points to.

## Where to work

- Work in this session's own worktree and branch (the profile's **Workspace** section).
  Never edit another session's worktree, and never commit on the default branch.
- If another open pull request touches the same files, say so before starting.

## How to build

1. **Start from a failing test** where there is a clean seam: a function, a route, a
   component with clear inputs and outputs. Write the test, see it fail for the right
   reason, then make it pass. Where there is no clean seam (layout, copy, configuration),
   say how you will verify instead.
2. **Make the smallest change that meets "Done when".** Reuse existing patterns before
   adding new ones. No speculative abstractions.
3. **Run the fast checks often:** the single test file you're working on, the type
   checker, the linter on changed files. Leave the full suite to `verify`.
4. **Commit in small, coherent steps** in the project's commit style.
5. **For anything visible,** run the app as the profile's **Verify in the app** section
   says and look at the result at desktop and mobile size while you work.

## Stay in scope

- Problems you notice outside the task: write them down for the `scope` skill to file.
  Don't fix them here.
- If the plan turns out wrong (a wrong assumption, a missing piece, a much bigger
  change), stop and report what you found and what you propose. Don't silently change
  the plan.

## Never

- Print, log or commit secrets. New configuration goes into the project's example or
  documentation with placeholders.
- Change outside services, deploy, or merge. Those belong to `services`, `deploy` and `merge`.

When done, say what changed, which tests prove it, and what still needs checking.
