# Changelog

All notable changes to this project are documented here. The format follows
[Keep a Changelog](https://keepachangelog.com/en/1.1.0/), and versions follow
[Semantic Versioning](https://semver.org/).

## [0.5.0] - 2026-12-23

### Added

- Templates for every `wright:` issue comment, in the `scope` skill, so `start` and
  `checkpoint` can read where work stands.
- A **Models** profile section: `delegate` gives helpers the fast, standard or strongest
  tier, mapped to models per agent.
- `plan` checks that every "Done when" item on the parent issue is covered by a child.
- `review` confirms every finding a second time before reporting it.
- `build` turns every request in your message into a "Done when" item, and `done` checks
  every request made in the session.
- `build … away` keeps a running log on the issue.
- `learn` can look for repeated mistakes across recently closed issues, not only the
  current session.
- `decide` follows the profile's `Questions:` line (for example "one at a time").
- Trigger tests in `evals/`, run with `scripts/run-evals.sh`.

### Changed

- Agent skill descriptions start with their trigger phrases, so agents that shorten
  descriptions still see them. The check script enforces this.
- `merge` and `deploy` wait for checks and deploys with a blocking watch instead of
  sleeping and looking again. `merge` never merges after a check has failed.
- `deploy` follows semver.org for versions before 1.0.0 and never picks 1.0.0 on its own.
- The plugin folder holds no web addresses or code blocks, which the Claude directory
  refuses in updates, except the author's address in the manifest. Links to the repository and privacy policy stay in this README and
  PRIVACY.md.

### Fixed

- `verify` said "the changed wright" where it meant "the changed user flow", a leftover
  from the rename.

## [0.4.2] - 2026-12-23

### Changed

- **Breaking:** the `--away` and `--pause` arguments are now plain words: `/wright:build
  #412 away`, `/wright:done pause`.
- Skill text describes tools and files in plain words instead of naming agent
  instruction files, commands or tools, which the Claude plugin directory refuses. What
  the skills do is unchanged.
- The setup skill no longer adds a line to the project's agent instructions; it tells you
  where the profile is instead.
- The check script now refuses those words inside the plugin.

## [0.4.1] - 2026-12-23

### Added

- A privacy policy (`PRIVACY.md`), linked from the plugin manifest and README.

## [0.4.0] - 2026-12-23

### Changed

- **Breaking:** renamed the plugin from `craft` to `wright` (an old word for a maker, as
  in shipwright), because the Claude plugin directory already has a `craft` connector.
  Commands are now `/wright:start`, `/wright:build` and so on, and the plugin installs as
  `wright@roberthevesi`.
- **Breaking:** the project profile moved from `.agents/craft.md` to `.agents/wright.md`,
  and issue comments are headed `wright: <command>`. Rename an existing profile with
  `git mv .agents/craft.md .agents/wright.md`.

## [0.3.1] - 2026-12-23

### Changed

- New icon: a wood shaving curling from a hand plane.

## [0.3.0] - 2026-12-23

### Changed

- **Breaking:** renamed the plugin from `flow` to `craft`, because the Claude plugin
  directory already has a `flow`. Commands are now `/craft:start`, `/craft:build` and so
  on, and the plugin installs as `craft@roberthevesi`.
- **Breaking:** the project profile moved from `.agents/flow.md` to `.agents/craft.md`,
  and issue comments are headed `craft: <command>`. Rename an existing profile with
  `git mv .agents/flow.md .agents/craft.md`.
- The plugin now lives in `plugins/craft/`, so repository files (checks, CI, contributor
  docs) stay outside it.

### Added

- An icon and a plugin README that lists everything the skills run, send and fetch.

### Fixed

- Skill descriptions are now quoted, so a `#` in a description (as in `review`) no
  longer cuts it short.

## [0.2.1] - 2026-12-23

### Added

- A reference for every profile section (`docs/profile.md`) and an example profile
  (`examples/flow.md`).
- Contributing guide, issue templates and a pull request template.

### Changed

- Rewrote the README around a quick start and a typical week of sessions.

## [0.2.0] - 2026-12-23

### Changed

- **Breaking:** the `release` command is now `deploy`, which reads naturally for every
  environment (`/flow:deploy staging`, `/flow:deploy production`).
- Renamed the agent skills `diagnose` to `debug` and `accounts` to `services`.

## [0.1.0] - 2026-12-23

### Added

- Eight commands (`start`, `ask`, `plan`, `design`, `build`, `audit`, `release`,
  `done`) and twenty agent skills, driven by a per-project profile in `.agents/flow.md`.

[0.5.0]: https://github.com/roberthevesi/skills/compare/v0.4.2...v0.5.0
[0.4.2]: https://github.com/roberthevesi/skills/compare/v0.4.1...v0.4.2
[0.4.1]: https://github.com/roberthevesi/skills/compare/v0.4.0...v0.4.1
[0.4.0]: https://github.com/roberthevesi/skills/compare/v0.3.1...v0.4.0
[0.3.1]: https://github.com/roberthevesi/skills/compare/v0.3.0...v0.3.1
[0.3.0]: https://github.com/roberthevesi/skills/compare/v0.2.1...v0.3.0
[0.2.1]: https://github.com/roberthevesi/skills/compare/v0.2.0...v0.2.1
[0.2.0]: https://github.com/roberthevesi/skills/compare/v0.1.0...v0.2.0
[0.1.0]: https://github.com/roberthevesi/skills/releases/tag/v0.1.0
