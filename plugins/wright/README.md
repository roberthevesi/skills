# wright

Eight commands that take a piece of software work from idea to production, one short
session at a time: `start`, `ask`, `plan`, `design`, `build`, `audit`, `deploy` and
`done`. Twenty more skills do the individual steps (writing issues, running checks,
taking screenshots, opening pull requests, updating documents), and the agent starts
them on its own. Each session writes its result on the GitHub issue it worked on, so the
next session can pick up from there.

Each repository describes how it works once, in `.agents/wright.md`: its checks, where
its documents live, how it deploys, its usage limits and what must never happen. The
`setup` skill writes that file the first time you run a command.

## What wright runs, sends and fetches

wright is mostly instructions. It contains no servers or binaries, and nothing runs when
you install it. It has one hook and one plain shell script, described below. When you
use a command, the instructions ask your agent to:

- use version control and the GitHub command-line tool in your repository: read status
  and history, create
  branches, commit, push topic branches, open and merge pull requests, read and write
  issues and comments;
- run the commands your project lists in `.agents/wright.md`: checks, tests, builds, the
  dev server, screenshot tools, deploy commands and usage queries;
- read official documentation on the web when a question depends on outside facts;
- change settings in outside services only when you ask for it, after showing you the
  exact change.

### The safety hook

In agents that run plugin hooks, wright adds one hook, `hooks/hooks.json`. Before the
agent runs a shell command, the hook runs `hooks/guard.sh`, a plain shell script that
reads the command and decides:

- **Refuse** a push to the repository's default branch, including force-pushes and
  pushes of every branch at once. The agent is told to push a topic branch and open a
  pull request instead.
- **Ask you first** before what looks like a production deploy: publishing a GitHub
  release, a deploy with a production flag, a workflow run or Wrangler deploy named for
  production, or any command containing text listed under "Production deploy commands"
  in the project's `.agents/wright.md`.
- **Let everything else through** untouched.

To decide, the script reads the command, the current branch and the default branch from
version control, and the project's `.agents/wright.md`. It changes nothing, writes
nothing and sends nothing anywhere.

wright collects no data and sends nothing anywhere itself. It never pushes to the default
branch directly, never deploys to production without your yes in the chat, never types
passwords or payment details, and never turns on anything that costs money.

Full documentation: <https://github.com/roberthevesi/skills>

[Privacy](https://github.com/roberthevesi/skills/blob/main/PRIVACY.md)
