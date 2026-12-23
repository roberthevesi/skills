---
name: debug
description: "Find the real cause of a bug and fix it with a test. Use when the user says \"why does…\", \"X is broken\", \"this used to work\", \"it fails since…\", when a check or deploy fails unexpectedly, or before fixing any bug whose cause isn't obvious. Reproduces first, narrows it down, and fixes the cause rather than the symptom."
---

# debug

Never theorise first. Get a reliable way to see the failure, then narrow it down.

## 1. Reproduce

Find **one command or one sequence of steps that fails right now**: a test, a request,
a script, a click path in the running app. Run it and see it fail.

If you can't reproduce it:

- gather evidence instead: logs, error reports, the environment's health (`health`),
  recent deploys and merges, the exact time it started;
- say plainly that it isn't reproduced yet, what you tried, and what evidence would
  settle it.

## 2. Narrow it down

- **When did it start?** Compare with the last known good state: recent merges, deploys,
  dependency or provider changes. Bisect the history
  with the failing command when the range is long.
- **Where is it?** Cut the problem in half: is the input wrong, the processing, or the
  output? Check each half with evidence, not assumptions.
- Keep a short list of hypotheses, test the most likely first, and cross each one off
  with the evidence that ruled it out.

## 3. Fix the cause

- Write a test that fails because of the cause (or, where tests can't reach, a check
  that would have caught it).
- Fix the cause, not the symptom. If the right fix is big, report it and propose a small
  safe fix plus an issue for the real one.
- Run the failing command again and see it pass.
- If the same mistake could exist elsewhere, run the `sweep` skill.

## 4. Explain

In plain words: what broke, why, why it wasn't caught, and what now prevents it.
Post this as a `wright: debug` comment on the issue (format: the `scope` skill's comment
templates).
