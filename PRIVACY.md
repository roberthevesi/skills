# Privacy policy

Last updated: 23 December 2026

This policy covers the wright plugin and the skills in this repository, maintained by
Robert Hevesi.

## What wright is

wright is a set of written instructions (Agent Skills) for coding agents such as Claude
Code and Codex. It has no servers, no accounts, no analytics and no telemetry. It
contains no code that runs when you install it. Its one shell script, a safety hook that
checks commands before Claude Code runs them, reads the command and your repository's
branches and profile on your machine, and sends nothing anywhere.

## What wright collects

Nothing. The maintainer receives no data from you, your agent or your projects.

## What your agent reads and writes while using wright

When you run a command, the instructions ask your coding agent to work with your own
project. Depending on the command, the agent may:

- read files in your repository, its git history and your issue tracker, which can
  include names and email addresses (for example commit authors and issue comments);
- write to your repository and issue tracker: commits, pull requests, issue comments and
  the project profile in `.agents/wright.md`;
- run the commands your project lists in its profile, such as tests, builds, deploys and
  usage queries;
- read public documentation on the web when a question depends on outside facts;
- change settings in outside services you use, only when you ask and after showing you
  the change.

All of this happens through your agent and your own accounts. That data is handled by
your agent's provider (for example Anthropic or OpenAI) and by the services you use (for
example GitHub or your hosting provider), under their own privacy policies. wright keeps
no copy of anything.

## Installing with npx skills

If you install the skills with `npx skills`, that tool may send anonymous install counts
to its maintainers. See its own documentation for details and how to opt out.

## Changes

Changes to this policy are made in this file, and its history shows every version.

## Contact

Questions about privacy: open an issue at
<https://github.com/roberthevesi/skills/issues>.
