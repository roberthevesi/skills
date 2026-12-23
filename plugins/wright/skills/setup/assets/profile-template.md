# wright profile

<!--
The wright skills read this file instead of guessing how this project works.
Keep every heading exactly as written: skills find sections by name. Delete a section's
content (keep the heading) when it doesn't apply; each section notes what the skills do
without it. Point to existing documents instead of repeating them. Never write secrets
here: name where they live.
-->

wright-profile: 1

## Project

<!-- Read by every skill. -->

- Purpose: <one line>
- Stack: <languages, frameworks, hosting>
- Languages shipped: <e.g. English only | English and Romanian (/ro)>
- House rules: <the document with the project's conventions, and the sections that matter>

## Workspace

<!-- Read by start, build, implement, merge, done. Without it: work in the current checkout. -->

- Isolation: <e.g. one Git worktree per session | the current checkout>
- Setup: <the command that installs dependencies, and when to run it>
- Local configuration: <the local configuration file and how to load it; never print it>
- Dev server: <command and port; what to do if the port is taken>
- Clean-up after merge: <e.g. remove the worktree and delete the branch | a cleanup script>

## Tracker

<!-- Read by scope, plan, start, audit. Without it: GitHub issues if the remote is GitHub. -->

- Where: <GitHub issues | other>
- Templates: <path, and which to use when>
- Labels: <rules: one area label, owner labels, priority, type>
- Milestones: <names and what each means>
- Settled decisions: kept on the issue under "Decisions (settled)".

## People

<!-- Read by plan, design, deploy, report, start. Without it: the user decides everything. -->

- <name or role>: <what they approve or decide; owner label if any>
- Reviewers per environment: <e.g. STAGING: the client>
- Never contact: <e.g. never email the client from test environments>
- Questions: <how the user likes decisions asked: one at a time | up to four at a time>

## Permissions

<!-- Read by every skill that changes something. The safety defaults always apply:
     never push the default branch, never deploy production, enter passwords or payment
     details, accept terms, or turn on anything that costs money without an explicit yes
     in chat. This section can only add restrictions. -->

- Always allowed: <e.g. topic-branch commits, pull requests, merging after checks, issue edits, deploying the development environment>
- Ask first: <e.g. changes to shared provider accounts, writes to production data>
- Never without an explicit yes: <e.g. deploying staging, load tests>
- Stops: plan approval, design choice, <protected environments>. Production always stops.
- Production deploy commands: <text found only in commands that deploy production, in
  backticks, e.g. `deploy-prod`; the safety hook asks before running any of them>

## Checks

<!-- Read by verify. Without it: run the package scripts that are clearly checks. Cheapest first. -->

```sh
<format check>
<lint>
<type check>
<tests>
<build>          # when code or configuration changed
<end-to-end>     # when user flows changed
```

- Documentation-only changes: <which checks are enough>

## Verify in the app

<!-- Read by verify, implement, screenshots, design. Without it: defaults below, no "before" environment. -->

- Run: <how to start the app locally>
- Screenshots: <capture command or tool>, widths <1440 and 390>, density <2x>, languages <…>
- "Before" source: <environment address and how to authenticate (where the credentials live)>
- Keyboard: tab through every changed control; focus stays visible.
- Generated output to read: <e.g. sitemap.xml, feeds, metadata, emails>

## Design

<!-- Read by design, implement, review. Without it: follow what the app already does. -->

- Design rules: <design system, tokens, brand, motion rules; paths>
- Patterns to keep: <e.g. every category has its own shape>

## Docs

<!-- Read by document, plan, research, explain. Without it: keep README.md true. -->

| Kind | Where | Rule |
|---|---|---|
| Decision record | <path, template> | <e.g. list it in the index> |
| Spec | <path> | How it works now; open work goes to issues |
| Runbook | <path> | Setup, deploy, incident steps |
| Guide | <path> | For users or editors, no jargon |
| Status page | <path> | Snapshot facts only |
| Index | <path> | Every new document gets a line |
| Glossary | <path> | Terms that come up again |

## Merge

<!-- Read by merge. Without it: Conventional Commits, pull request to the default branch, squash merge. -->

- Commits: <style, or "see the contributing guide, Commits">
- Pull request: <template path>; one "Closes #N" per resolved issue; labels as in Tracker.
- Method: <squash | merge | rebase>
- Waits for: <nothing | checks | the user>
- After merge: <e.g. a cleanup script; any deploy the merge starts>

## Environments

<!-- Read by deploy, health, start. Without it: no deploy step. -->

| Environment | Address | Deploys by | Gate | Checks after deploy |
|---|---|---|---|---|
| <dev> | <url> | <command or workflow> | <none> | <smoke command> |
| <staging> | <url> | <command or workflow> | <explicit yes> | <…> |
| <prod> | <url> | <e.g. a published release> | <explicit yes, always> | <…> |

- How to tell what each environment runs: <a tag, a deployed commit, the last workflow run>
- Errors, logs and alerts: <where they live>
- Roll back: <how>
- Launch release: <e.g. 1.0.0 is the launch release (issue #N); empty once launched>
- Record a release in: <e.g. status page, release notes>

## Limits

<!-- Read by limits (before merges, deploys and measurements). Without it: no limits. -->

| Limit | How to check today's use | Slow down at | Stop at |
|---|---|---|---|
| <e.g. key-value writes, 1,000 a day> | <script or query> | <70%> | <90%> |

- Never turn on a paid plan or a trial to stay within a limit.

## Services

<!-- Read by services, health. Without it: no outside service changes. -->

- Providers: <provider: what it does here, which account and project per environment>
- Naming: <e.g. suffix " (DEV)", " (STAGING)", " (PROD)" on per-environment resources; create all of them>
- Secrets inventory: <file or script; names and expiry only>
- Runbook: <path>

## Models

<!-- Read by delegate when it starts helpers, if the agent can choose their model.
     Without it: helpers use the session's model. Name models only for the agents you
     use; an agent without a line picks its own closest models. -->

- Tiers: fast (read-only searches), standard (writing code), strongest (reviewing)
- <agent>: fast = <model>, standard = <model and effort>, strongest = <model>

## Extensions

<!-- Project-specific skills or scripts for steps too big for one line here. -->

- <step>: <project skill or script to run>
