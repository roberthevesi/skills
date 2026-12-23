---
name: design
description: "See 2–3 real options for something visible (a page, component, email or editor screen) before building it, pick one, and record the choice."
disable-model-invocation: true
argument-hint: "#issue | <what to design>"
---

# design

A design session. It builds throwaway options in the running app, shows them, and
records the user's choice. The real implementation happens later in `build`.

## How wright works

- Read `.agents/wright.md`, the project profile. If it is missing, run the `setup` skill
  first, then continue.
- Running a skill means invoking it by name through your agent's skill mechanism. If
  your agent has none, open that skill's `SKILL.md` in this plugin and follow it.
- Safety defaults hold whatever the profile says: never push to the default branch
  directly; never deploy to production, enter passwords or payment details, accept
  terms, or turn on anything that costs money without the user's explicit yes in chat.

## 1. Understand

- Read the issue, its plan and its settled decisions. No issue yet: run the `scope`
  skill first.
- Read the project's design rules: the profile's **Design** section and whatever it
  points to (design system, tokens, brand, motion rules, decision records).
- Look at how similar things already look in the app, at desktop and mobile size.

## 2. Build the options

Build 2 or 3 **genuinely different** options, not variations of spacing or colour:
different layouts, different ideas of what matters most.

- Work on a throwaway branch named `prototype/<issue>-<short-name>`.
- Use the real app, real content and both languages where the project has several.
- Follow the design rules. When an option deliberately breaks one, say so.
- Make the options easy to compare: a switcher, separate preview routes, or a flag.
- For a content model, build the editing screens instead and show them filled in.
- For an email, render it in the project's email preview.

## 3. Show them

Run the `screenshots` skill for every option at desktop and mobile size, with hover and
focus states where they matter. Open each image yourself before sending it.

Present each option in one or two lines: the idea, what it does well, what it costs.
Recommend one and say why.

## 4. Choose

Run the `decide` skill: pick one, combine, or ask for another round. After three rounds
without a choice, stop and ask what is missing instead of producing more options.

## 5. Record and hand off

Post a `wright: design` comment on the issue (format: the `scope` skill's comment
templates) with:

- the chosen option and its screenshots;
- the rules it follows and any it deliberately breaks;
- what `build` should take from the prototype and what it should do properly instead;
- the prototype branch name. Never merge a prototype branch.

Mark the issue ready to build. Reply with the choice in two lines and **Next:**
`/wright:build #N`, in a new session.
