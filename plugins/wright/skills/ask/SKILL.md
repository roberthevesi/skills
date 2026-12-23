---
name: ask
description: "Ask which wright command fits your situation, how a wright skill works, or why a session behaved as it did."
disable-model-invocation: true
argument-hint: "<your question>"
---

# ask

The user doesn't remember every skill, so they ask. Answer from the skills themselves:
before stating what a skill does, open its `SKILL.md` in this plugin and read it. The
summaries below are for orientation only.

## The commands

| The user wants to… | Command |
|---|---|
| Know where things stand, or what to do next | `start` |
| Think an idea or a big task through before building | `plan` |
| See and choose how something visible should look | `design` |
| Get a clear task built, checked and merged | `build` |
| Find problems in an area, or review a pull request | `audit` |
| Put finished work on an environment | `deploy` |
| Stop for now, or finish the session | `done` |

Agent skills (the user never types these; commands and plain words start them):
`setup`, `scope`, `research`, `decide`, `implement`, `debug`, `delegate`, `verify`,
`review`, `sweep`, `screenshots`, `document`, `merge`, `health`, `limits`, `services`,
`report`, `checkpoint`, `learn`, `explain`.

## Answering

Work out which kind of question it is:

- **"What should I run?"** Recommend **one** command, or a short sequence when the work
  spans sessions. Give the exact text to type, one sentence on why, and what the
  command will ask them. Example: for an idea for a new page, `/wright:plan "…"`, then
  `/wright:design #N`, then `/wright:build #N`, each in its own session.
- **"How does X work?" / "What does X do when…?"** Answer from that skill's text, and
  name the step you are describing.
- **"Why did it stop?" / "Why did it do that?"** Read the latest `wright:` comments on the
  issue and the recent session, find the step that caused it, explain it plainly, and
  say how to continue.
- **"Can wright do X?"** If a skill covers it, say which command and what to type. If
  plain words in a session would trigger an agent skill, give an example phrase
  ("show me before and after"). If nothing covers it, say so, and offer to record it as
  an improvement for the wright skills (the `learn` skill does that).
- **"What's in my profile?" / "Why does it check X?"** Read `.agents/wright.md` and point
  to the section.

Keep answers short. Never list the whole catalogue back at the user; recommend.
