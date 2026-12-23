---
name: decide
description: "Turn open choices into multiple-choice questions with a recommended option first, then record the answers on the issue so no one asks again. Use whenever several decisions only the user can make are pending, when the user says \"give me options\", \"ask me\", \"let me pick\", or when findings need a fix, defer or reject call."
---

# decide

The user would rather pick than type. Ask only what is genuinely theirs to decide:
never ask about facts you can look up, and never re-ask a decision already recorded
under "Decisions (settled)" on the issue.

## 1. Prepare each question

- One decision per question, written so it makes sense on its own.
- Two to four options. Put the recommended option first and mark it "(recommended)".
- For each option: what it means in practice, what it costs (time, money, risk), and
  whether it is easy to undo.
- Leave out options you wouldn't recommend under any circumstances.

## 2. Ask

- Ask in small batches, at most four questions at a time, most important first.
- If your agent can show multiple-choice questions natively, use that.
- Otherwise number the questions and letter the options, so the user can answer
  "1a 2b 3a", and say that replying with nothing but "ok" accepts every recommendation.
- If the user is away (`--away`): take the recommended option only when it is easy to
  undo; leave the rest open on the issue under "Open questions".

## 3. Record

Add or update a **Decisions (settled)** section on the issue (in the body, or as a
`wright: decide` comment when the body belongs to someone else):

- the decision, the option chosen, and one line of why;
- the date, and that the user chose it (or that it was taken as the recommendation
  while they were away, and can be revisited).

Later sessions read this section first and treat it as settled.
