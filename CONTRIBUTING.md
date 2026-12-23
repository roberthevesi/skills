# Contributing

Thanks for your interest. Bug reports, ideas and pull requests are all welcome.

## Reporting a problem

Open an issue with the agent you used (Claude Code, Codex, …), the command you ran,
what you expected, and what happened instead. A link to the issue comment wright wrote,
or the relevant part of the session, helps a lot.

## Changing a skill

Read [AGENTS.md](AGENTS.md) first. It has the rules every skill follows: no
project-specific details, wording that works in any agent, and the difference between
commands (typed by the user) and agent skills (started by the agent).

To try your changes in Claude Code without installing them:

```sh
claude --plugin-dir /path/to/your/clone/plugins/wright
```

Before opening a pull request, run:

```sh
node scripts/check-skills.mjs
claude plugin validate . --strict
claude plugin validate plugins/wright --strict
```

CI runs the first check on every push and pull request.

When you change a description or add an agent skill, also run the trigger tests in
`evals/` (they run a real agent on your own account):

```sh
scripts/run-evals.sh
```

## Releasing

1. Bump `version` in `plugins/wright/.claude-plugin/plugin.json` and
   `.claude-plugin/marketplace.json`.
2. Add an entry to `CHANGELOG.md`.
3. Tag the commit `v<version>` and push the tag.

Installed plugins only pick up a change when the version changes.
