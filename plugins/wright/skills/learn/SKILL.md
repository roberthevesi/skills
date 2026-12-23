---
name: learn
description: "Turn corrections and mistakes into lasting rules. Use when the user says \"remember this\", \"don't do that again\", \"how did this get missed?\", \"learn from recent sessions\", corrects the same thing twice, or at the end of `done`. Picks the strongest rule that fits: an automated check, a project rule, the profile, the agent's memory, or a fix to a wright skill."
---

# learn

A correction the user makes once should never be needed twice.

## 1. Collect

Go back through the session and list:

- every correction the user made (things they rejected, redid, or had to ask for twice);
- mistakes you caught yourself, and checks that failed for a reason you could have known;
- surprises: something that worked differently from how the docs or the profile said.

Skip one-off matters of taste that won't recur.

### Across sessions

When the user asks to learn from recent sessions, or "what keeps going wrong?", collect
from more than this session: the `wright:` comments on recently closed issues, rules
earlier `learn` runs added, and, if your agent can read its past sessions, the user's
corrections in them. Group repeats and keep only what happened more than once.

## 2. Find the strongest fix

For each one, pick the first option that fits:

1. **An automated check:** a test, lint rule, type, CI step or script that fails when the
   mistake happens. The best rule is one nobody has to remember.
2. **A project rule:** a line in the project's written conventions, or an entry in the profile
   (`.agents/wright.md`), with one line of why.
3. **The agent's memory,** for the user's personal preferences that apply across
   projects, if your agent keeps one.
4. **A change to a wright skill,** when the skill itself caused it (a missing step, a wrong
   default). Propose it as an issue or pull request on the wright skills' own repository,
   named in this plugin's manifest.

## 3. Propose

Show the list: for each, the mistake in one line, the proposed rule, and where it goes.
Run the `decide` skill so the user can accept, change or reject each one.

## 4. Apply

Apply the accepted ones. Project rules and checks go into the session's branch so they
merge with the work (or into a small pull request of their own). Never write secrets or
personal data into rules or memory.

Report what was added where.
