# flow

Agent skills that take a piece of software work from idea to production, one focused
session at a time. They work in any repository and with any coding agent that reads
[Agent Skills](https://agentskills.io) (Claude Code, Codex, Copilot, Antigravity,
Cursor and others).

You type eight commands. The agent starts the other twenty skills itself, when a
command reaches that step or your words match them.

## The eight commands

| Command | Use it to | Ends with |
|---|---|---|
| `start` | See where things stand and what to do next | The command to run next |
| `ask` | Ask which command fits, or how a flow skill works | The exact command to type |
| `plan` | Think a task through: scope, research, decisions, a plan split into issues | Issues ready to design or build |
| `design` | See 2–3 real options before building, and pick one | The choice recorded on the issue |
| `build` | Build, check, document and merge one or more issues | Merged work, issues closed |
| `audit` | Find problems in one area without fixing them | One issue per finding |
| `release` | Deploy to an environment, check its health, tell the people reviewing it | What is live where |
| `done` | Finish or pause the session, then learn from it | The command for the next session |

Each command is meant for its own session. Every session writes its result on the
issue and names the next command, so the next session (any agent, any day) starts
from there instead of from a long chat history.

With the plugin installed, commands are namespaced: `/flow:build #412`. Installed with
`npx skills`, they keep their bare names: `/build #412` in Claude Code, `$build #412`
in Codex.

## The skills the agent starts itself

| Skill | What it does |
|---|---|
| `setup` | Writes the project profile, `.agents/flow.md` |
| `scope` | Turns a task into a clear issue |
| `research` | Checks outside facts against primary sources |
| `decide` | Turns open choices into multiple-choice questions and records the answers |
| `implement` | Writes the code, tests first where it can |
| `diagnose` | Finds the cause of a bug and fixes it with a test |
| `delegate` | Splits big work across helpers that run side by side |
| `verify` | Runs the project's checks and proves the change works |
| `review` | Reads a diff critically against the issue and the project's rules |
| `sweep` | Fixes every sibling of something just fixed |
| `screenshots` | Captures before and after at desktop and mobile size |
| `document` | Updates every document a change made untrue |
| `merge` | Commits, opens the pull request, merges and cleans up |
| `health` | Checks an environment's pages, errors and alerts |
| `limits` | Compares usage with quotas and refuses anything that would cost money |
| `accounts` | Changes an outside service safely and reads the change back |
| `report` | Writes a progress update for someone non-technical |
| `checkpoint` | Saves and restores work in progress between sessions |
| `learn` | Turns the session's corrections into checks, rules or memory |
| `explain` | Explains a concept or a past decision in plain language |

## The project profile

Projects differ: how they run checks, where their documents live, how they deploy, what
must never happen. Each repository describes this once in `.agents/flow.md`. The skills
read it and never guess. The first command you run in a repository without one starts
`setup`, which drafts the profile from the repository and asks only what it can't see.

## Install

### Claude Code

```text
/plugin marketplace add roberthevesi/skills
/plugin install flow@roberthevesi
```

### Codex and other agents

```sh
npx skills add roberthevesi/skills
```

Add `--project` to install into the current repository and pin the version in
`skills-lock.json`, so every agent and cloud session there gets the same skills.

## Safety defaults

Whatever a profile says, the skills never push to the default branch directly, never
deploy to production without your explicit yes, never enter passwords or payment
details, and never turn on anything that costs money. A profile can only add
restrictions to these.

## License

MIT
