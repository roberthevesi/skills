---
name: health
description: "Check whether an environment is healthy. Use when the user asks \"is prod OK?\", \"why is DEV failing?\", \"what does this alert mean?\", after a deploy, at the start of a session, or when an alert or error email arrives. Checks key pages, errors, alerts and deploy state, and says for each finding whether to act now, later, or never."
---

# health

Read-only. Health checks never change settings and never trigger alerts or load to
test them.

## What to check

From the profile's **Environments** section, for each environment asked about (or all
of them):

- its address, and how to reach it if it is protected (load access credentials from
  where the profile says, never print them);
- the pages and endpoints to check, and what a healthy answer looks like;
- where errors, logs and alerts live (a dashboard, an API, an alert inbox);
- what is deployed there now.

An unauthenticated redirect or "forbidden" answer from a protected environment means
the protection works, not that it is down.

## Quick mode

Used by `start`: request each listed page once (cache-busted) and report anything that
isn't the expected answer, or whose body shows an error page.

## Full mode

Used after a deploy, for an alert, or when asked:

1. The pages and endpoints, as in quick mode, in every language the project ships.
2. Errors and logs since the last deploy, compared with before it.
3. Alerts received recently. For each one: what it measures, what triggered it, and
   whether it is a real problem.
4. Usage close to a limit: run the `limits` skill.

## Report

One line per environment: healthy, or what is wrong. Then, for each finding:

- **What it means,** in plain words;
- **Act:** now (users are affected), later (file an issue through `scope`), or never
  (noise: say how to silence it, through `services`).

When the cause isn't clear, recommend the `debug` skill with the failing request or
log line as its starting point.
