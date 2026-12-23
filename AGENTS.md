# Writing skills in this repository

This repository is a set of [Agent Skills](https://agentskills.io/specification) for
any coding agent. Read this before adding or changing a skill.

## Layout

- The plugin lives in `plugins/wright/`: its manifest in `.claude-plugin/plugin.json`, its
  README, and one folder per skill in `skills/<name>/SKILL.md`. Supporting files sit next
  to a skill: `references/` for long material, `scripts/` for exact steps, `assets/` for
  templates.
- Only files the plugin needs go in `plugins/wright/`. The Claude directory refuses
  `AGENTS.md`, `CLAUDE.md` and similar files inside a plugin, so repository files
  (checks, CI, evals, contributor docs) stay at the root.
- The plugin is instructions only: no hooks, scripts, servers or binaries. The Claude
  directory refuses hooks of every type and any file other than Markdown, text, JSON,
  YAML and images from publishers that aren't a Verified organization. The check script
  enforces this.
- Issue comment formats live in `skills/scope/assets/comments.md`. A skill that posts a
  new kind of `wright:` comment adds its template there.
- `.claude-plugin/marketplace.json` at the root lists the plugin. Codex and Copilot read
  the same manifests. `npx skills` finds the skills under `plugins/wright/skills/`.
- Keep each `SKILL.md` under about 200 lines. Move detail into `references/` and say when
  to read it.
- `docs/profile.md` documents every profile section, `examples/wright.md` shows a filled-in
  profile, and `plugins/wright/skills/setup/assets/profile-template.md` is the blank one. Adding or
  renaming a profile section means changing all three.

## Two kinds of skill

- **Commands** (`start`, `ask`, `plan`, `design`, `build`, `audit`, `deploy`, `done`):
  the user types them. Each frontmatter has `disable-model-invocation: true`, and each
  folder has `agents/openai.yaml` with `policy.allow_implicit_invocation: false`, so no
  agent starts them on its own. Their `description` is one line written for the user.
- **Agent skills** (all others): the agent starts them when a command reaches that step
  or the user's words match. Their `description` says what the skill does in a few
  words, then "Use when…" with the phrases that should trigger it, within the first 150
  characters: agents with many skills installed see only the start of a description.

A command may run agent skills. No skill may run a command; tell the user which command
to type instead.

## Writing rules

1. **Nothing project-specific.** No company, person, URL, account or secret. A skill that
   needs a project fact reads it from the profile, `.agents/wright.md`, by section name. If
   the section is missing, it says so and uses the documented fallback.
2. **Portable wording.** Describe what to do, not which tool to call. Where an agent
   feature helps (multiple-choice questions, sub-agents, worktrees, sending files), say
   "if your agent can …" and give the fallback.
3. **Running another skill.** Write "Run the `verify` skill." In every command, one line
   explains how: invoke it by name through the agent's skill mechanism, or open its
   `SKILL.md` in this plugin and follow it.
4. **The issue is the memory.** Skills that change a task's state post one comment on its
   issue, headed `wright: <skill>`, with the result and the next step. Never keep open work
   as prose in documents.
5. **Honest results.** Report only checks that ran. Name what was skipped and why.
6. **The safety defaults in README.md hold in every skill.** A profile may tighten them,
   never loosen them.
7. **Words the Claude directory refuses.** No text file inside `plugins/wright/` may name
   an agent instruction file, a shell or package-manager command, a settings or
   credentials file, a `$VARIABLE` or a command-line option, or describe starting another
   AI agent by name. No file there may hold a web address or a code block either, not
   even the plugin's README or manifest: once the plugin is live, the directory refuses
   any update to a plugin that contains them. The one exception is `author.url` in
   `plugin.json`: `name`, `displayName` and `author` must stay exactly as in the live
   version, or the directory refuses the update. Links belong in the repository's own
   README. The directory matches words, not meaning. Describe these things in plain
   words instead ("the project's written conventions", "version control"). The check
   script enforces this.
8. **Plain language.** Short sentences, active voice, no jargon the user hasn't met.
   Results are often read on a phone.

## Names

- Lowercase letters, digits and single hyphens; the folder name equals `name`.
- Never reuse a built-in command name of a major agent, such as `init` or `ship`.

## Checks

Run `node scripts/check-skills.mjs` before every commit. CI runs it on every push and
pull request. With Claude Code installed, also run `claude plugin validate . --strict`.

Before a release that changes descriptions, run the trigger tests with
`scripts/run-evals.sh` (Claude Code must be signed in). Every agent skill
needs a case in `evals/<name>-triggers/`; the check script enforces this.

## Releases

See [CONTRIBUTING.md](CONTRIBUTING.md#releasing).
