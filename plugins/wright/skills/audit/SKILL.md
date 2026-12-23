---
name: audit
description: "Find problems in one area (or review a pull request) without fixing them. Ends with one issue per finding worth fixing, grouped for building."
disable-model-invocation: true
argument-hint: "<area, e.g. mobile layout | launch readiness | alerts> | PR #number"
---

# audit

An inspection session. It fixes nothing. Its product is evidence and well-written
issues.

## How wright works

- Read `.agents/wright.md`, the project profile. If it is missing, run the `setup` skill
  first, then continue.
- Running a skill means invoking it by name through your agent's skill mechanism (the
  Skill tool in Claude Code). If your agent has none, open that skill's `SKILL.md` in
  this plugin and follow it.
- Safety defaults hold whatever the profile says: never push to the default branch
  directly; never deploy to production, enter passwords or payment details, accept
  terms, or turn on anything that costs money without the user's explicit yes in chat.
- An audit never changes code, settings or content, and never triggers alerts or load
  to "prove" a finding.

## A pull request

When the input is a pull request, run the `review` skill on it, post the review, and
reply with its verdict. Nothing else.

## 1. Set the bar

Say in three lines what is in scope, what is out, and the standard you will judge by:
the project's rules (profile, AGENTS.md or CLAUDE.md, decision records), plus the usual
standard for the area (accessibility, performance, security, consistency, copy).

## 2. Gather evidence

Look at the real thing, not just the code:

- the code and its tests;
- the running app at desktop and mobile size (`screenshots`), keyboard included;
- the environments (`health`) and usage (`limits`) when the area touches them;
- outside facts (`research`) when a finding depends on them.

Use read-only helpers to cover a wide area if your agent has them.

## 3. Findings

For each finding:

- **Severity:** high (broken, unsafe, or blocks a goal), medium, or low.
- **Evidence:** file and line, a screenshot, a measurement, or a quote.
- **Why it matters,** in one sentence a non-specialist understands.
- **Fix:** the likely fix and its size.

Check every finding a second time before reporting it. Drop anything you can't
support with evidence. Note where several findings share one cause.

## 4. Decide

Run the `decide` skill: for each finding, or for each group of similar ones, fix,
defer, or reject. Recommend first.

## 5. File

For every finding to fix, run the `scope` skill to create an issue with the evidence
and "Done when". Search for duplicates first. Group the issues into batches that touch
different files, so `build` can run them side by side.

## 6. Hand off

Reply with:

1. The bar, in one line.
2. Findings by severity, one line each.
3. Issues filed, deferred and rejected.
4. **Next:** the exact build commands, for example `/wright:build #601 #602 #603`.
