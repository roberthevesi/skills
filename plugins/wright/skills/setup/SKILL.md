---
name: setup
description: "Write or update the project profile, `.agents/wright.md`, that every wright skill reads (checks, docs, deploys, limits, people, permissions). Use when a wright command finds no profile, when the user says \"set up wright here\", \"update the wright profile\" or \"check the profile\", or when the repository changed in ways the profile doesn't reflect."
---

# setup

Every wright skill reads the profile instead of guessing how this project works. This
skill writes it by reading the repository first and asking only what it can't see.

## 1. Explore

Read what exists; assume nothing:

- The remote (`git remote -v`) and the default branch.
- `AGENTS.md`, `CLAUDE.md`, `README.md`, contributing guides.
- Package manifests and their scripts (`package.json`, `Makefile`, `pyproject.toml`,
  `Cargo.toml` and so on), and the lockfile.
- CI and deploy workflows (`.github/workflows/` and similar): what runs on pull
  requests, how each environment deploys and what gates it.
- Documentation folders, decision records, templates (issue and pull request).
- The issue tracker: labels, milestones, issue templates (`gh label list`,
  `gh api repos/{owner}/{repo}/milestones` on GitHub).
- Local configuration files, by name only (`.env.local` and similar). Never read their
  values into the profile.
- An existing `.agents/wright.md`: in that case, this is an update (step 5).

## 2. Draft

Copy `assets/profile-template.md` from this skill and fill in every section you can
from what you found. Keep the section headings exactly as they are: other skills find
sections by name. Prefer pointing at an existing document ("Commits: see CLAUDE.md,
Commits") over repeating it.

## 3. Confirm

Go through the draft section by section, recommended answer first, so the user can
accept most sections in a word. Skip sections the repository settled completely. Run
the `decide` skill for genuine choices, typically:

- who approves plans, designs and releases;
- which environments are protected;
- what must never happen in this project, beyond the safety defaults;
- which usage limits matter.

## 4. Write

- Write `.agents/wright.md`.
- Add one line to `AGENTS.md` (or `CLAUDE.md` if only that exists; create `AGENTS.md`
  if neither does): "Project profile for the wright skills: `.agents/wright.md`."
- Never write secrets, tokens or personal data into the profile: name where they live.
- Commit nothing yourself; the calling command's `merge` step does that. Tell the user
  the profile is ready and continue with the command that called this skill.

## 5. Update or check

When a profile already exists:

- Compare each section with the repository: scripts renamed or added, workflows
  changed, folders moved, labels or milestones changed.
- List what drifted, propose the edits, and apply the ones the user accepts.
- Never silently change a Permissions or People entry.
