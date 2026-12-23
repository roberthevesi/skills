---
name: setup
description: "Write or update the project profile, `.agents/wright.md`. Use when a wright command finds no profile, when the user says \"set up wright here\", \"update the wright profile\" or \"check the profile\", or when the repository changed in ways the profile doesn't reflect. Reads the repository first (checks, docs, deploys, limits, people, permissions) and asks only what it can't see."
---

# setup

Every wright skill reads the profile instead of guessing how this project works. This
skill writes it by reading the repository first and asking only what it can't see.

## 1. Explore

Read what exists; assume nothing:

- The remote repository and the default branch.
- The README, contributing guides, and any document of conventions for contributors.
- Package manifests and build files with their scripts, and the lockfile.
- CI and deploy workflows (`.github/workflows/` and similar): what runs on pull
  requests, how each environment deploys and what gates it.
- Documentation folders, decision records, templates (issue and pull request).
- The issue tracker: labels, milestones, issue templates.
- Local configuration files, by name only. Never read their
  values into the profile.
- An existing `.agents/wright.md`: in that case, this is an update (step 5).

## 2. Draft

Copy `assets/profile-template.md` from this skill and fill in every section you can
from what you found. Keep the section headings exactly as they are: other skills find
sections by name. In **Models**, fill in only the line for your own agent, and
only with models you know you have; leave other agents out. Prefer pointing at an existing document ("Commits: see the
contributing guide") over repeating it.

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
- Tell the user where the profile is, so they can point to it from the project's
  conventions document if they keep one.
- Never write secrets, tokens or personal data into the profile: name where they live.
- Commit nothing yourself; the calling command's `merge` step does that. Tell the user
  the profile is ready and continue with the command that called this skill.

## 5. Update or check

When a profile already exists:

- Compare each section with the repository: scripts renamed or added, workflows
  changed, folders moved, labels or milestones changed.
- List what drifted, propose the edits, and apply the ones the user accepts.
- Never silently change a Permissions or People entry.
