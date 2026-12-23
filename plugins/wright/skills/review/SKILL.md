---
name: review
description: "Review a diff and report only real problems. Use when the user says \"review this\", \"review PR #…\", \"is this diff OK?\", during `verify`, and when auditing a pull request. Checks the issue's \"Done when\" and the project's rules, confirms every finding a second time, and lists them most severe first."
---

# review

Find problems that matter. Don't restate the diff, don't praise it, and don't report
style preferences the project's rules don't state.

## What to review

The diff of the current branch against the default branch, a pull request, or the
range the user names. Read the issue it closes, its plan and decisions, and the
project's rules (the profile and the conventions document it points to).

## What to look for

1. **Done when:** is every item actually met by this diff?
2. **Correctness:** logic errors, edge cases (empty, huge, missing, concurrent), error
   handling, off-by-one, wrong conditions, data loss.
3. **Security and privacy:** unvalidated input, secrets in code or logs, personal data
   logged or sent where it shouldn't be, permission checks.
4. **The project's rules:** each rule the diff breaks, quoting the rule.
5. **Tests:** does a test fail if this change is reverted? Are the new paths covered?
6. **Side effects:** other callers of changed code, caches, migrations, documents made
   untrue.

Read the code around each suspect line before reporting it. Drop a finding you can't
show with a concrete input or scenario.

If your agent has its own built-in code review, run it on the same diff and merge its
findings into yours rather than reporting the same problem twice.

## Confirm every finding

Check each remaining finding a second time, from scratch. If your agent can start a
fresh helper, give it only the diff, the finding and the rule it breaks, and ask it to
confirm or refute the finding. Otherwise re-read the code as if someone else had
reported the finding to you. Report only the findings that survive.

## Report

Most severe first. For each finding:

- **Where:** file and line.
- **What:** the problem, in one sentence.
- **When it breaks:** the concrete input or situation.
- **Fix:** the change you'd make.

End with a verdict: **ready**, or **needs changes** (and which findings block).

For someone else's pull request, post the review on it only when the user asks;
otherwise just report it.
