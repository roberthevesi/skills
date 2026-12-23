# The project profile

Each repository that uses wright has one profile at `.agents/wright.md`. The skills read it
instead of guessing how the project works. The `setup` skill writes it the first time you
run a wright command, and you can edit it by hand at any time.

The profile is plain Markdown. Skills find sections by their heading, so keep the
headings exactly as below. A section can be left empty when it doesn't apply; each one
below says what happens then. Point to existing documents rather than repeating them,
and never put secrets in the profile: say where they live instead.

The blank template is [`plugins/wright/skills/setup/assets/profile-template.md`](../plugins/wright/skills/setup/assets/profile-template.md),
and [`examples/wright.md`](../examples/wright.md) shows a filled-in one.

## Project

What the project is, its stack, the languages it ships in, and where its house rules
live (usually `AGENTS.md` or `CLAUDE.md`). Every skill reads it.

## Workspace

How a session gets its own place to work: one Git worktree per session or the current
checkout, the setup command, local configuration files and how to load them, the dev
server, and what to clean up after a merge.

Used by `start`, `build`, `implement`, `merge` and `done`. Without it, work happens in
the current checkout.

## Tracker

Where issues live, which templates to use, the labelling rules, and what each milestone
means.

Used by `scope`, `plan`, `start` and `audit`. Without it, wright uses GitHub issues when the
repository has a GitHub remote.

## People

Who approves plans, designs and releases, which labels mean "waiting on someone else",
who reviews each environment, and anyone who must never be contacted from a test
environment.

It also says how you like decisions asked (`Questions:`), which `decide` follows.

Used by `plan`, `design`, `decide`, `deploy`, `report` and `start`. Without it, you decide
everything, up to four questions at a time.

## Permissions

What the agent may do without asking, what it must ask about first, what needs an
explicit yes, and where sessions stop and wait for you. The built-in safety defaults
always apply; this section can only add to them.

`Production deploy commands:` lists, in backticks, text that appears only in commands
that deploy production. In Claude Code, wright's safety hook asks for your approval
before running any command that contains one, on top of the common patterns it already
knows (publishing a GitHub release, `--prod` deploys, production workflow runs).

## Checks

The commands that check a change, cheapest first, with the conditions for the slower
ones ("when routes changed").

Used by `verify`. Without it, wright runs the package scripts that are clearly checks
(format, lint, types, tests, build) and says so.

## Verify in the app

How to run the app, how to take screenshots (tool, widths, pixel density, languages),
where the "before" version lives, and any generated output worth reading (sitemaps,
feeds, emails).

Used by `verify`, `implement`, `screenshots` and `design`. Without it, screenshots use
1440 and 390 pixel widths at 2x, and "before" is the default branch running locally.

## Design

Where the design rules live (design system, tokens, brand, motion) and any patterns
that must be kept.

Used by `design`, `implement` and `review`. Without it, wright follows what the app
already does.

## Docs

A table of document kinds (decision records, specs, runbooks, guides, status page,
index, glossary), where each lives, and the rule for each.

Used by `document`, `plan`, `research` and `explain`. Without it, wright keeps the README
accurate.

## Merge

Commit style, pull request template, merge method, whether merges wait for checks or for
you, and what happens after a merge.

Used by `merge`. Without it: Conventional Commits, a pull request to the default branch,
squash merge.

## Environments

A table of environments with their address, how each deploys, its gate, and the checks
to run after deploying. Also how to tell what each one runs, where errors and alerts
live, how to roll back, where releases are recorded, and which release is the launch
(`deploy` never picks 1.0.0 on its own).

Used by `deploy`, `health` and `start`. Without it, there is no deploy step.

## Limits

A table of usage limits (writes per day, CI minutes, CPU, quotas), how to read today's
use, and when to slow down or stop.

Used by `limits` before merges, deploys and measurements. Without it, there are no
limits to check.

## Services

The outside services the project uses, which account and project each environment uses,
naming rules, the secrets inventory and the runbook.

Used by `services` and `health`. Without it, wright won't change settings in outside
services.

## Models

Which models helpers use, by tier: fast for read-only searches, standard for writing
code, strongest for reviewing. One line per agent you use; leave out the agents you
don't. Model names change, so keep this to the agents you actually run.

Used by `delegate`, when your agent lets it choose a helper's model. Without it, helpers
use the session's model. An agent with no line picks its own closest models.

## Extensions

Project-specific scripts or skills for steps that don't fit in a line above, for
example a custom deploy script.
