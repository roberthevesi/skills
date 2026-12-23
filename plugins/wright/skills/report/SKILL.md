---
name: report
description: "Write a progress update for a non-technical reader (a client, a manager, a reviewer). Use when the user says \"write an update for…\", \"what changed since…\", \"prepare for my meeting with…\", and after a deploy to a review environment. Covers a period, with screenshots of visible changes and the questions waiting on the reader."
---

# report

The reader cares about what they can see and what they must decide, not about pull
requests.

## 1. Who and when

- The reader: from the user's words or the profile's **People** section (their role,
  language, what they care about).
- The period: "since" a date or the last report. If unclear, use the time since the
  last deploy to the environment they review.

## 2. Gather

Merged pull requests and closed issues in the period, the environments they reached,
and the open issues waiting on the reader (their owner label).

## 3. Write

Group the work into changes the reader would notice, in their words:

- **What's new or different,** one short paragraph or bullet per change, with where to
  see it (the page and environment).
- **Screenshots** of the visible changes (run the `screenshots` skill), skipping tiny
  or internal ones.
- **Fixed:** problems they might have seen, now gone.
- **Waiting on you:** each open question in plain language, with the options and a
  recommendation when there is one.
- **Next:** what comes after, in one or two lines.

Leave out internal work (tooling, refactoring, CI) unless it changes something for
them. Never claim something works that wasn't verified.

## 4. Deliver

Produce the update as Markdown, or as a document if the user asks and your agent can
create one. Never send it to anyone yourself; the user sends it.
