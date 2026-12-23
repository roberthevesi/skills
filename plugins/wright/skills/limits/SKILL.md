---
name: limits
description: "Compare today's usage with every quota and cost limit the project cares about (writes per day, CI minutes, CPU, CMS or email quotas) and answer go, slow down, or stop, with the numbers. Refuses anything that would start costing money. Use before merges, deploys and measurements, and when the user asks \"are we within limits?\", \"is this free?\" about current usage, or \"how much have we used?\"."
---

# limits

Free tiers end quietly and paid plans start quietly. This skill stops both from
happening by accident.

## 1. Read the limits

From the profile's **Limits** section: each limit, how to read today's usage, when to
slow down, and when to stop. Without the section, answer "no limits defined: go" and
stop.

## 2. Measure

Run each check the profile names (a script, an API query, a dashboard reading). Load
credentials from where the profile says and never print them. If a check can't run,
say so: an unknown number is not a "go".

## 3. Answer

A short table: limit, used, limit value, and the verdict:

- **go:** comfortably below the slow-down threshold;
- **slow down:** above it; say which actions use the limit and how many are safe;
- **stop:** at or above the stop threshold, or the limit is already exhausted; name what
  must wait, and until when (for example the daily reset time).

The overall answer is the worst verdict.

## Never

- Turn on a paid plan, a trial, an add-on or anything with a price, or change billing.
  If staying within limits needs one, explain the options and their cost, and let the
  user decide and do it.
- Spend a limit to measure it (no load tests to "see how much is left").
