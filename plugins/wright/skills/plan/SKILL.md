---
name: plan
description: "Think a task through before building it, in its own session. Scope, research, your decisions, then a plan split into issues each small enough for one build session."
disable-model-invocation: true
argument-hint: "<idea in your words> | #issue [#issue…] [away]"
---

# plan

A thinking session. It writes no production code. It ends with issues that any agent
can build without asking the user again.

## How wright works

- Read `.agents/wright.md`, the project profile. If it is missing, run the `setup` skill
  first, then continue.
- Running a skill means invoking it by name through your agent's skill mechanism. If
  your agent has none, open that skill's `SKILL.md` in this plugin and follow it.
- Safety defaults hold whatever the profile says: never push to the default branch
  directly; never deploy to production, enter passwords or payment details, accept
  terms, or turn on anything that costs money without the user's explicit yes in chat.
- `away` means the user is not watching: never wait. Put questions on the issue and
  carry on with everything that doesn't depend on them.

## 1. Scope

Run the `scope` skill on the input. It finds or creates the issue and makes the
problem, "Done when" and out-of-scope clear.

## 2. Find out

- If the answer depends on outside facts (a provider, an API, a price, a limit, a
  library), run the `research` skill.
- Read the code the change will touch, so the plan names real files, functions and
  tests. Use a read-only helper for broad searches if your agent has one; read the
  important files yourself.
- Note what the project's rules say about this area (the profile, the
  written conventions, decision records).

## 3. Decide

List every choice that changes the outcome and that only the user can make. Run the
`decide` skill on them. Never ask about facts you can look up.

## 4. Write the plan

Post it on the issue as a `wright: plan` comment (format: the `scope` skill's comment
templates):

- **Approach:** two or three sentences.
- **Changes:** by area, with real paths.
- **Tests:** what proves it works, and where the tests go.
- **Documents:** which ones change (the profile's **Docs** section).
- **Screens:** pages or components whose look changes, for `screenshots`.
- **Risks:** what could break, and how to undo it.
- **Cost:** anything that uses the profile's **Limits** (run the `limits` skill if so).
- **Needs design:** yes when something visible or editable changes in a way the
  decisions didn't settle.

## 5. Split into build-sized issues

One build session should finish one issue. Split when the work spans several areas,
has independent parts, or would take one session more than a few hours.

- Create one child issue per part with the `scope` skill: its own "Done when", the plan
  section it implements, and "Blocked by #N" where order matters.
- Mark which parts can be built side by side: parts that touch different files.
- Link every child from the parent.
- **Check coverage:** every "Done when" item on the parent must appear in at least one
  child's "Done when". For each item no child covers, add it to a child, or mark it
  "Needs clarification" on the parent and put it to the user. Never drop one silently.

## 6. Approval

Ask the user to approve the plan. With `away`, mark it "not yet approved" on the
issue instead; `build` will ask before starting.

## 7. Hand off

Post on each issue whether it is ready to design or ready to build. Reply with:

- the plan in five lines or fewer;
- the decisions made;
- **Next:** the exact commands, for example `/wright:design #541`, then
  `/wright:build #541 #542`. Each in a new session.
