# wright profile

<!--
Example profile for a fictional project: a Next.js marketing site with a blog, hosted
on Vercel, content in a headless CMS, issues on GitHub. Copy it to .agents/wright.md and
adapt it, or let the setup skill write your own.
-->

wright-profile: 1

## Project

- Purpose: marketing site and blog for Acme.
- Stack: Next.js (App Router), TypeScript, Tailwind CSS, a headless CMS, Vercel.
- Languages shipped: English and German (`/de`).
- House rules: `AGENTS.md`.

## Workspace

- Isolation: one Git worktree per session.
- Setup: `npm ci` when `node_modules` is missing.
- Local configuration: `.env.local`, loaded by Next.js. Never print it.
- Dev server: `npm run dev` on port 3000; if the port is taken, use the next free one.
- Clean-up after merge: remove the worktree and delete the branch.

## Tracker

- Where: GitHub issues.
- Templates: `.github/ISSUE_TEMPLATE/` (`bug`, `task`).
- Labels: one `area:*` label; `waiting:design` when design input is needed; `bug`,
  `enhancement` or `documentation`.
- Milestones: one per monthly release.
- Settled decisions: kept on the issue under "Decisions (settled)".

## People

- Sam (developer): approves plans and merges.
- Lee (marketing): approves designs and copy; label `waiting:design`.
- Reviewers per environment: staging, Lee.
- Questions: one at a time.

## Permissions

- Always allowed: topic-branch commits, pull requests, merging after checks pass, issue
  edits.
- Ask first: changes in the CMS's production space, DNS changes.
- Never without an explicit yes: promoting to production.
- Stops: plan approval, design choice. Production always stops.
- Production deploy commands: `git push origin v` (a `v*` tag deploys production).

## Checks

```sh
npm run format:check
npm run lint
npm run typecheck
npm test
npm run build          # when code or configuration changed
npm run test:e2e       # when pages, forms or navigation changed
```

- Documentation-only changes: `npm run format:check`.

## Verify in the app

- Run: `npm run dev`.
- Screenshots: Playwright, widths 1440 and 390, 2x, English and German.
- "Before" source: the latest production deployment.
- Keyboard: tab through every changed control; focus stays visible.
- Generated output to read: `sitemap.xml`, `robots.txt`, the RSS feed.

## Design

- Design rules: `docs/design.md` and the tokens in `src/styles/tokens.css`.
- Patterns to keep: every page starts with one `h1`; cards share one component.

## Docs

| Kind | Where | Rule |
|---|---|---|
| Decision record | `docs/decisions/` (copy `0000-template.md`) | List it in `docs/decisions/README.md` |
| Spec | `docs/specs/` | How it works now; open work goes to issues |
| Runbook | `docs/operations/` | Setup, deploy and incident steps |
| Guide | `docs/editors.md` | For CMS editors, no jargon |
| Index | `docs/README.md` | Every new document gets a line |

## Merge

- Commits: Conventional Commits.
- Pull request: `.github/pull_request_template.md`; one "Closes #N" per resolved issue.
- Method: squash.
- Waits for: checks.
- After merge: Vercel deploys a preview of `main` to staging automatically.

## Environments

| Environment | Address | Deploys by | Gate | Checks after deploy |
|---|---|---|---|---|
| staging | `staging.acme.example` | every merge to `main` | none | `npm run smoke -- https://staging.acme.example` |
| production | `acme.example` | pushing a `v*` tag | explicit yes, always | `npm run smoke -- https://acme.example` |

- How to tell what each environment runs: the commit shown in the Vercel dashboard, or
  the latest `v*` tag for production.
- Errors, logs and alerts: Vercel logs; error alerts arrive by email.
- Roll back: promote the previous deployment in Vercel.
- Launch release: launched; versions follow the 1.x rules.
- Record a release in: GitHub Releases.

## Limits

| Limit | How to check today's use | Slow down at | Stop at |
|---|---|---|---|
| Image optimisations per month | Vercel usage page | 70% | 90% |
| CMS API requests per month | CMS usage API | 70% | 90% |

- Never turn on a paid plan or a trial to stay within a limit.

## Services

- Providers: Vercel (hosting, one project, staging and production), the CMS (one
  project, `staging` and `production` spaces), the DNS provider.
- Naming: per-environment resources end in `-staging` or `-production`.
- Secrets inventory: `docs/operations/secrets.md` (names and expiry dates only).
- Runbook: `docs/operations/runbook.md`.

## Models

- Tiers: fast (read-only searches), standard (writing code), strongest (reviewing)
- Claude Code: fast = Haiku, standard = Sonnet (medium effort), strongest = Opus

## Extensions

- None.
