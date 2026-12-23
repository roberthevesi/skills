# Changelog

All notable changes to this project are documented here. The format follows
[Keep a Changelog](https://keepachangelog.com/en/1.1.0/), and versions follow
[Semantic Versioning](https://semver.org/).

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

[0.2.1]: https://github.com/roberthevesi/skills/compare/v0.2.0...v0.2.1
[0.2.0]: https://github.com/roberthevesi/skills/compare/v0.1.0...v0.2.0
[0.1.0]: https://github.com/roberthevesi/skills/releases/tag/v0.1.0
