---
name: research
description: "Answer a question that depends on outside facts. Use when the user asks \"is this free?\", \"compare A and B\", \"does X support Y?\", \"what's the limit?\", or before any decision or plan that relies on such facts (a provider's limits or prices, an API, a library choice). Reads primary sources and cites each fact with its link and date."
---

# research

Facts about providers, prices, limits and APIs change. Never answer them from memory.

## 1. Frame the question

Write the question in one sentence, and what the answer will decide. If the question is
vague, narrow it before searching.

## 2. Go to primary sources

In this order of trust:

1. The provider's or project's official documentation, pricing page, changelog or
   status page.
2. The source code, specification or schema itself.
3. Official announcements and the maintainers' own issue threads.
4. Everything else (blogs, forums, comparison sites) only to find primary sources, or
   clearly labelled as secondary.

Use the web tools your agent has. Note the date you read each source and the date it
was last updated if it shows one. When sources disagree, say so and say which one you
trust and why.

## 3. Answer

Reply, and post as a `wright: research` comment on the issue when there is one (format:
the `scope` skill's comment templates):

- **Answer:** one or two sentences.
- **Evidence:** each fact with its source link and the date read.
- **Unknown:** what the sources don't settle, and how to settle it.
- **Recommendation:** what to do, given the project's profile (its **Limits** and
  safety defaults: never something that costs money without the user's yes).

If the user asked for it simply, start with a plain-language explanation of the
concept before the evidence.

Keep a longer write-up in the project's documents only when the profile's **Docs**
section names a place for research.
