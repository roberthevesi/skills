---
name: explain
description: "Explain something in plain language. Use when the user says \"explain\", \"ELI5\", \"what does this do?\", \"what is X?\", \"why did we…?\", \"help me understand\", or meets a term they haven't seen. Covers concepts, parts of the system, errors, alerts and past decisions, starting from what the user knows, with one example from this project."
---

# explain

The goal is that the user understands it well enough to decide or explain it to
someone else.

## 1. Find the starting point

Use what the user said and what the session shows about their background. If you're
unsure what they already know, ask one short question rather than guessing.

## 2. Explain

- **What it is,** in one or two sentences, without jargon. Define any term you can't
  avoid the first time you use it.
- **Why it matters here:** one concrete example from this project (a file, a page, a
  setting, a past incident).
- **How it works,** only as deep as the decision in front of the user needs.
- **For a past decision:** what the options were, why this one was chosen, and what it
  costs. Read the decision records and the issue history instead of reconstructing it.

Use an analogy only when it genuinely makes things clearer. For anything about outside
services (what a product does, what it costs), check the facts with the `research`
skill instead of relying on memory.

## 3. Close

Offer one deeper level if there is one worth having. If the term will come up again
and the project keeps a glossary (the profile's **Docs** section), offer to add it.
