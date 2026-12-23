---
name: sweep
description: "Fix every sibling of a problem that was just fixed. Use when the user says \"fix it everywhere\", \"are there others like this?\", \"make them all consistent\", asks how a mistake was missed, or after any fix that could repeat elsewhere. Finds siblings (same component, style, content type, language, template or screen), fixes the odd ones out, and adds a check so it can't come back."
---

# sweep

When one card doesn't glow on hover, ask why, then check every card.

## 1. Name the property

State in one sentence what the fix made true, as a rule: "every service card has the
hover glow", "every page has a title in both languages", "every primary button keeps
its label on one line".

## 2. Find the siblings

Search widely, not just the same file:

- every use of the same component, class, style token or helper;
- the same content type in every language and every template;
- the other surfaces that show the same thing (emails, admin or editor screens, print,
  feeds, social previews);
- code that was copied rather than shared (search for distinctive strings).

## 3. Check each one

Make a short table: sibling, where it lives, whether it satisfies the rule. Check in
the running app or with screenshots where the rule is visual; read the code where it
isn't. Don't assume a sibling is fine because it looks similar in code.

## 4. Fix the odd ones out

Fix every sibling that breaks the rule. If the cause is duplication, prefer making them
share one implementation, when that is a small change.

## 5. Make it stick

Add the strongest guard that fits:

- a test that asserts the rule for every sibling (a loop over all cards, all pages,
  all languages);
- a lint rule or a type that makes the wrong version impossible;
- otherwise a line in the project's rules, through the `learn` skill.

## 6. Explain

Say how many siblings there were, which broke the rule, why it was missed, and which
guard now prevents it.
