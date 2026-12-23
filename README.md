<p align="center">
  <img src="plugins/wright/.claude-plugin/icon.png" width="120" alt="wright logo: a wood shaving curling from a hand plane">
</p>

<h1 align="center">wright</h1>

<p align="center">
  A small set of commands for coding agents that takes a piece of work from idea to
  production, one short session at a time.
</p>

<p align="center">
  <a href="https://github.com/roberthevesi/skills/actions/workflows/check.yml"><img src="https://github.com/roberthevesi/skills/actions/workflows/check.yml/badge.svg" alt="Check skills"></a>
  <a href="LICENSE"><img src="https://img.shields.io/badge/license-MIT-blue.svg" alt="License: MIT"></a>
</p>

You type eight commands. Everything else (writing issues, running checks, taking
screenshots, opening pull requests, updating docs) is handled by skills the agent picks
up on its own. Each session ends by writing its result on the GitHub issue, so the next
session starts from the issue rather than from a long chat history.

Works with Claude Code, Codex, GitHub Copilot, Cursor, Antigravity and any other agent
that reads [Agent Skills](https://agentskills.io).

## Quick start

wright is listed in Claude's plugin directory:

**[Add wright to Claude](https://claude.ai/customize/plugins/id/e8034116-3475-44f8-8425-7b5223cb059b%40anthropic-plugin-directory)**

Or install it from this repository in Claude Code:

```text
/plugin marketplace add roberthevesi/skills
/plugin install wright@roberthevesi
```

Then open a session in your repository and run:

```text
/wright:start
```

The first time, wright reads your repository (scripts, CI, docs, labels, deploy setup),
drafts a profile in `.agents/wright.md`, and asks only what it can't work out on its own.
After that, `start` tells you where things stand and which command to run next.

For other agents, see [Other agents](#other-agents).

## How it works

Most work goes through a few separate sessions:

```text
/wright:plan "let editors schedule posts"   # scope it, research, decide, split into issues
/wright:design #41                          # build 2-3 real options, pick one
/wright:build #41 #42                       # write the code, check it, update docs, merge
/wright:deploy staging                      # deploy, check health, write an update for reviewers
```

Small fixes skip straight to `build`:

```text
/wright:build "the pricing cards wrap on small phones"
```

Every command posts a comment headed `wright: <command>` on the issue it worked on: what
was done, what was decided, and the next command. You can stop at any point with
`/wright:done` and pick up later, in another session or another agent, with
`/wright:start`.

Add `away` to `plan` or `build` when you won't be watching. Questions go on the issue
instead of stopping the work, and anything that needs you is listed at the end.

## Commands

| Command | What it does |
|---|---|
| `start` | Shows your branch, open pull requests, issues, environment health and unfinished work, then suggests the next command. |
| `ask` | Answers "which command should I use?", "how does build work?" or "why did it stop?". |
| `plan` | Turns an idea or issue into a plan: scope, research, your decisions, then issues small enough for one build session each. No code. |
| `design` | Builds two or three real options in the running app, shows them as screenshots, and records the one you pick. |
| `build` | Writes the code for one or more issues, runs the checks, updates the docs and merges. Several issues run side by side when they touch different files. |
| `audit` | Looks for problems in one area, or reviews a pull request, without changing anything. Files an issue for each finding worth fixing. |
| `deploy` | Deploys to an environment, checks that it's healthy and drafts an update for the people reviewing it. Production always asks first. |
| `done` | Finishes or pauses the session: merges finished work, saves a checkpoint for half-done work, and turns the session's corrections into lasting rules. |

With the plugin they are namespaced (`/wright:build`). Installed with `npx skills` they
keep their bare names (`/build` in Claude Code, `$build` in Codex).

## Skills the agent runs on its own

You never type these. The commands call them, and they also start when what you say
matches them ("show me before and after", "is production OK?", "fix it everywhere").

| Skill | Purpose |
|---|---|
| `setup` | Writes or updates the project profile. |
| `scope` | Turns a task into a clear issue, or reviews the backlog. |
| `research` | Answers questions about outside services and libraries from their official docs, with links. |
| `decide` | Puts open choices to you as multiple-choice questions and records the answers. |
| `implement` | Writes the code, test-first where there's a clean place for a test. |
| `debug` | Reproduces a bug, finds the cause and fixes it with a test. |
| `delegate` | Splits large work across helper agents that don't touch the same files. |
| `verify` | Runs the project's checks and tries the change in the running app. |
| `review` | Reviews a diff against the issue and the project's rules. |
| `sweep` | After a fix, finds and fixes every other place with the same problem. |
| `screenshots` | Takes before and after screenshots at desktop and mobile size. |
| `document` | Updates the docs a change made out of date. |
| `merge` | Commits, opens the pull request, merges and cleans up. |
| `health` | Checks an environment's pages, errors and alerts. |
| `limits` | Checks usage against quotas and stops anything that would cost money. |
| `services` | Changes settings in outside services (alerts, DNS, tokens) and reads them back. |
| `report` | Writes a progress update for a client or manager. |
| `checkpoint` | Saves half-done work so another session can continue it. |
| `learn` | Turns the session's corrections into tests, rules or memory. |
| `explain` | Explains a concept or a past decision in plain language. |

## The project profile

Every project checks, documents and deploys differently. wright keeps those details out
of the skills and in one file per repository, `.agents/wright.md`: which commands run the
checks, where each kind of document lives, how each environment deploys, which usage
limits matter, and what must never happen.

`setup` writes it for you. See [docs/profile.md](docs/profile.md) for every section
and [examples/wright.md](examples/wright.md) for a filled-in profile.

## Other agents

Install the skills with [`npx skills`](https://github.com/vercel-labs/skills), which
links them into Codex, Cursor, Copilot, Antigravity and other agents it finds:

```sh
npx skills add roberthevesi/skills
```

Add `--project` to install them into the current repository and pin the version in
`skills-lock.json`. Everyone working in the repository, and every cloud session, then
gets the same version.

## Updating

Installed from Claude's plugin directory, new versions reach you through the directory.
Installed from this repository, update it with:

```sh
claude plugin marketplace update roberthevesi
claude plugin update wright@roberthevesi
```

Restart the session afterwards. With `npx skills`, run `npx skills update`. See the
[changelog](CHANGELOG.md) for what changed.

## Safety

Whatever a profile says, the skills never push to the default branch directly, never
deploy to production without your yes in the chat, never type passwords or payment
details, and never turn on anything that costs money. A profile can add restrictions,
but not remove these.

In Claude Code, a hook enforces the first two rules even if an instruction is missed: it
refuses any push to the default branch, and asks for your approval before anything that
looks like a production deploy (a published GitHub release, a `--prod` deploy, a
production workflow, or a command your profile lists under "Production deploy
commands"). Other agents rely on the skills' instructions alone.

## Privacy

wright collects nothing and sends nothing anywhere itself. See [PRIVACY.md](PRIVACY.md).

## Testing the skills

`evals/` holds trigger tests: plain requests such as "fix it everywhere" or "is prod OK?",
each checking that the right skill starts, and requests such as "deploy to staging" that
must not start one on their own. Run them with Claude Code signed in:

```sh
scripts/run-evals.sh
```

## Contributing

Issues and pull requests are welcome. See [CONTRIBUTING.md](CONTRIBUTING.md).

## License

[MIT](LICENSE)
