---
name: scope
description: "Turn a task, idea, bug or finding into a clear issue, or review the backlog. Use when the user asks \"what can we do now?\", \"what's blocked?\", \"clean up the backlog\", when work has no issue, an issue is vague, or a follow-up must be filed. Writes the problem, \"Done when\", out of scope and labels, and holds the templates for wright's issue comments."
---

# scope

A clear issue is one any agent could finish without asking the user again. Read the
profile's **Tracker** and **People** sections for where issues live, their templates,
labels and milestones. Without a Tracker section: use the repository's GitHub issues
if it has a GitHub remote, otherwise ask where tasks are tracked.

## Comment templates

Every `wright:` comment on an issue follows `assets/comments.md` in this skill. Other
skills point here for the format, and `start` and `checkpoint` rely on it to find where
work stands.

## Find before you create

Search open and recently closed issues for the same problem, with two or three
different wordings. If one exists, improve it instead of creating another, and link
any duplicate to it.

## Write the issue

Use the project's issue template when there is one. The body always has:

- **Problem:** what is wrong or missing, and for whom, in two or three sentences.
  Include the evidence (a screenshot, a log line, a quote).
- **Done when:** a checklist of observable results, each one something a person could
  check. Not "improve X", but "X loads in under 2 s on mobile".
- **Out of scope:** what this issue deliberately doesn't cover.
- **Notes:** links to the plan, decisions, related issues and sources.

Then apply the profile's labelling rules: area, owner when someone other than the
developer must act, priority, type. Set the milestone by the profile's rules. Use only
labels that exist; never create one unasked.

## Tighten an existing issue

If an issue is vague, rewrite its body into the shape above, keeping the original text
under a "Original request" heading, and comment what changed.

## Backlog review

When asked what can be done, or to clean up the backlog, go through the open issues
and sort them into:

- **Doable now,** grouped into batches that touch different files;
- **Blocked,** with on whom or what (an owner label, another issue, an outside event);
- **Stale or done already:** propose closing, with the evidence;
- **Duplicates:** propose merging.

Present the sorting, recommend the first batch with its exact build command, and close
or relabel only what the user accepts.
